; NSIS installer for the Windows build of Qalculate! (GTK UI). Built by windows/package.sh.
Unicode true
!include "MUI2.nsh"

Name "Qalculate!"
OutFile "${OUTFILE}"
InstallDir "$LOCALAPPDATA\Programs\Qalculate"
RequestExecutionLevel user
SetCompressor /SOLID lzma

!define UNINST_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\Qalculate-Win11"
!define MUI_ICON "data\icons\qalculate-windows.ico"
!define MUI_UNICON "data\icons\qalculate-windows.ico"

!insertmacro MUI_PAGE_LICENSE "COPYING"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\bin\qalculate-gtk.exe"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Section "Install"
	SetOutPath "$INSTDIR"
	File /r "${SRCDIR}\*.*"
	WriteUninstaller "$INSTDIR\uninstall.exe"
	CreateShortcut "$SMPROGRAMS\Qalculate!.lnk" "$INSTDIR\bin\qalculate-gtk.exe"
	WriteRegStr HKCU "${UNINST_KEY}" "DisplayName" "Qalculate!"
	WriteRegStr HKCU "${UNINST_KEY}" "DisplayVersion" "${VERSION}"
	WriteRegStr HKCU "${UNINST_KEY}" "Publisher" "Qalculate! fork"
	WriteRegStr HKCU "${UNINST_KEY}" "DisplayIcon" "$INSTDIR\bin\qalculate-gtk.exe"
	WriteRegStr HKCU "${UNINST_KEY}" "UninstallString" '"$INSTDIR\uninstall.exe"'
	WriteRegDWORD HKCU "${UNINST_KEY}" "NoModify" 1
	WriteRegDWORD HKCU "${UNINST_KEY}" "NoRepair" 1
SectionEnd

Section "Uninstall"
	Delete "$SMPROGRAMS\Qalculate!.lnk"
	RMDir /r "$INSTDIR"
	DeleteRegKey HKCU "${UNINST_KEY}"
SectionEnd
