#define MyAppName               "Terminal Console"
#define MyAppExeName            "WindowsTerminal.exe"
#ifndef MyAppVersion
  #define MyAppVersion          "1.0.0.0"
#endif
#define MyAppPublisher          "SGSS"
#define MyAppSupportURL         "https://donate-to-sgss.pages.dev/"
#define MyAppUpdatesURL         "https://github.com/English-Hub1/Terminal-Console/releases"
#define MyAppCopyrightYear      GetDateTimeString('yyyy','','')

[Setup]
AppId={{63A8C5B3-A27E-45A4-9F4E-3AE0CD2F8D73}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppSupportURL}
AppSupportURL={#MyAppSupportURL}
AppUpdatesURL={#MyAppUpdatesURL}
AppCopyright=Copyright (C) {#MyAppCopyrightYear} SGSS
WizardStyle=modern
SetupIconFile=..\res\terminal.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName}
VersionInfoDescription={#MyAppName} Installer
VersionInfoCompany={#MyAppPublisher}
VersionInfoVersion={#MyAppVersion}
VersionInfoProductName={#MyAppName}
VersionInfoProductVersion={#MyAppVersion}
OutputDir=output
OutputBaseFilename=Terminal-Console-Setup
ArchitecturesInstallIn64BitMode=x64compatible
ArchitecturesAllowed=x64compatible
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
DirExistsWarning=no
CloseApplications=yes
MinVersion=10.0.19041
SetupLogging=yes
Compression=lzma2
SolidCompression=yes
LicenseFile=..\LICENSE

[Tasks]
Name: DesktopIcon; Description: "Create a desktop shortcut"; Flags: unchecked

[Files]
Source: "..\dist\*"; DestDir: "{app}"; Excludes: ".portable"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\NOTICE.md"; DestDir: "{app}"; Flags: ignoreversion

[InstallDelete]
Type: files; Name: "{app}\.portable"

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"
Name: "{group}\Uninstall {#MyAppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"; Tasks: DesktopIcon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Launch {#MyAppName}"; Flags: nowait postinstall runasoriginaluser skipifsilent
Filename: "{#MyAppUpdatesURL}"; Description: "View {#MyAppName} Releases"; Flags: nowait postinstall skipifsilent shellexec unchecked
Filename: "{#MyAppSupportURL}"; Description: "Donate / Support SGSS"; Flags: nowait postinstall skipifsilent shellexec unchecked
