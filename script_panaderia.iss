[Setup]
AppName=COMUNAPP - Panadería Lanceros Atures
AppVersion=1.0
AppPublisher=Manuel
DefaultDirName={autopf}\COMUNAPP
DefaultGroupName=COMUNAPP
OutputDir=C:\Users\Usuario\Desktop
OutputBaseFilename=Instalador_COMUNAPP
; Asegúrate de que esta ruta apunte a tu icono
SetupIconFile=C:\Users\Usuario\Desktop\Panaderia_Pro\assets\comunapp.ico
Compression=lzma2/ultra64
SolidCompression=yes
PrivilegesRequired=admin

[Dirs]
; Permisos para que la App lea y escriba sin problemas en Windows
Name: "{app}"; Permissions: users-full
Name: "{userappdata}\COMUNAPP"; Permissions: users-full

[Files]
; Metemos toda la carpeta dist/run_app recién horneada
Source: "C:\Users\Usuario\Desktop\Panaderia_Pro\dist\run_app\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
; Acceso directo con tu logo de la panadería en el escritorio
Name: "{autodesktop}\COMUNAPP"; Filename: "{app}\run_app.exe"; IconFilename: "{app}\assets\comunapp.ico"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Run]
Filename: "{app}\run_app.exe"; Description: "Abrir COMUNAPP ahora"; Flags: nowait postinstall skipifsilent