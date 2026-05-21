import os
import sys
import json
import platform

def resource_path(relative_path):
    """ Encuentra imágenes dentro del ejecutable """
    try:
        base_path = sys._MEIPASS
    except Exception:
        base_path = os.path.abspath(".")
    return os.path.join(base_path, relative_path)

def obtener_ruta_datos(nombre_archivo):
    """ Ruta segura para Windows y Linux """
    sistema = platform.system()
    
    # Para desarrollo local o Render, usar directorio 'data' en el proyecto
    if sistema == "Windows" and os.environ.get('RENDER') != 'true':
        # Solo Windows local usa AppData
        carpeta_base = os.environ.get('APPDATA')
        if not carpeta_base:
            carpeta_base = os.path.expanduser('~')
        carpeta_segura = os.path.join(carpeta_base, 'COMUNAPP')
    else:
        # Linux (Render) o cualquier otro SO
        # Usar carpeta 'data' en el directorio actual
        carpeta_segura = os.path.join(os.getcwd(), 'data')
    
    # Crear carpeta si no existe
    os.makedirs(carpeta_segura, exist_ok=True)
    
    return os.path.join(carpeta_segura, nombre_archivo)

def cargar_json(nombre_archivo, valor_por_defecto):
    """ Lee datos de forma segura """
    try:
        ruta = obtener_ruta_datos(nombre_archivo)
        if os.path.exists(ruta):
            with open(ruta, 'r', encoding='utf-8') as f:
                return json.load(f)
        return valor_por_defecto
    except Exception as e:
        print(f"Error al cargar {nombre_archivo}: {e}")
        return valor_por_defecto

def guardar_json(nombre_archivo, datos):
    """ Escribe datos en el disco duro de forma permanente """
    try:
        ruta = obtener_ruta_datos(nombre_archivo)
        with open(ruta, 'w', encoding='utf-8') as f:
            json.dump(datos, f, indent=4, ensure_ascii=False)
        return True
    except Exception as e:
        print(f"Error al guardar {nombre_archivo}: {e}")
        return False