[Setup]
AppId={{393E41C9-54AA-4BA2-AF1B-0A9E2469FF12}
AppName=NyxGram
AppVersion=1.0
AppPublisher=NyxGram
DefaultDirName={userappdata}\NyxGram Desktop
DisableProgramGroupPage=yes
OutputDir={#OUT}
OutputBaseFilename=NyxGram-Setup
SetupIconFile={#ICO}
UninstallDisplayIcon={app}\NyxGram.exe
PrivilegesRequired=lowest
Compression=lzma2/max
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"

[Tasks]
Name: "desktopicon"; Description: "Ярлык на рабочем столе"

[Files]
Source: "{#SRC}\NyxGram.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SRC}\modules\*"; DestDir: "{app}\modules"; Flags: ignoreversion recursesubdirs createallsubdirs skipifsourcedoesntexist

[Icons]
Name: "{userprograms}\NyxGram"; Filename: "{app}\NyxGram.exe"
Name: "{userdesktop}\NyxGram"; Filename: "{app}\NyxGram.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\NyxGram.exe"; Description: "Запустить NyxGram"; Flags: nowait postinstall skipifsilent
