; The installer for Windows, made by packaging/windows.sh with Inno Setup 6. It installs for one
; person and asks for no administrator.
; https://jrsoftware.org/ishelp/

[Setup]
AppId=app.zephon.player
AppName=Zephon
AppVersion={#Version}
AppVerName=Zephon {#Version}
AppPublisher=Zephon
VersionInfoVersion={#Version}
MinVersion=10.0.17763
ArchitecturesAllowed={#Machine}
ArchitecturesInstallIn64BitMode={#Machine}
PrivilegesRequired=lowest
DefaultDirName={autopf}\Zephon
DisableProgramGroupPage=yes
DisableReadyPage=yes
; A player that runs is asked to end below. One that does not is ended.
CloseApplications=force
RestartApplications=no
SetupIconFile=zephon.ico
UninstallDisplayIcon={app}\Zephon.exe
WizardStyle=modern dynamic
Compression=lzma2/ultra64
ChangesAssociations=yes
SolidCompression=yes
LZMAUseSeparateProcess=yes
OutputDir={#Out}
OutputBaseFilename={#Name}

[InstallDelete]
; What an earlier version had and this one has not must not stay between its libraries.
Type: filesandordirs; Name: "{app}\helpers"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"

[Files]
Source: "{#Folder}\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
; Windows knows the player by this name: in the taskbar, and beside its media keys.
Name: "{autoprograms}\Zephon"; Filename: "{app}\Zephon.exe"; AppUserModelID: "app.zephon.player"
Name: "{autodesktop}\Zephon"; Filename: "{app}\Zephon.exe"; AppUserModelID: "app.zephon.player"; Tasks: desktopicon

[Registry]
; Zephon writes the name for its notifications there by itself.
Root: HKCU; Subkey: "Software\Classes\AppUserModelId\app.zephon.player"; Flags: dontcreatekey uninsdeletekey

Root: HKCU; Subkey: "Software\Classes\Zephon.Audio"; ValueType: string; ValueData: "Zephon Audio"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Zephon.Audio\DefaultIcon"; ValueType: string; ValueData: "{app}\Zephon.exe,0"
Root: HKCU; Subkey: "Software\Classes\Zephon.Audio\shell\open\command"; ValueType: string; ValueData: """{app}\Zephon.exe"" ""%1"""
Root: HKCU; Subkey: "Software\Zephon"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Zephon\Capabilities"; ValueType: string; ValueName: "ApplicationName"; ValueData: "Zephon"
Root: HKCU; Subkey: "Software\Zephon\Capabilities"; ValueType: string; ValueName: "ApplicationDescription"; ValueData: "Zephon music player"
Root: HKCU; Subkey: "Software\RegisteredApplications"; ValueType: string; ValueName: "Zephon"; ValueData: "Software\Zephon\Capabilities"; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\shell\open\command"; ValueType: string; ValueData: """{app}\Zephon.exe"" ""%1"""
Root: HKCU; Subkey: "Software\Classes\.mp3\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".mp3"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".mp3"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\.flac\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".flac"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".flac"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\.ogg\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".ogg"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".ogg"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\.opus\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".opus"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".opus"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\.m4a\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".m4a"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".m4a"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\.aac\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".aac"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".aac"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\.wav\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".wav"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".wav"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\.aiff\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".aiff"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".aiff"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\.aif\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".aif"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".aif"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\.wma\OpenWithProgids"; ValueType: string; ValueName: "Zephon.Audio"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Zephon\Capabilities\FileAssociations"; ValueType: string; ValueName: ".wma"; ValueData: "Zephon.Audio"
Root: HKCU; Subkey: "Software\Classes\Applications\Zephon.exe\SupportedTypes"; ValueType: string; ValueName: ".wma"; ValueData: ""

[Run]
Filename: "{app}\Zephon.exe"; Description: "{cm:LaunchProgram,Zephon}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
; What can be fetched again. The library, the settings and passwords stay.
Type: filesandordirs; Name: "{localappdata}\Zephon"
Type: filesandordirs; Name: "{userappdata}\Zephon\modules"

[Code]
{ Has a player that runs save everything and end. }
procedure EndZephon();
var
  Player: String;
  Ended: Integer;
begin
  Player := ExpandConstant('{app}\Zephon.exe');
  if FileExists(Player) then
    Exec(Player, '--quit', '', SW_HIDE, ewWaitUntilTerminated, Ended);
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
begin
  EndZephon();
  Result := '';
end;

function InitializeUninstall(): Boolean;
begin
  EndZephon();
  Result := True;
end;
