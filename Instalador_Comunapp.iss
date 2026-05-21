; ========================================================
; Script de Instalación para COMUNAPP - Panadería de Manuel
; ========================================================

[Setup]
; ID único del programa
AppId={{C098A1-B234-4567-8901-COMUNAPP_MANUEL}
AppName=COMUNAPP
AppVersion=1.0
AppPublisher=Manuel Bakery
DefaultDirName={autopf}\COMUNAPP
DefaultGroupName=COMUNAPP

; --- ICONO DEL INSTALADOR (El que se ve en el archivo .exe que envías) ---
; Apuntamos a la carpeta assets donde tienes el icono original
SetupIconFile=C:\Users\Usuario\Desktop\Panaderia_Pro\assets\comunaatures.ico

Compression=lzma
SolidCompression=yes
WizardStyle=modern
DisableDirPage=no
DisableProgramGroupPage=yes

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; 1. El ejecutable principal
Source: "C:\Users\Usuario\Desktop\Panaderia_Pro\dist\run_app\run_app.exe"; DestDir: "{app}"; Flags: ignoreversion

; 2. Todos los archivos de soporte, librerías y la carpeta _internal (Fundamental para Streamlit)
Source: "C:\Users\Usuario\Desktop\Panaderia_Pro\dist\run_app\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

; 3. Aseguramos que el icono se copie a la carpeta de instalación para el acceso directo
Source: "C:\Users\Usuario\Desktop\Panaderia_Pro\assets\comunaatures.ico"; DestDir: "{app}\assets"; Flags: ignoreversion

[Icons]
; Icono en el Menú Inicio
Name: "{group}\COMUNAPP"; Filename: "{app}\run_app.exe"; IconFilename: "{app}\assets\comunaatures.ico"

; Icono en el Escritorio (Aquí es donde se verá el logo de tu panadería)
Name: "{autodesktop}\COMUNAPP"; Filename: "{app}\run_app.exe"; Tasks: desktopicon; IconFilename: "{app}\assets\comunaatures.ico"

[Run]
; Opción para arrancar el programa apenas termine de instalar
Description: "{cm:LaunchProgram,COMUNAPP}"; Filename: "{app}\run_app.exe"; Flags: nowait postinstall skipifsilent