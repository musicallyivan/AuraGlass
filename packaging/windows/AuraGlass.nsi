Unicode true
RequestExecutionLevel user
!include "LogicLib.nsh"
!ifndef VERSION
  !define VERSION "1.0.0"
!endif
!define KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\musicallyivan.AuraGlass"
Name "AuraGlass"
OutFile "AuraGlass-${VERSION}-Setup.exe"
InstallDir "$APPDATA\spicetify\Themes\AuraGlass"
VIProductVersion "${VERSION}.0"
VIAddVersionKey "ProductName" "AuraGlass"
VIAddVersionKey "CompanyName" "musicallyivan"
VIAddVersionKey "FileDescription" "AuraGlass for Spicetify"
VIAddVersionKey "FileVersion" "${VERSION}"
VIAddVersionKey "LegalCopyright" "musicallyivan"
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles

Section
  ; Always use the per-user theme path, including during silent installation.
  StrCpy $INSTDIR "$APPDATA\spicetify\Themes\AuraGlass"
  ReadRegStr $0 HKCU "${KEY}" "InstallLocation"
  ${If} $0 != $INSTDIR
  ${AndIf} ${FileExists} "$INSTDIR\*.*"
    MessageBox MB_OK|MB_ICONSTOP "Move your existing AuraGlass folder before installing: $INSTDIR" /SD IDOK
    SetErrorLevel 1
    Abort
  ${EndIf}
  ClearErrors
  SetOutPath "$INSTDIR"
  File "..\..\user.css"
  File "..\..\color.ini"
  File "..\..\theme.js"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  WriteRegStr HKCU "${KEY}" "DisplayName" "AuraGlass"
  WriteRegStr HKCU "${KEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${KEY}" "Publisher" "musicallyivan"
  WriteRegStr HKCU "${KEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegStr HKCU "${KEY}" "QuietUninstallString" '"$INSTDIR\Uninstall.exe" /S'
  WriteRegDWORD HKCU "${KEY}" "NoModify" 1
  WriteRegDWORD HKCU "${KEY}" "NoRepair" 1
  IfErrors 0 done
    SetErrorLevel 1
    Abort
  done:
SectionEnd

Section "Uninstall"
  StrCpy $INSTDIR "$APPDATA\spicetify\Themes\AuraGlass"
  Delete "$INSTDIR\theme.js"
  Delete "$INSTDIR\user.css"
  Delete "$INSTDIR\color.ini"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "${KEY}"
SectionEnd
