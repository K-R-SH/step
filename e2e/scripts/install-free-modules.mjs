// Installs the freely licensed Bible modules the browser tests need into the
// SWORD directory, so a machine (or a CI runner) without STEP Desktop can run
// them. Works on macOS, Linux and Windows. Needs Node 18+ and either `unzip`
// (Linux) or `tar` (macOS, Windows 10+; both unpack zip files).
//
//   node scripts/install-free-modules.mjs            # install what's missing
//   SWORD_DIR=/some/dir node scripts/install-free-modules.mjs
//
// Modules that are already installed are left alone. Licensed modules (ESV,
// NIV, ...) are never downloaded.
import { execFileSync } from 'node:child_process';
import { existsSync, mkdirSync, mkdtempSync, readdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { homedir, tmpdir } from 'node:os';
import { join } from 'node:path';

function swordDir() {
  if (process.env.SWORD_DIR) return process.env.SWORD_DIR;
  if (process.platform === 'win32') return join(process.env.APPDATA ?? join(homedir(), 'AppData', 'Roaming'), 'Sword');
  if (process.platform === 'darwin') return join(homedir(), 'Library', 'Application Support', 'Sword');
  return join(homedir(), '.sword');
}

const CROSSWIRE = 'https://www.crosswire.org/ftpmirror/pub/sword/packages/rawzip';
// STEP's own host serves its public-domain / CC BY modules (licensed ones such as ESV_th are not there).
const STEP_HOST = 'https://private2.modules.stepbible.org/packages';

const MODULES = [
  { name: 'KJV', url: `${CROSSWIRE}/KJV.zip` }, // public domain
  { name: 'OSHB', url: `${CROSSWIRE}/OSHB.zip` }, // Open Scriptures Hebrew Bible, CC BY
  { name: 'LXX_th', url: `${STEP_HOST}/LXX_th.zip` }, // Septuagint (Rahlfs), public domain
  { name: 'THOT', url: `${STEP_HOST}/THOT.zip` }, // Tyndale House Hebrew OT, CC BY
];

// More freely available modules, used by the REST API tests (step-api-tests), not by the browser tests.
// Install them with `node scripts/install-free-modules.mjs --api-tests` (or API_TEST_MODULES=1).
const API_TEST_MODULES = [
  { name: 'SBLG_th', url: `${STEP_HOST}/SBLG_th.zip` }, // SBL Greek NT, Tyndale House tagged edition
  { name: 'abpen_sb', url: `${STEP_HOST}/abpen_sb.zip` }, // Apostolic Bible Polyglot, English
  { name: 'abpgk_sb', url: `${STEP_HOST}/abpgk_sb.zip` }, // Apostolic Bible Polyglot, Greek
  { name: 'CPDV', url: `${CROSSWIRE}/CPDV.zip` }, // Catholic Public Domain Version
  { name: 'SpaRV1909', url: `${CROSSWIRE}/SpaRV1909.zip` }, // Reina-Valera 1909
  { name: 'ChiUns', url: `${CROSSWIRE}/ChiUns.zip` }, // Chinese Union Version (simplified)
  { name: 'ChiUn', url: `${CROSSWIRE}/ChiUn.zip` }, // Chinese Union Version (traditional)
  { name: 'Abbott', url: `${CROSSWIRE}/Abbott.zip` }, // Abbott's Illustrated New Testament commentary
  { name: 'TSK', url: `${CROSSWIRE}/TSK.zip` }, // Treasury of Scripture Knowledge
];
if (process.argv.includes('--api-tests') || process.env.API_TEST_MODULES === '1') MODULES.push(...API_TEST_MODULES.map((m) => ({ ...m, optional: true }))); // a missing one only skips the tests that need it

const dir = swordDir();
const modsD = join(dir, 'mods.d');
mkdirSync(modsD, { recursive: true });

const installed = () => readdirSync(modsD).filter((f) => f.toLowerCase().endsWith('.conf'));
const hasModule = (name) =>
  installed().some((f) => readFileSync(join(modsD, f), 'latin1').match(/^\[([^\]]+)\]/m)?.[1].toLowerCase() === name.toLowerCase());

function unzip(zip, dest) {
  if (process.platform === 'linux') execFileSync('unzip', ['-q', '-o', zip, '-d', dest], { stdio: 'inherit' });
  else execFileSync('tar', ['-xf', zip, '-C', dest], { stdio: 'inherit' });
}

const tmp = mkdtempSync(join(tmpdir(), 'step-modules-'));
try {
  for (const m of MODULES) {
    if (hasModule(m.name)) {
      console.log(`${m.name}: already installed`);
      continue;
    }
    console.log(`${m.name}: downloading ${m.url}`);
    try {
      const res = await fetch(m.url);
      if (!res.ok) throw new Error(`${m.url}: HTTP ${res.status}`);
      const zip = join(tmp, `${m.name}.zip`);
      writeFileSync(zip, Buffer.from(await res.arrayBuffer()));
      unzip(zip, dir);
    } catch (err) {
      if (!m.optional) throw err;
      console.warn(`${m.name}: not installed (${err.message}); tests that need it will be skipped`);
    }
  }

  // STEP's server refuses to start (and many lookups fail) without a module called ESV_th, which is
  // licensed and cannot be downloaded. For machines without it, register a stand-in that is simply the
  // KJV text under that name. The API tests must not count it as installed: set STEP_TEST_NOT_INSTALLED=ESV_th when running them (see step-api-tests/README.md).
  if (!hasModule('ESV_th')) {
    const kjvConf = installed().find((f) => /^\[KJV\]/im.test(readFileSync(join(modsD, f), 'latin1')));
    const conf = readFileSync(join(modsD, kjvConf), 'latin1')
      .replace(/^\[KJV\]/m, '[ESV_th]')
      .replace(/^Versification=.*$/m, 'Versification=ESV_th')
      .replace(/^Description=.*$/m, 'Description=Stand-in for ESV_th (KJV text), for tests only');
    writeFileSync(join(modsD, 'esv_th.conf'), conf, 'latin1');
    console.log('ESV_th: registered KJV stand-in (tests only)');
  }
  console.log(`Modules are in ${dir}`);
} finally {
  rmSync(tmp, { recursive: true, force: true });
}
