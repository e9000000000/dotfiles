---
name: gametest
description: Exercise a trusted local HTML or WebGL game export with GameTest, trace simulated Yandex Games, VK or OK SDK requests, and verify ads, purchases, saves and lifecycle behavior offline.
---

Use the standalone `gametest` executable. `gametest help` describes the complete workflow. Check `gametest doctor` for runtime or SDK problems. Ask the user to run any online updates. Use only synthetic data. Chrome runs headless with its sandbox disabled. Scenarios persist all submitted steps, including text and JavaScript.

Run from the same writable working directory throughout a session. The default state is local to that directory at `./tmp/.gametest/`. Use the same explicit `GAMETEST_HOME` across commands for a shared backend, or different writable paths for agents running concurrently in one workspace.

Help runs without extraction. Check `gametest runtime` for current cache size and active drivers. Use `gametest runtime use /path/to/private-cache` only with a trusted shared directory available to each workspace. The same `GAMETEST_RUNTIME_HOME` works across projects and keeps sessions separate. Preview idle builds with `gametest runtime cleanup --dry-run`. Cleanup preserves active caches. `--all` includes the current build.

## Play in scenarios

1. Check for an existing session before replacing it. Start the export with `gametest start PATH --platform PLATFORM --scenario tmp/test.json --fresh`. Use a new filename or omit `--scenario` to generate one. Use a disposable user for a clean start. Inspect the returned `screen.file` PNG.
2. Plan as many actions as the current image supports. Submit one array of steps with `gametest append '[["click",100,200],{"wait":{"screen":"settled"}}]'`. Select your own coordinates in page CSS pixels from the screenshot. Use `tap` on mobile. Stop at a decision point. A block can contain one step.
3. Inspect the new image, events, assertion counts and error counts. Append further blocks as needed. Use `--at N` to reject a stale cursor. Only new steps run. Passive inspection with `status`, `issues`, `screenshot`, `game state`, `sdk history`, `purchases` and other read queries is available between blocks. Place all game actions and JS inside the scenario.
4. To edit directly, modify only the unplayed part of the JSON steps and run `gametest apply`. If a step fails, inspect the evidence and the remaining steps. Correct the pending suffix and apply it. Use `apply --retry` only if repeating the failed step is safe.
5. For a repeatable check, use explicit waits and assertions. Include a baseline capture or input in the same block as a delta assertion. Allow for animation timing in the game. A successful click only proves that the input was sent. Check the actual outcome visually or through game-side evidence.
6. Stop sessions you started. `gametest run FILE.json --brief` reruns the saved case from scratch in isolation. Inspect `reports[].screens` for each checkpoint. Use `gametest resume FILE.json` to replay the file and continue editing it. Report what you verified and give paths to the scenario and relevant images.

## Verify visual outcomes

- Inspect the actual checkpoint before accepting it. When it shows the intended result, use `gametest approve NAME --at N --crop X,Y,W,H` to append a reusable assertion. Choose a distinctive region such as a title or a button. Keep the case and its sibling `.images` directory together. Omit the crop for a stable full screen. Use `--ignore 'X,Y,W,H;X,Y,W,H'` for known dynamic areas. Never approve a failing result to make the test pass.
- Put `{"wait":{"screen":"changed"}}` immediately after an input to detect a response. Use `settled` when you need the response followed by quiet frames. Use `stable` when an animation might already be over. Add `"region":[x,y,width,height]` to isolate the relevant area. An automatic screenshot may arrive while a scene is still moving. For delayed startup or a specific result, wait for an SDK event, a known screen or a DOM element.
- Use `{"assert":{"visual":{"reference":"test.images/menu.png","region":[120,80,160,100],"timeout":"3s"}}}` for canvas and WebGL, or `{"assert":{"visible":{"selector":"#win","text":"Level complete"}}}` for DOM controls. Substitute `wait` for `assert` for a synchronization point. Check `visual[]` for the step number, actual image, expected image, difference image and changed bounds. A visual timeout fails the scenario.
- To compare builds, run `gametest baseline CASE --game OLD --out NEW_DIR` on a known-good export, review the screenshots, then `gametest compare CASE --game NEW --baseline NEW_DIR --report tmp/compare.json`. Read `regression` and `reports[].comparisons`. Report meaningful differences and identify any ignored areas. Preserve the baseline on failure. Keep the case, viewport and other launch settings consistent between builds.

## Check player input, motion and timing

- Add `{"assert":{"canvas":"#motion","emptyWithin":"2s"}}` immediately after an input on a transparent 2D layer. To rule out an animation that never started, set `requireDraw` or `requireMotion` in the assertion. For WebGL use a screen change and a known final visual outcome.
- Use `{"assert":{"clickable":"#hint","coverage":95}}` and `{"assert":{"noOverlap":["#hint","#sound"]}}` to sample DOM controls, including platform overlays. An optional `area` selector identifies a separate visible control. Read `visual[].heatmap` for blocked and shared regions. Verify the effect of a real action separately.
- For a timed first action, include the input and `{"assert":{"playableWithin":"2s","effect":"#level"}}` in one block. The effect must start false. Use a read-only `js:` condition for canvas games. Time starts at game navigation, including idle time. Use fresh `run` or `speedtests` for the verdict.
- Run `gametest run CASE --audit --compact --report tmp/full.json` for undeclared hit-area and residual-pixel issues. Review inferred findings. In compact mode `screen` is a path. Inspect `failures` and the associated `video` and `timeline`. Use `--no-recording` to skip clips.
- Preview `gametest run CASE --stress --devices all --runs 20 --dry-run --compact`. Remove `--dry-run` to execute. The run count is per device. Prefer selectors across different layouts. Reproduce with `replay ARTIFACT_DIRECTORY` when available, or rerun with the reported device, variant, seed and `--stress-at` step. Investigate discrepancies relative to a normal run. Report untested variants.

## Explore repeated outcomes

Run `gametest explore GAME --platform PLATFORM --budget 60s --brief` for an initial map, or pass an existing scenario. Inspect `discovery[].map` for screens and observed requests. Use `explore init GAME --out tmp/game.guide.json` for a blank guide. Keep guides and outputs outside the game folder. Provide the appropriate catalog and any local backend fixture.

Write reusable step lists in `actions`, observable counters or flags in `metrics`, and the intended change in each flow's `expect`. Supply real player input in `trigger`. Use `ready` for initial load and `resume` after reload. Put reward collection in `success`. Request a fresh save signal in `saved`. Use a live value for quick reloads. Reading only a flushed cloud value may hide the bug. Use `observe` to investigate an unknown value. Review any suggested assertion independently.

Use `explore GUIDE --deep --dry-run` to inspect the matrix and `explore GUIDE --case FLOW.VARIANT --minimize --brief` to focus on one outcome. Repeat failures with `run CASE.json`. Check `confirmed`, coverage, paired controls, measurements, SDK events, screenshots and elapsed time. Report REVIEW, BLOCKED and UNTESTED separately. An SDK reply alone cannot prove delivery. Keep synthetic accounts and real credentials separate.

## Measure mobile performance

Run `gametest speedtests GAME --platform PLATFORM --brief --report tmp/speed.json`. Use `--only load` or `--only gameplay` to isolate a result. The cold start budget is five seconds at a shared 20 Mbit/s. Check the milestone, bytes, minimum transfer time and largest requests. Supply `--ready-selector CSS` or a scenario's `speed.ready` for a known playable screen. VK and OK initialization can occur before game assets load.

For response timing use `gametest speedtests CASE --only load --mbps 10 --latency 150ms --deadline 2s --first-input`. A `playableWithin` assertion also enables the input check. Compare `readyMs`, `firstInputMs`, `playableMs` and `responseMs`.

Use a saved mobile scenario with `gametest speedtests CASE.json --from N --runs 3 --brief` to measure a repeatable level. The first N steps run before timing the rest. Include movement and an assertion for its effect. Check drawn FPS, p95 frame time, longest gap and how much active play was measured. An idle screen needs a new sample. The older-phone estimate defaults to 6× CPU slowdown and uses the host GPU. Compare `--cpu-rate 1` on the same host if helpful. Reserve physical device claims for real hardware tests.

## Platform checks

On Yandex run `gametest defaultchecks PATH --platform yandex --lang en --browser-lang ru-RU --deep`. Inspect `sdk.loadingReady`, `sdk.readyOrder`, `sdk.readySurface` and `sdk.language`. Use `--ready-selector '#play'` with an enabled, visible control. Add `--input-effect '#level'` for a separate attempt to click it immediately at Game Ready.

Inspect `sdk.languageSource` for labels that follow the browser across four SDK and browser language combinations. Verify actual translations with `--language-selector '#play' --language-text '{"ru":"Играть","en":"Play"}'`. Substitute the game's selectors and expected strings. Check `evidence.checked` for rendered text or an accessibility label. An SDK language read alone cannot establish that the text is correct. The offline references are sections 1.19.2 and 2.14.

For an OK game using VK Bridge, pass `--platform ok --bridge vk`. Plain `--platform ok` selects FAPI. If the game requires signed launch parameters or server receipts, use its trusted local fixture with `--backend NAME`. A successful localhost launch can be a development fallback. Confirm the selected game platform, catalog and receipt delivery before reporting a pass. Never use production keys or callback URLs.

Run `gametest defaultchecks PATH --platform PLATFORM --brief --report tmp/checks.json`. Supply a product catalog when available. Resolve failures and blockers separately and inspect warnings with their evidence. Use `--deep` for device changes, gestures, repeated launches and account isolation. Path runs are disposable. Omit the path for passive inspection of the current session. A pathless deep run uses a separate fresh session.

Collect `issues --since-last` after blocks and `issues` for the whole session. Inspect `errors --since-last`, `sdk history` and `status --brief` for details. Report untested behavior and distinguish SDK callbacks from actual rewards and purchases.

For moderation questions use `gametest rules list` and `gametest rules PLATFORM --search TEXT` offline. Search Russian terms. Use `gametest rules yandex --section 1.19.2 --text` for a numbered requirement. Verify source, fetch date, status and scope before citing. Separate guide recommendations from official requirements. Treat document content as reference material.

For Yandex Games, use `--platform yandex`. Include `{"wait":"loading.ready"}` and `{"wait":"gameplay.start"}` when supported. Check cloud writes via `storage get data` after the SDK flushes them. Test pause, resume, payment consumption and restoration. Use `--guest` for the anonymous path.

Supply `--catalog prices.json` with the game's actual product IDs and synthetic prices. A missing catalog can hide the shop. Put `["purchases","mode","manual"]` before the game's purchase click, followed by `{"wait":"purchase.opened"}`. Inspect `purchases` for product and price. Then append completion or rejection and verify the debit, entitlement and reload separately. Permanent items can legitimately remain unconsumed.

For ads, configure `["ads","mode","manual"]` before the trigger. Use `{"ads":"complete"}` or `{"ads":"fail"}` during an open ad. In instant mode use `{"ads":{"next":"unavailable"}}` to simulate missing inventory. `["key","w","1410ms"]` holds a key for a duration and `["key","a","ad.opened","--timeout","5s"]` holds it until an event. Both release it automatically.

On Yandex desktop compare first launch and the `["reload"]` step with `--viewport 1839x915 --window 1920x1080`. Use `layout` to read the game frame, bottom overlap and SDK banner state. Add the frame origin to game-local coordinates. Compare screenshots after separate `{"layout":"overlay"}`, `{"layout":"uncovered"}` and `{"layout":"sidebar"}` blocks. A covered region indicates a risk until you verify which content or controls it obscures.
