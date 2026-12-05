@echo off
pwsh -Command "Compress-Archive -Force -Path attachmentunique,images,maps,scripts,ui,ui_mp,weapons -DestinationPath mod.iwd"
xcopy /i /y mod.iwd "%localappdata%\Plutonium\storage\t6\mods\zm_reimagined_vanilla"
del mod.iwd
