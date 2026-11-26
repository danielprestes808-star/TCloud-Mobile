#!/usr/bin/env node
/**
 * Confere a cobertura de linhas gerada por `flutter test --coverage`.
 *
 * O app não tinha piso de cobertura: uma tela nova sem teste passava batido.
 * Este script falha quando a cobertura cai abaixo do mínimo acordado.
 *
 * Uso: node scripts/check-mobile-coverage.mjs [--minimum 18] [--file coverage/lcov.info]
 */
import { readFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const args = process.argv.slice(2);

function flag(name, fallback) {
  const index = args.indexOf(name);
  if (index === -1) return fallback;
  const value = args[index + 1];
  return value === undefined ? fallback : value;
}

const minimum = Number.parseFloat(flag('--minimum', '18'));
const file = resolve(root, flag('--file', 'coverage/lcov.info'));

if (!Number.isFinite(minimum)) {
  console.error('[mobile-coverage] --minimum inválido.');
  process.exit(1);
}

let lcov;
try {
  lcov = readFileSync(file, 'utf8');
} catch {
  console.error(
    `[mobile-coverage] ${file} não encontrado. Rode \`flutter test --coverage\`.`,
  );
  process.exit(1);
}

let found = 0;
let hit = 0;

for (const line of lcov.split(/\r?\n/)) {
  if (line.startsWith('LF:')) found += Number.parseInt(line.slice(3), 10) || 0;
  if (line.startsWith('LH:')) hit += Number.parseInt(line.slice(3), 10) || 0;
}

if (found === 0) {
  console.error('[mobile-coverage] lcov sem linhas contabilizadas.');
  process.exit(1);
}

const percent = (hit / found) * 100;
const label = percent.toFixed(1);

if (percent + 1e-9 < minimum) {
  console.error(
    `[mobile-coverage] FALHOU — ${label}% de ${found} linhas, mínimo ${minimum}%.`,
  );
  process.exit(1);
}

console.log(
  `[mobile-coverage] OK — ${label}% de ${found} linhas (mínimo ${minimum}%).`,
);
