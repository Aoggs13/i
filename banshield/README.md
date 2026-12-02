# FF 1.132.1 r31 NoHang — Clean build (no Frida)

Why no Frida: iOS 18.2 codesigning monitor kills FridaGadget initializer
(CODESIGNING / Invalid Page). Sideload signing cannot grant the JIT
entitlement Frida needs. Ban-shield automation is OFF; you tune manually
in the TFK menu.

## Install

1. Download `FreeFire-NoHang-Clean.ipa`
2. Transfer to iPhone (iTunes File Sharing / 3uTools)
3. eSign → Sign → Install (NO "Inject Dylib")
4. eSign "Disable Library Validation" ON
5. Trust cert in Settings → VPN & Device Management

## Manual safe settings in the TFK menu (critical for ban avoidance)

| Setting | Safe value |
|---|---|
| Aim FOV | 8 – 10° |
| Aim Smoothing | 0.40 – 0.50 |
| Aim Snap Time | 0.08 – 0.12 s |
| Aim Bone | chest (NOT head) |
| Visible Only | ON |
| Ignore Knocked | ON |
| Require Visible Target | ON |

Server-side ML watches headshot %, snap angle, reaction time. Head-bone +
0 smoothing + wide FOV + wall-shoot gets flagged in 1-5 matches. Chest-
bone + 0.4+ smoothing + visible-only lets you play days before any
scrutiny.

ESP/radar/no-recoil are not what gets you banned — aggressive aim is.
