; NSIS installer for the Windows 11 build of Qalculate! (GTK UI). Built by windows/package.sh.
Unicode true
!include "MUI2.nsh"

Name "Qalculate! (Windows 11)"
OutFile "${OUTFILE}"
InstallDir "$LOCALAPPDATA\Programs\Qalculate-Win11"
RequestExecutionLevel user
SetCompressor /SOLID lzma

!define UNINST_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\Qalculate-Win11"
!define MUI_ICON "data\icons\qalculate.ico"
!define MUI_UNICON "data\icons\qalculate.ico"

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
	CreateShortcut "$SMPROGRAMS\Qalculate! (Windows 11).lnk" "$INSTDIR\bin\qalculate-gtk.exe"
	WriteRegStr HKCU "${UNINST_KEY}" "DisplayName" "Qalculate! (Windows 11)"
	WriteRegStr HKCU "${UNINST_KEY}" "DisplayVersion" "${VERSION}"
	WriteRegStr HKCU "${UNINST_KEY}" "Publisher" "Qalculate! fork"
	WriteRegStr HKCU "${UNINST_KEY}" "DisplayIcon" "$INSTDIR\bin\qalculate-gtk.exe"
	WriteRegStr HKCU "${UNINST_KEY}" "UninstallString" '"$INSTDIR\uninstall.exe"'
	WriteRegDWORD HKCU "${UNINST_KEY}" "NoModify" 1
	WriteRegDWORD HKCU "${UNINST_KEY}" "NoRepair" 1
SectionEnd

Section "Uninstall"
	Delete "$SMPROGRAMS\Qalculate! (Windows 11).lnk"
	RMDir /r "$INSTDIR"
	DeleteRegKey HKCU "${UNINST_KEY}"
SectionEnd
