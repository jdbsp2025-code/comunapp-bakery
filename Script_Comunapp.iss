[Setup]
; --- DATOS DE TU APLICACIÓN ---
AppName=COMUNAPP Gestión de Panadería
AppVersion=1.0
AppPublisher=Manuel Parra Jr @Manartstudio
AppVerName=COMUNAPP 2.0

; --- RUTA DE INSTALACIÓN (Crítico para que guarde los datos) ---
DefaultDirName={localappdata}\COMUNAPP
DefaultGroupName=COMUNAPP

; --- DÓNDE SE GUARDARÁ EL INSTALADOR ---
OutputDir=C:\Users\Usuario\Desktop\Instalador_Panaderia
OutputBaseFilename=Instalar_COMUNAPP_Final
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=lowest

[Files]
; --- ARCHIVOS A COPIAR ---
; Toma todo el motor compilado de la carpeta dist
Source: "C:\Users\Usuario\Desktop\Panaderia_Pro\dist\run_app\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
; --- ACCESOS DIRECTOS ---
Name: "{autodesktop}\COMUNAPP"; Filename: "{app}\run_app.exe"
Name: "{group}\COMUNAPP"; Filename: "{app}\run_app.exe"

[Run]
; --- EJECUTAR AL TERMINAR LA INSTALACIÓN ---
Filename: "{app}\run_app.exe"; Description: "Abrir COMUNAPP ahora"; Flags: postinstall skipifsilent nowait