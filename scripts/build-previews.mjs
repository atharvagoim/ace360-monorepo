#!/usr/bin/env node
/**
 * Regenerates the static previews served by the hub (hub/public/<name>/).
 *
 *   node scripts/build-previews.mjs nextjs     needs Node 18+
 *   node scripts/build-previews.mjs php        needs PHP 8+
 *   node scripts/build-previews.mjs laravel    needs PHP 8.2+ and Composer
 *   node scripts/build-previews.mjs flutter    needs the Flutter SDK
 *   node scripts/build-previews.mjs all
 *
 * The previews are committed, so you only need this after changing a project in apps/.
 */
import { spawnSync, spawn } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const APPS = path.join(ROOT, 'apps');
const OUT = path.join(ROOT, 'hub', 'public');
const SRC = path.join(ROOT, 'scripts', 'preview-src');
const shell = process.platform === 'win32';

const run = (cmd, args, opts = {}) => {
  console.log(`$ ${cmd} ${args.join(' ')}`);
  const r = spawnSync(cmd, args, { stdio: 'inherit', shell, ...opts });
  if (r.status !== 0) throw new Error(`${cmd} ${args[0] ?? ''} failed (exit ${r.status})`);
};
const has = (cmd) => spawnSync(shell ? 'where' : 'which', [cmd], { stdio: 'ignore', shell }).status === 0;
const need = (...cmds) => { for (const c of cmds) if (!has(c)) throw new Error(`"${c}" not found on PATH`); };
const tmp = (name) => fs.mkdtempSync(path.join(os.tmpdir(), `ace360-${name}-`));
const reset = (dir) => { fs.rmSync(dir, { recursive: true, force: true }); fs.mkdirSync(dir, { recursive: true }); };
const walk = (dir) => fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) => e.isDirectory() ? walk(path.join(dir, e.name)) : [path.join(dir, e.name)]);
const edit = (file, fn) => fs.writeFileSync(file, fn(fs.readFileSync(file, 'utf8')));

/* ---------- Next.js: static export with relative asset paths ---------- */
function nextjs() {
  need('node', 'npm');
  const work = path.join(tmp('next'), 'app');
  fs.cpSync(path.join(APPS, 'nextjs'), work, { recursive: true, filter: (s) => !/node_modules|[\\/]\.next$/.test(s) });
  fs.writeFileSync(path.join(work, 'next.config.mjs'),
    `export default { reactStrictMode: true, output: 'export', assetPrefix: '.', images: { unoptimized: true } };\n`);
  // absolute /images/... -> relative, so the site works under /nextjs/
  edit(path.join(work, 'app', 'SofaSite.tsx'), (s) => s.replaceAll('"/images/', '"images/'));
  run('npm', ['install', '--no-audit', '--no-fund'], { cwd: work });
  run('npx', ['next', 'build'], { cwd: work, env: { ...process.env, NEXT_TELEMETRY_DISABLED: '1' } });
  const out = path.join(work, 'out');
  // fonts: CSS lives in _next/static/css, so media is one level up
  for (const f of walk(path.join(out, '_next', 'static', 'css')).filter((f) => f.endsWith('.css')))
    edit(f, (s) => s.replaceAll('url(_next/static/media/', 'url(../media/'));
  fs.rmSync(path.join(out, '404.html'), { force: true });
  fs.rmSync(path.join(out, 'index.txt'), { force: true });
  reset(path.join(OUT, 'nextjs'));
  fs.cpSync(out, path.join(OUT, 'nextjs'), { recursive: true });
}

/* ---------- PHP: render index.php to HTML + a small form shim ---------- */
async function php() {
  need('php');
  const port = 8731, dir = path.join(APPS, 'php');
  const srv = spawn('php', ['-S', `127.0.0.1:${port}`], { cwd: dir, stdio: 'ignore', shell });
  try {
    await new Promise((r) => setTimeout(r, 1500));
    let html = await (await fetch(`http://127.0.0.1:${port}/`)).text();
    html = html.replaceAll('href="index.php"', 'href="#"').replace(/<input type="hidden" name="csrf" value="[^"]*">/, '');
    html = html.replace('</body>', fs.readFileSync(path.join(SRC, 'php-form-shim.html'), 'utf8') + '</body>');
    const out = path.join(OUT, 'php');
    reset(out);
    fs.cpSync(path.join(dir, 'assets'), path.join(out, 'assets'), { recursive: true });
    fs.writeFileSync(path.join(out, 'index.html'), html);
  } finally { srv.kill(); }
}

/* ---------- Laravel: render /products to HTML + client-side CRUD shim ---------- */
async function laravel() {
  need('php', 'composer');
  const work = path.join(tmp('laravel'), 'app');
  fs.cpSync(path.join(APPS, 'laravel'), work, { recursive: true, filter: (s) => !/[\\/]vendor$|node_modules/.test(s) });
  if (!fs.existsSync(path.join(work, '.env'))) fs.copyFileSync(path.join(work, '.env.example'), path.join(work, '.env'));
  fs.writeFileSync(path.join(work, 'database', 'database.sqlite'), '');
  fs.rmSync(path.join(work, 'bootstrap', 'cache', 'packages.php'), { force: true });
  fs.rmSync(path.join(work, 'bootstrap', 'cache', 'services.php'), { force: true });
  run('composer', ['install', '--no-dev', '--no-interaction', '--no-scripts'], { cwd: work });
  run('php', ['artisan', 'key:generate', '--force'], { cwd: work });
  run('php', ['artisan', 'package:discover'], { cwd: work });
  run('php', ['artisan', 'migrate', '--seed', '--force'], { cwd: work });
  const port = 8732;
  const srv = spawn('php', ['artisan', 'serve', '--host=127.0.0.1', `--port=${port}`], { cwd: work, stdio: 'ignore', shell });
  try {
    await new Promise((r) => setTimeout(r, 2500));
    const base = `http://127.0.0.1:${port}`;
    let html = await (await fetch(`${base}/products`)).text();
    html = html.replaceAll(`${base}/css/app.css`, 'css/app.css')
      .replaceAll(`${base}/js/app.js`, 'demo-shim.js"></script>\n<script src="js/app.js')
      .replaceAll(`${base}/products`, '#')
      .replaceAll(' onchange="this.form.submit()"', '')
      .replace(/<meta name="csrf-token"[^>]*>/, '')
      .replace(/\s*<input type="hidden" name="_token"[^>]*>/g, '');
    const out = path.join(OUT, 'laravel');
    reset(path.join(out, 'css')); fs.mkdirSync(path.join(out, 'js'), { recursive: true });
    fs.copyFileSync(path.join(work, 'public', 'css', 'app.css'), path.join(out, 'css', 'app.css'));
    fs.copyFileSync(path.join(work, 'public', 'js', 'app.js'), path.join(out, 'js', 'app.js'));
    fs.copyFileSync(path.join(SRC, 'laravel-demo-shim.js'), path.join(out, 'demo-shim.js'));
    fs.writeFileSync(path.join(out, 'index.html'), html);
  } finally { srv.kill(); }
}

/* ---------- Flutter: web build with local CanvasKit, trimmed ---------- */
function flutter() {
  need('flutter');
  const work = path.join(tmp('flutter'), 'app');
  fs.cpSync(path.join(APPS, 'flutter'), work, { recursive: true, filter: (s) => !/[\\/](build|\.dart_tool)$/.test(s) });
  run('flutter', ['pub', 'get'], { cwd: work });
  run('flutter', ['build', 'web', '--release', '--base-href', '/', '--no-web-resources-cdn'], { cwd: work });
  const b = path.join(work, 'build', 'web'), out = path.join(OUT, 'flutter');
  reset(out);
  fs.cpSync(b, out, { recursive: true });
  // keep only what runs: drop service worker, maps, symbols, unused renderers, and file types the host can't serve
  for (const f of walk(out)) {
    const rel = path.relative(out, f).replaceAll('\\', '/');
    if (/\.(map|symbols|frag)$/.test(f) || /^(flutter_service_worker\.js|version\.json|\.last_build_id)$/.test(rel) ||
        /^canvaskit\/(skwasm|wimp)/.test(rel) || rel.startsWith('canvaskit/webparagraph/') || rel === 'assets/AssetManifest.bin' || rel === 'assets/NOTICES')
      fs.rmSync(f, { force: true });
  }
  fs.rmSync(path.join(out, 'assets', 'shaders'), { recursive: true, force: true });
  edit(path.join(out, 'index.html'), (s) => s.replace('<base href="/">', '<base href="./">'));
}

const targets = { nextjs, php, laravel, flutter };
const arg = process.argv[2];
const list = arg === 'all' ? Object.keys(targets) : [arg];
if (!arg || !list.every((t) => targets[t])) { console.error('Usage: node scripts/build-previews.mjs <nextjs|php|laravel|flutter|all>'); process.exit(1); }
for (const t of list) { console.log(`\n== ${t}`); await targets[t](); console.log(`✓ hub/public/${t} updated`); }
