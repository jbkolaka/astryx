// Copyright (c) Meta Platforms, Inc. and affiliates.
//
// Extracts the semantic tokens, typography and motion from the Astryx web theme
// sources (`packages/themes/<theme>/src/<theme>Theme.ts`) into a JSON snapshot
// consumed by `tool/generate_flutter_themes.py`.
//
// Usage: node tool/extract-theme-tokens.mjs
import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const THEMES = [
  'butter',
  'chocolate',
  'gothic',
  'matcha',
  'neutral',
  'stone',
  'y2k',
];

function matchBlock(src, openIndex) {
  let depth = 0;
  let inStr = null;
  let esc = false;
  for (let i = openIndex; i < src.length; i++) {
    const c = src[i];
    const n = src[i + 1];
    if (inStr) {
      if (esc) esc = false;
      else if (c === '\\') esc = true;
      else if (c === inStr) inStr = null;
      continue;
    }
    if (c === '/' && n === '/') {
      i = src.indexOf('\n', i);
      if (i < 0) break;
      continue;
    }
    if (c === '/' && n === '*') {
      i = src.indexOf('*/', i + 2);
      if (i < 0) break;
      i++;
      continue;
    }
    if (c === "'" || c === '"' || c === '`') {
      inStr = c;
      continue;
    }
    if (c === '{') depth++;
    else if (c === '}') {
      depth--;
      if (depth === 0) return src.slice(openIndex, i + 1);
    }
  }
  throw new Error('unbalanced block');
}

const withAlpha = (c, a) => c + a;
const lightDark = (l, d) => `light-dark(${l}, ${d})`;
const all = {};

for (const name of THEMES) {
  const src = fs.readFileSync(
    path.join(ROOT, `packages/themes/${name}/src/${name}Theme.ts`),
    'utf8',
  );

  const refsFile = path.join(
    ROOT,
    `packages/themes/${name}/src/${name}PaletteRefs.generated.ts`,
  );
  const refs = fs.existsSync(refsFile)
    ? new Function(
        'return (' +
          matchBlock(
            fs.readFileSync(refsFile, 'utf8'),
            fs.readFileSync(refsFile, 'utf8').indexOf(
              '{',
              fs.readFileSync(refsFile, 'utf8').indexOf('export const'),
            ),
          ) +
          ');',
      )()
    : {};

  const dm = src.match(/const\s*\{([\s\S]*?)\}\s*=\s*\w+PaletteRefs\s*;/);
  const familyNames = dm
    ? dm[1]
        .split(',')
        .map((s) => s.trim())
        .filter(Boolean)
    : [];

  const extra = {};
  for (const m of src.matchAll(
    /const\s+([A-Za-z_$][\w$]*)\s*=\s*('(?:[^'\\]|\\.)*'|"(?:[^"\\]|\\.)*"|-?\d+(?:\.\d+)?)\s*(?:as const)?\s*;/g,
  )) {
    extra[m[1]] = new Function('return (' + m[2] + ');')();
  }

  // The theme has several `tokens:` blocks (main theme, syntax theme, component
  // styles). Pick the largest block that contains color tokens.
  let index = -1;
  const candidates = [];
  while (true) {
    const next = src.indexOf('tokens:', index + 1);
    if (next < 0) break;
    index = next;
    candidates.push(next);
  }

  let best = null;
  let bestCount = -1;
  for (const start of candidates) {
    try {
      const block = matchBlock(src, src.indexOf('{', start));
      const params = [
        ...familyNames,
        ...Object.keys(extra),
        'withAlpha',
        'lightDark',
      ];
      const args = [
        ...familyNames.map((f) => refs[f]),
        ...Object.values(extra),
        withAlpha,
        lightDark,
      ];
      const obj = new Function(...params, 'return (' + block + ');')(...args);
      const count = Object.keys(obj).length;
      if (
        count > bestCount &&
        Object.keys(obj).some((key) => key.startsWith('--color-'))
      ) {
        best = obj;
        bestCount = count;
      }
    } catch {
      // Not an evaluable token block; try the next candidate.
    }
  }
  if (!best) throw new Error(`${name}: could not find a theme token block`);

  const tokens = {};
  for (const [key, value] of Object.entries(best)) {
    tokens[key] = Array.isArray(value)
      ? value.map(String)
      : [String(value), String(value)];
  }

  const typographyIndex = src.indexOf('typography:');
  const typography =
    typographyIndex >= 0
      ? new Function(
          'return (' +
            matchBlock(src, src.indexOf('{', typographyIndex)) +
            ');',
        )()
      : {};

  const motion = src.match(/motion:\s*\{([^}]*)\}/)?.[1] ?? '';
  const modes = (
    src.match(/colorModes\s*=\s*\[([^\]]*)\]/)?.[1] ?? ''
  )
    .split(',')
    .map((s) => s.trim().replace(/['"]/g, ''))
    .filter(Boolean);

  all[name] = {
    name,
    modes,
    motion: motion.trim(),
    typography,
    tokens,
  };
  console.log(
    `${name}: ${Object.keys(tokens).length} tokens, modes: ${modes.join(',')}`,
  );
}

const out = path.join(ROOT, 'tool/theme-tokens.json');
fs.writeFileSync(out, JSON.stringify(all, null, 2) + '\n');
console.log(`wrote ${path.relative(ROOT, out)}`);
