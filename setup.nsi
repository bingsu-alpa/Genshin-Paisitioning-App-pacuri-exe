Unicode true
!include "MUI2.nsh"
Name "Genshin Paisitioning App"
OutFile "dist/Genshin-Paisitioning-Setup-1.0.1.exe"
InstallDir "$LOCALAPPDATA\genshin-paisitioning"
RequestExecutionLevel user
SetCompressor /SOLID lzma
VIProductVersion "1.0.1.0"
VIAddVersionKey "ProductName" "Genshin Paisitioning App Installer"
VIAddVersionKey "FileDescription" "Per-user offline installer"
VIAddVersionKey "FileVersion" "1.0.1"
!define MUI_ABORTWARNING
!define MUI_FINISHPAGE_RUN
!define MUI_FINISHPAGE_RUN_FUNCTION LaunchApp
!define MUI_FINISHPAGE_RUN_TEXT "원신 파이지셔닝 실행"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Korean"
Function .onInit
  SetShellVarContext current
  StrCpy $INSTDIR "$LOCALAPPDATA\genshin-paisitioning"
FunctionEnd
Section "Install"
  SetOutPath "$INSTDIR"
  ClearErrors
  File "payload/genshin_paisitioning_app.exe"
  IfErrors install_failed
  SetOutPath "$INSTDIR\cvAutoTrack"
  File "payload/cvAutoTrack/*"
  IfErrors install_failed
  SetOutPath "$INSTDIR\cache"
  SetOverwrite off
  File "payload/cache/*"
  SetOutPath "$INSTDIR"
  SetOverwrite on
  IfFileExists "$INSTDIR\config.json" 0 config_ready
  ClearErrors
  CopyFiles /SILENT "$INSTDIR\config.json" "$INSTDIR\config.pre-1.0.1.bak.json"
  IfErrors install_failed
config_ready:
  File "payload/config.json"
  SetOverwrite on
  WriteRegStr HKCU "Software\Classes\genshin-paisitioning" "" "URL: genshin-paisitioning Protocol"
  WriteRegStr HKCU "Software\Classes\genshin-paisitioning" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\genshin-paisitioning\DefaultIcon" "" '$\"$INSTDIR\genshin_paisitioning_app.exe$\",0'
  WriteRegStr HKCU "Software\Classes\genshin-paisitioning\shell\open" "FriendlyAppName" "원신 파이지셔닝"
  WriteRegStr HKCU "Software\Classes\genshin-paisitioning\shell\open\command" "" '$\"$INSTDIR\genshin_paisitioning_app.exe$\" $\"%1$\"'
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\GenshinPaisitioningPacuri" "DisplayName" "Genshin Paisitioning App"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\GenshinPaisitioningPacuri" "DisplayVersion" "1.0.1 (App 1.2.2)"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\GenshinPaisitioningPacuri" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\GenshinPaisitioningPacuri" "UninstallString" '$\"$INSTDIR\Uninstall.exe$\"'
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\GenshinPaisitioningPacuri" "NoModify" 1
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\GenshinPaisitioningPacuri" "NoRepair" 1
  CreateDirectory "$SMPROGRAMS\Genshin Paisitioning"
  CreateShortCut "$SMPROGRAMS\Genshin Paisitioning\Genshin Paisitioning.lnk" "$INSTDIR\genshin_paisitioning_app.exe" "genshin-paisitioning://launch"
  Goto install_done
install_failed:
  MessageBox MB_ICONSTOP "파일을 설치할 수 없습니다. 실행 중인 원신 파이지셔닝을 종료한 뒤 설치기를 다시 실행해 주세요."
  SetErrorLevel 1
  Abort
install_done:
SectionEnd
Function LaunchApp
  SetOutPath "$INSTDIR"
  Exec '$\"$INSTDIR\genshin_paisitioning_app.exe$\" genshin-paisitioning://launch'
FunctionEnd
Section "Uninstall"
  Delete "$INSTDIR\genshin_paisitioning_app.exe"
  IfErrors 0 +3
    MessageBox MB_ICONSTOP "앱을 종료한 뒤 제거를 다시 실행해 주세요."
    Abort
  Delete "$INSTDIR\cvAutoTrack\cvAutoTrack.dll"
  Delete "$INSTDIR\cvAutoTrack\cvAutoTrack.md5"
  Delete "$INSTDIR\cvAutoTrack\version.tag"
  RMDir "$INSTDIR\cvAutoTrack"
  Delete "$SMPROGRAMS\Genshin Paisitioning\Genshin Paisitioning.lnk"
  RMDir "$SMPROGRAMS\Genshin Paisitioning"
  ReadRegStr $0 HKCU "Software\Classes\genshin-paisitioning\shell\open\command" ""
  StrCmp $0 '$\"$INSTDIR\genshin_paisitioning_app.exe$\" $\"%1$\"' 0 +2
    DeleteRegKey HKCU "Software\Classes\genshin-paisitioning"
  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\GenshinPaisitioningPacuri"
  Delete "$INSTDIR\Uninstall.exe"
  ; Retain config, caches and unknown user files.
  RMDir "$INSTDIR"
SectionEnd
