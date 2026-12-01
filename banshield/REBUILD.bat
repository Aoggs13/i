@echo off
echo Reassembling FreeFire-NoHang-BanShield.ipa from parts...
copy /b part_00+part_01+part_02+part_03+part_04+part_05 FreeFire-NoHang-BanShield.ipa >nul
if exist FreeFire-NoHang-BanShield.ipa (
    echo [+] done. output: FreeFire-NoHang-BanShield.ipa
    echo     next: transfer to iPhone, open in eSign, sign + install
    echo     do NOT enable Inject Dylib in eSign - already injected
) else (
    echo [!] rebuild failed
)
pause
