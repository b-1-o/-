#define AppName "B1O Bridge"
#define AppVersion "0.2.0"
#define AppPublisher "B1O"
#define AppURL "https://b-1-o.github.io/-/"

[Setup]
AppId={{0B1A9B61-93CF-4E08-9D56-E1D3B1A0B020}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}
AppUpdatesURL={#AppURL}
DefaultDirName={localappdata}\Programs\B1O Bridge
DefaultGroupName=B1O Bridge
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
OutputDir=..\dist
OutputBaseFilename=B1O-Bridge-Setup
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no
Uninstallable=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a B1O Installer shortcut on the desktop"; GroupDescription: "Additional shortcuts:"; Flags: unchecked
Name: "startup"; Description: "Start B1O Bridge when I sign in"; GroupDescription: "Background service:"; Flags: checkedonce

[Files]
Source: "..\package\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\B1O Installer"; Filename: "{app}\open-installer.cmd"
Name: "{group}\B1O Bridge Uninstall"; Filename: "{uninstallexe}"
Name: "{autodesktop}\B1O Installer"; Filename: "{app}\open-installer.cmd"; Tasks: desktopicon

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "B1O Bridge"; ValueData: """{sys}\wscript.exe"" ""{app}\start-hidden.vbs"""; Tasks: startup; Flags: uninsdeletevalue

[Run]
Filename: "{sys}\wscript.exe"; Parameters: """{app}\start-hidden.vbs"""; Description: "Start B1O Bridge now"; Flags: postinstall nowait runhidden skipifsilent
Filename: "{app}\open-installer.cmd"; Description: "Open B1O Installer"; Flags: postinstall nowait shellexec skipifsilent
