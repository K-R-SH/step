# Step REST API black-box tests

Language-neutral tests for Step's REST API, written as [Hurl](https://hurl.dev) files (tested with Hurl 8.1.0).
They call a running Step server over HTTP and need no Step code, so the same files check the current
Tomcat/Guice server (Java 8), and the same files can later check a migrated server. The folder is outside the Maven build.

Every endpoint is checked in three layers: **contract** (status, headers, JSON shape), **golden values**
(a few exact values recorded from the current server) and **error behaviour** (bad arguments, unknown names).
Layout: `hurl/<controller>/<method>.hurl`, `hurl/routes/` (non-REST routes), `hurl/cross/` (GET vs POST, unknown routes),
`hurl/_shared/` (the header and error-envelope rules), `inventory.csv` (every endpoint and overload), `run.sh`.

## Run the tests

```
./run.sh                         # all tests against base_url in vars/local.env (default http://localhost:8989)
./run.sh -u http://host:8080     # same files against another server
./run.sh hurl/bible hurl/search  # only some folders or files
./check-coverage.sh              # every non-excluded inventory entry has a request in its test file
python3 check-copyright.py       # no module files and no ESV/NIV text in this folder
```

`run.sh` stops with a clear message if no server answers, and refuses to run if a test calls an excluded endpoint.

## Prepare the baseline server (Java 8)

The expected values were recorded from the unmodified server on **Temurin 8** with the module bundle below.

1. Build JSword (branch used by Step's CI) and Step:
   ```
   git clone -b jsword-stepbible-2026Q1 https://github.com/STEPBible/jsword
   mvn -f jsword/pom.xml install -DskipTests          # version 1.6.8-SNAPSHOT, not on Maven Central
   cd step
   LC_ALL=C.UTF-8 mvn -DskipTests -pl step-build,step-core-data,step-core,step-web,step-server -am install
   ```
   (`LC_ALL=C.UTF-8` is needed on machines whose default locale is ASCII: the Sass step fails otherwise.)
2. Make a data folder `<data>` that holds two folders. Neither is committed (they contain licensed text):
   - `<data>/.sword/` : the Bible modules, from the Step standalone package. Unzip `sword.zip`, so that `mods.d/` and `modules/` sit directly in `.sword/`.
   - `<data>/.jsword/` : the prebuilt JSword home (`step/entities`, `step/ordinal_strongs.dat`, `step/versification`, `step/jsword-mods.d`, `lucene/Sword/...`). Extract `jsword.7z` (it contains one top-level `jsword/` folder, rename it to `.jsword`).
   - `<data>/.jsword/step/step.install.properties` with the single line `app.version=26.12.2`. Without it Step tries to rebuild the indexes at start-up and aborts, because `translator_tips.dat` is not in the bundle.
3. Start the server (port 8989, about 40 seconds):
   ```
   server/start-baseline.sh <step-repo> <data> <path-to-jdk8>
   ```
   The script runs Step's WAR in an embedded Tomcat (`server/Launch.java`). Step's own `STEPTomcatServer` needs a desktop and fails headless. Leave the JDK argument out to use the `java` on the path (on Java 9 and later the script adds `--add-opens java.base/java.lang=ALL-UNNAMED` for Guice 3).
4. Check it: `curl localhost:8989/rest/module/getAllModules` returns 15 modules, then `./run.sh`.

### Module bundle (pinned)

| File | Source | sha256 |
|---|---|---|
| `sword.zip` | modules of `stepbible_26_9_3.deb` | `318d3a67d877e30eebb1cd097cd1cf0b63cdf87a86522d77942e42936f7ef4df` |
| `jsword.7z` | JSword home of the same package | `e2be68ea665fede1cc48ee6e135bbc4c6814a2d5f0c82142ee40b78c1b2f9ac8` |

Check with `sha256sum sword.zip jsword.7z`. The 15 modules, in the order the server lists them:
abpen_sb, CPDV, ESV_th, KJV, NIV, NIVUK, abpgk_sb, LXX_th, SBLG_th, ChiUn, ChiUns, FreSeg21, OSHB, THOT, SpaRV1909.
Code versions used for the baseline: Step commit `22f23fe17`, JSword `jsword-stepbible-2026Q1` commit `602f519c7`.

## How expected values were recorded

1. Start the baseline server as above and call the endpoint with `curl -s -D - <url>`.
2. Contract assertions list every top-level key of the response with its JSON type (volatile fields such as `time` and `timeTookTotal` are only checked to be integers).
3. Golden assertions pin a few exact values (public-domain KJV text may be literal).
4. Licensed text (ESV_th) is never written into a test: structure checks, or `sha256 == hex,...` of the body (`curl -s <url> | sha256sum`). NIV and NIVUK are cipher-locked in the bundle and return no verse text; that is pinned.
5. Anything odd is kept as it is and marked `[pinned-bug]` in the comment above the request, so a change is a deliberate edit.

## Running without every module

A Hurl file that needs a module outside the free set (KJV, OSHB, LXX_th, THOT) says so on one of its first five lines:
`# requires-modules: ESV_th` (comma separated for several). `run.sh` asks the server for its installed modules and prints
`SKIP <file> (module not installed: ...)` for files that need one that is missing. Set `STEP_TEST_NOT_INSTALLED=ESV_th` (comma separated) to treat a module as missing although the server has it: CI registers a KJV copy as ESV_th, and
the tests and snapshots tagged ESV_th must skip it.
Requests that need such a module live in a separate `<name>-extra.hurl` next to `<name>.hurl`; only the `-extra` files are tagged,
so the KJV and error requests run everywhere. `check-coverage.sh` reads both files, and `python3 check-tags.py` fails when a request
or page names a non-free module that its tag does not list.
Snapshot pages do the same through the third column of `snapshots/pages.tsv`. The entry `@mode` there marks a page whose menus depend on local mode (`-Dstep.jetty`, which `STEPTomcatServer` and so `scripts/run-local.sh` set): it has one baseline for a normal server in `baselines/` and one for a local-mode server in `baselines-local/`. `snapshot.py` detects the mode from the home page. To record the local ones, start `STEPTomcatServer` (or the baseline launcher with `JAVA_TOOL_OPTIONS=-Dstep.jetty=true`) and run `snapshot.py record`: on a local-mode server it only writes the `@mode` pages.
A file tagged `# requires-data: timeline` is skipped when the server's timeline index is empty (the loader does not build it).
In CI, `node e2e/scripts/install-free-modules.mjs --api-tests` also downloads the extra public modules; one that cannot be downloaded is only a warning, and its tests are skipped.

## Page snapshots (JSP pages and language bundles)

The Hurl files do not cover the pages rendered on the server. `snapshots/` holds normalised copies of them
(`/`, a KJV chapter, a KJV text search, `/config.jsp`, `/index.jsp`, `/intl/*.js`, `/international/interactive.js`; the list is `snapshots/pages.tsv`).

```
python3 snapshots/snapshot.py compare            # fetch from http://localhost:8989, diff against snapshots/baselines/, exit 1 on any difference
python3 snapshots/snapshot.py compare -u http://host:8080
python3 snapshots/snapshot.py record             # overwrite the baselines (only for a deliberate markup change, in the same pull request)
```

Normalisation removes timings and session ids, sorts the option letters (their order changes at every server start),
puts one tag per line, and masks licensed text: the default page `/` uses ESV, so its title text and passage block are replaced by a marker.
The chapter and search baselines use the public-domain KJV. `python3 check-copyright.py` also scans the baselines.
Recorded on the unmodified server (Temurin 8, same bundle as above); the baselines were identical across three recordings and across three server starts.

The 16 `bible-*` pages are `/rest/bible/getBibleText` responses for public-domain modules (KJV, SBLG_th, OSHB, LXX_th, CPDV, SpaRV1909, FreSeg21, ChiUns, abpen_sb):
default, interlinear and interleaved layouts, Greek, Hebrew, Chinese, Spanish and French text, a whole chapter and a multi-range passage. They are the XSLT safety net: the JSON is pretty-printed
and the HTML in `value` is split one tag per line. Responses that involve a licensed module are masked. They were recorded on the unmodified Java 8 server.
The six `commentary-*` pages use two public-domain commentaries, Abbott (OSIS) and TSK (ThML), which are not in the standard module bundle: install them in `<data>/.sword` (`mods.d/*.conf` plus `modules/comments/zcom/<name>/`)
and the pages are compared; without them they are skipped (`SKIP ... needs Abbott`). Installing them changes the module list, so `config` and the `/intl` pages differ in that environment: run `snapshot.py compare --only commentary-` there.
They were recorded on the unmodified Java 8 server with both modules installed. Headings-only output is not covered (`HEADINGS` returns an error).

## Pinned behaviour worth knowing

- Errors are HTTP 200 with `{"errorMessage": ...}`. Most failures return the same generic message; unknown versions and bad references return specific messages that are pinned.
- `bible/expandKeyToChapter` always fails (StackOverflowError server-side), also on Java 8.
- `/external/v1/...` is unreachable (not in the `StepRequest` whitelist); `/external/bible/...` works.
- `bible/getModules/true` lists only the two Chinese modules, `false` lists none.
- `module/getInfo` and `getQuickInfo` ignore an unknown version argument.
- `search/masterSearch` with a blank item falls back to the default passage view, and the 9-argument form (`countOnly=true`) fails.
- `masterSearch` reports `interlinearMode` as `NONE` even when `INTERLINEAR` is requested (the signature shows the request).
- `bible/getBibleText` returns `selectedOptions` letters in varying order (`NHV` or `HVN`); the tests only check the set of letters.
- `notes/notes` works only on the first call after server start (a request object is cached in a singleton and later calls hit "request object has been recycled"). The tests only check status, headers and that the body is JSON.
- `/index.jsp` redirects (301) to `/?null`.

## Excluded endpoints

None of these is called by any test (`run.sh` greps for them and refuses to run):

| Endpoint | Reason |
|---|---|
| `setup/*` | installs and removes modules, rebuilds indexes, can shut the server down |
| `support/createRequest` | calls an external issue tracker |
| `user/*` | changes user state; empty bodies |
| `module/getAllInstallableModules` | needs internet; empty body offline |
| `module/addDirectoryInstaller` | changes installer configuration |
| `internationalJson/resetCache` | clears the language cache; empty body |
| `/config.jsp` | installer setup page |

## Reference run (Java 8, Temurin 8u452)

```
$ ./check-coverage.sh && python3 check-copyright.py && ./run.sh
Coverage check passed: every non-excluded inventory entry has a request.
Copyright check passed: no module files and no known ESV/NIV text.
Running 35 files against http://localhost:8989
...
Executed files:    35
Executed requests: 142
Succeeded files:   35 (100.0%)
Failed files:      0 (0.0%)
```

Three consecutive runs against the same server gave identical results. The suite was also run on a fresh server start after fixing the
`selectedOptions` ordering above.

## Java 21 comparison

The same WAR on Temurin/OpenJDK 21 (with `--add-opens java.base/java.lang=ALL-UNNAMED`) gave the same result: 35 of 35 files, 142 requests, no differences.
