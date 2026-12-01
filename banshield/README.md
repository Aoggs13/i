# FreeFire 1.132.1 r31 NoHang + BanShield

Patched build: original NoHang IPA + Frida gadget + `ban-shield.js` runtime
behavior shaper. Target: reduce server-side ML ban rate by clamping aim engine
settings into a humanlike envelope regardless of the UI the operator picks.

## Reassemble on Windows

1. Download all `part_NN` files + `REBUILD.bat` to the same folder
2. Double-click `REBUILD.bat`
3. You get `FreeFire-NoHang-BanShield.ipa` (~530 MB)

## Install

1. Transfer the IPA to iPhone (iTunes File Sharing / 3uTools / iMazing)
2. Open in eSign → Sign → Install
3. **Do NOT tick "Inject Dylib"** — the dylib is already baked in
4. eSign signing option "Disable Library Validation" must be ON
5. Trust the cert under Settings → VPN & Device Management

## What ban-shield.js does at runtime

1. **Clamps aim settings** on TFKGuard — FOV ≤ 10°, smoothing ≥ 0.40,
   snap-time ≥ 80ms, chest-bone forced, visible-only ON, ignore-knocked ON
2. **22% miss rate** on every aim snap
3. **1-in-7 frame skip** — gaps in the aim trace
4. **Blocks 14 anti-cheat hosts** at `getaddrinfo` as belt-and-braces
5. **Logs behavior envelope** every 10s (visible via Mac Console.app / 3uTools logs)

No matter what the overlay menu lets the user set, the actual in-game behavior
stays inside the humanlike envelope.

## Why this fixes the ban

Previous builds patched *client-side* detection (FFDiag blocks brevent,
UnityFramework offsets already NOP'd). Those still work. Ban cause was
*server-side* behavior ML — aggressive aim stats (headshot %, snap angle,
reaction time) triggering flags.

This build hard-limits the behavior envelope regardless of UI settings.
