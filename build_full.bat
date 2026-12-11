@echo off
setlocal

rem ==========================================================================
rem  build_full.bat - full build (mod.ff + mod.iwd) of BO2 Reimagined Vanilla
rem  Requires: OpenAssetTools (Linker.exe) and PowerShell 7 (pwsh)
rem  Environment variables: OAT_BASE = Linker.exe folder
rem                         OAT_GAME = Black Ops 2 root folder
rem                         OAT_CAMPAIGN = campaign install folder (optional)
rem  The campaign files (so_cmp_afghanistan.ff, common.ff, frontend.ff,
rem  code_post_gfx.ff) are optional: if missing, the assets the mod uses
rem  from them are taken from the original release mod.ff (base_release\mod.ff).
rem  The camos (camo_materials) come from the original mod.ff, because their
rem  images live in the game's .ipak files, which OpenAssetTools can't read.
rem  zone_source\raw: weapon and attachment unique files compiled into mod.ff
rem  (OpenAssetTools looks for weapons\<name> and attachmentunique\<name>);
rem  the copies in weapons\zm and attachmentunique\zm go into mod.iwd.
rem  angola.ff (campaign) is required for the upgraded M16 animation: it is
rem  looked for in OAT_GAME and then in OAT_CAMPAIGN (campaign install folder).
rem ==========================================================================

title Full build - BO2 Reimagined Vanilla

rem mod folder (Reimagined Vanilla) and Jbleezy's original Reimagined folder (only used to copy the base mod.ff and sound banks)
set "MOD_DIR=%localappdata%\Plutonium\storage\t6\mods\zm_reimagined_vanilla"
set "ORIG_DIR=%localappdata%\Plutonium\storage\t6\mods\zm_reimagined"
set "RELEASE_FF=%CD%\base_release\mod.ff"

if not defined OAT_BASE echo [ERROR] OAT_BASE variable not set. & pause & exit /b 1
if not defined OAT_GAME echo [ERROR] OAT_GAME variable not set. & pause & exit /b 1
if not exist "%OAT_BASE%\Linker.exe" echo [ERROR] Linker.exe not found in %OAT_BASE% & pause & exit /b 1

rem keep a copy of the original release mod.ff (first run only)
if not exist "%RELEASE_FF%" (
	if not exist "%ORIG_DIR%\mod.ff" echo [ERROR] %ORIG_DIR%\mod.ff not found to keep as base. & pause & exit /b 1
	mkdir "%CD%\base_release" 2>nul
	copy /y "%ORIG_DIR%\mod.ff" "%RELEASE_FF%" >nul
	echo Original mod.ff saved to base_release\mod.ff
)

"%OAT_BASE%\Linker.exe" ^
--load "%RELEASE_FF%" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\dependencies" ^
--output-folder "%CD%\zone_source\dependencies" ^
camo_materials!mp

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%RELEASE_FF%" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\dependencies" ^
--output-folder "%CD%\zone_source\dependencies" ^
camo_materials!zmb_dlc2

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%RELEASE_FF%" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\dependencies" ^
--output-folder "%CD%\zone_source\dependencies" ^
camo_materials!zmb_dlc4

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials!zmb_dlc4.ff" ^
--load "%CD%\zone_source\dependencies\camo_materials!zmb_dlc2.ff" ^
--load "%CD%\zone_source\dependencies\camo_materials!mp.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\dependencies" ^
--output-folder "%CD%\zone_source\dependencies" ^
camo_materials

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\all\zm_highrise_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_highrise.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\dependencies" ^
--output-folder "%CD%\zone_source\dependencies" ^
outline_techniquesets

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%CD%\zone\all\weapons!metalstorm_mms_sp.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
weapons!metalstorm_mms_sp

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%CD%\zone\all\weapons!exptitus6_sp.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
weapons!exptitus6_sp

if %ERRORLEVEL% neq 0 pause & exit

set "USE_SP=0"
if exist "%OAT_GAME%\zone\all\patch.ff" if exist "%OAT_GAME%\zone\all\common.ff" set "USE_SP=1"
if "%USE_SP%"=="1" (
"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\all\patch.ff" ^
--load "%OAT_GAME%\zone\all\common.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
common
) else (
"%OAT_BASE%\Linker.exe" ^
--load "%RELEASE_FF%" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
common
)

if %ERRORLEVEL% neq 0 pause & exit

set "USE_SP=0"
if exist "%OAT_GAME%\zone\all\code_post_gfx.ff" set "USE_SP=1"
if "%USE_SP%"=="1" (
"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\all\code_post_gfx.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
code_post_gfx
) else (
"%OAT_BASE%\Linker.exe" ^
--load "%RELEASE_FF%" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
code_post_gfx
)

if %ERRORLEVEL% neq 0 pause & exit

set "USE_SP=0"
if exist "%OAT_GAME%\zone\all\frontend_patch.ff" if exist "%OAT_GAME%\zone\all\frontend.ff" set "USE_SP=1"
if "%USE_SP%"=="1" (
"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\all\frontend_patch.ff" ^
--load "%OAT_GAME%\zone\all\frontend.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
frontend
) else (
"%OAT_BASE%\Linker.exe" ^
--load "%RELEASE_FF%" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
frontend
)

if %ERRORLEVEL% neq 0 pause & exit

set "USE_SP=0"
if exist "%OAT_GAME%\zone\all\so_cmp_afghanistan.ff" set "USE_SP=1"
if "%USE_SP%"=="1" (
"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\all\so_cmp_afghanistan.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
afghanistan
) else (
"%OAT_BASE%\Linker.exe" ^
--load "%RELEASE_FF%" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
afghanistan
)

if %ERRORLEVEL% neq 0 pause & exit

set "ANGOLA_FF=%OAT_GAME%\zone\all\angola.ff"
if not exist "%ANGOLA_FF%" set "ANGOLA_FF=%OAT_CAMPAIGN%\zone\all\angola.ff"
if not exist "%ANGOLA_FF%" echo [ERROR] angola.ff not found in OAT_GAME or OAT_CAMPAIGN (campaign install folder). & pause & exit /b 1
"%OAT_BASE%\Linker.exe" ^
--load "%ANGOLA_FF%" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
angola

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%OAT_GAME%\zone\all\patch_mp.ff" ^
--load "%OAT_GAME%\zone\all\common_patch_mp.ff" ^
--load "%OAT_GAME%\zone\all\common_mp.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
common_mp

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\all\code_post_gfx_mp.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
code_post_gfx_mp

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\english\en_code_post_gfx_mp.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
en_code_post_gfx_mp

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%OAT_GAME%\zone\all\patch_zm.ff" ^
--load "%OAT_GAME%\zone\all\common_zm.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
common_zm

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\all\patch_ui_zm.ff" ^
--load "%OAT_GAME%\zone\all\ui_zm.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
ui_zm

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%OAT_GAME%\zone\all\zm_transit_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_transit.ff" ^
--load "%OAT_GAME%\zone\all\so_zclassic_zm_transit.ff" ^
--load "%OAT_GAME%\zone\all\so_zsurvival_zm_transit.ff" ^
--load "%OAT_GAME%\zone\all\so_zencounter_zm_transit.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-asset-search-path "%CD%\zone_source\raw" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
zm_transit

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\all\zm_transit_dr_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_transit_dr.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
zm_transit_dr

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%OAT_GAME%\zone\all\zm_nuked_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_nuked.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-asset-search-path "%CD%\zone_source\raw" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
zm_nuked

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%CD%\zone_source\dependencies\outline_techniquesets.ff" ^
--load "%OAT_GAME%\zone\all\zm_highrise_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_highrise.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-asset-search-path "%CD%\zone_source\raw" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
zm_highrise

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%OAT_GAME%\zone\all\zm_prison_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_prison.ff" ^
--load "%OAT_GAME%\zone\all\so_zencounter_zm_prison.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
zm_prison

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%CD%\zone_source\dependencies\outline_techniquesets.ff" ^
--load "%OAT_GAME%\zone\all\zm_buried_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_buried.ff" ^
--load "%OAT_GAME%\zone\all\so_zclassic_zm_buried.ff" ^
--load "%OAT_GAME%\zone\all\so_zencounter_zm_buried.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-asset-search-path "%CD%\zone_source\raw" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
zm_buried

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%OAT_GAME%\zone\all\zm_tomb_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_tomb.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-asset-search-path "%CD%\zone_source\raw" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
zm_tomb

if %ERRORLEVEL% neq 0 pause & exit

rem MOTD/Origins part icon frame (used by the TranZit, Die Rise and Buried shared parts)
"%OAT_BASE%\Linker.exe" ^
--load "%OAT_GAME%\zone\all\zm_prison_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_prison.ff" ^
--load "%OAT_GAME%\zone\all\zm_tomb_patch.ff" ^
--load "%OAT_GAME%\zone\all\zm_tomb.ff" ^
--load "%OAT_GAME%\zone\all\patch_zm.ff" ^
--load "%OAT_GAME%\zone\all\common_zm.ff" ^
--load "%OAT_GAME%\zone\all\patch_ui_zm.ff" ^
--load "%OAT_GAME%\zone\all\ui_zm.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source\includes" ^
--output-folder "%CD%\zone_source\includes" ^
craftables_hud

if %ERRORLEVEL% neq 0 pause & exit

"%OAT_BASE%\Linker.exe" ^
--load "%CD%\zone_source\dependencies\camo_materials.ff" ^
--load "%CD%\zone_source\dependencies\outline_techniquesets.ff" ^
--load "%CD%\zone_source\includes\weapons!metalstorm_mms_sp.ff" ^
--load "%CD%\zone_source\includes\weapons!exptitus6_sp.ff" ^
--load "%CD%\zone_source\includes\common.ff" ^
--load "%CD%\zone_source\includes\code_post_gfx.ff" ^
--load "%CD%\zone_source\includes\frontend.ff" ^
--load "%CD%\zone_source\includes\afghanistan.ff" ^
--load "%CD%\zone_source\includes\angola.ff" ^
--load "%CD%\zone_source\includes\common_mp.ff" ^
--load "%CD%\zone_source\includes\code_post_gfx_mp.ff" ^
--load "%CD%\zone_source\includes\en_code_post_gfx_mp.ff" ^
--load "%CD%\zone_source\includes\common_zm.ff" ^
--load "%CD%\zone_source\includes\ui_zm.ff" ^
--load "%CD%\zone_source\includes\zm_transit.ff" ^
--load "%CD%\zone_source\includes\zm_transit_dr.ff" ^
--load "%CD%\zone_source\includes\zm_nuked.ff" ^
--load "%CD%\zone_source\includes\zm_highrise.ff" ^
--load "%CD%\zone_source\includes\zm_prison.ff" ^
--load "%CD%\zone_source\includes\zm_buried.ff" ^
--load "%CD%\zone_source\includes\zm_tomb.ff" ^
--load "%CD%\zone_source\includes\craftables_hud.ff" ^
--base-folder "%OAT_BASE%" ^
--add-asset-search-path "%CD%" ^
--add-source-search-path "%CD%\zone_source;%CD%\zone_source\dependencies;%CD%\zone_source\includes" ^
--output-folder "%CD%" ^
mod

if %ERRORLEVEL% neq 0 pause & exit

del /s /q "%CD%\zone_source\*.ff" 1>nul

pwsh -Command "Compress-Archive -Force -Path attachmentunique,images,maps,scripts,ui,ui_mp,weapons -DestinationPath mod.iwd"

if %ERRORLEVEL% neq 0 pause & exit

if not exist "%MOD_DIR%" mkdir "%MOD_DIR%"
xcopy /i /y mod.ff "%MOD_DIR%" >nul
xcopy /i /y mod.iwd "%MOD_DIR%" >nul
xcopy /i /y mod.json "%MOD_DIR%" >nul
for %%f in (sabs,sabl) do if exist *.%%f xcopy /i /y *.%%f "%MOD_DIR%" >nul
rem sound banks: if the build didn't make them, use the ones from the original Reimagined
for %%f in (sabs,sabl) do if not exist "%MOD_DIR%\*.%%f" if exist "%ORIG_DIR%\*.%%f" xcopy /i /y "%ORIG_DIR%\*.%%f" "%MOD_DIR%" >nul

del mod.iwd
del mod.ff

echo.
echo Full build copied to %MOD_DIR%
pause
