; Inno Setup script for StarshipBattles.
; Compile with Tools\build-installer.ps1 (expects a release build in Builds\Release).

#define AppName "StarshipBattles"
#define AppVersion "1.0.0"
#define AppPublisher "Eric Eide"
#define AppURL "https://github.com/ericej1/StarshipBattles-Installer"
#define AppExeName "StarshipBattles.exe"

[Setup]
AppId={{5EEF481A-66B5-41C7-A991-3ECA105F2DBD}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
; No admin needed by default: installs to the per-user Programs folder.
; The dialog still lets users elevate to install machine-wide.
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir=..\Builds\Installer
OutputBaseFilename={#AppName}-Setup-{#AppVersion}
UninstallDisplayIcon={app}\{#AppExeName}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\Builds\Release\*"; DestDir: "{app}"; \
    Excludes: "StarshipBattles_BurstDebugInformation_DoNotShip\*"; \
    Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExeName}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "{cm:LaunchProgram,{#AppName}}"; \
    Flags: nowait postinstall skipifsilent
