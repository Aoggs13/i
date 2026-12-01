# FF 1.132.1 r31 NoHang + BanShield

Single-file patched IPA (~530MB via Git LFS). Install:

1. Download `FreeFire-NoHang-BanShield.ipa`
2. Transfer to iPhone (iTunes File Sharing / 3uTools)
3. eSign → Sign → Install
4. **Do NOT tick "Inject Dylib"** — already baked in
5. eSign signing: "Disable Library Validation" must be ON
6. Settings → VPN & Device Management → cert → Trust
7. Launch FF

Runtime ban-shield.js clamps TFKGuard aim to humanlike envelope
(FOV ≤10°, smoothing ≥0.40, 22% miss, 1-in-7 frame skip, +14 host DNS block).
