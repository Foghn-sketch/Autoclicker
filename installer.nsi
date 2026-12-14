Unicode true
!include "MUI2.nsh"
!define UNKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\AutoClicker"
Name "Автокликер"
OutFile "dist\AutoClickerSetup.exe"
InstallDir "$LOCALAPPDATA\Programs\AutoClicker"
RequestExecutionLevel user
!define MUI_ICON "src\app.ico"
!define MUI_UNICON "src\app.ico"
!define MUI_FINISHPAGE_RUN "$INSTDIR\AutoClicker.exe"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Russian"

Section
  SetOutPath "$INSTDIR"
  File "dist\AutoClicker.exe"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$DESKTOP\Автокликер.lnk" "$INSTDIR\AutoClicker.exe"
  CreateShortcut "$SMPROGRAMS\Автокликер.lnk" "$INSTDIR\AutoClicker.exe"
  WriteRegStr HKCU "${UNKEY}" "DisplayName" "Автокликер"
  WriteRegStr HKCU "${UNKEY}" "DisplayIcon" "$INSTDIR\AutoClicker.exe"
  WriteRegStr HKCU "${UNKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd

Section "Uninstall"
  Delete "$INSTDIR\AutoClicker.exe"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  Delete "$DESKTOP\Автокликер.lnk"
  Delete "$SMPROGRAMS\Автокликер.lnk"
  DeleteRegKey HKCU "${UNKEY}"
  DeleteRegKey HKCU "Software\AutoClicker"
SectionEnd
