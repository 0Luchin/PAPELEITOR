# 🗑️ PAPELEITOR

**PAPELEITOR** es una herramienta ligera en formato Batch que permite personalizar el nombre de la **Papelera de Reciclaje** en Windows de manera rápida y segura.

## 🚀 Características
- [cite_start]**Personalización Total**: Cambia el nombre "Papelera de reciclaje" por el que tú quieras[cite: 3].
- [cite_start]**Restauración en un clic**: Opción para volver al nombre original de Windows en cualquier momento[cite: 3].
- [cite_start]**Actualización en Tiempo Real**: Reinicia el proceso `explorer.exe` automáticamente para aplicar los cambios sin reiniciar el PC[cite: 3].
- [cite_start]**Interfaz Retro**: Estilo visual "Hacker" con arte ASCII y colores personalizados.

## 🛠️ Cómo usarlo
1. Descarga el archivo `PAPELEITOR.bat`.
2. [cite_start]Ejecútalo como **Administrador** (necesario para modificar el registro de Windows)[cite: 3].
3. [cite_start]Elige la opción **1** para renombrar o la **2** para restaurar[cite: 3].
4. ¡Listo! [cite_start]El explorador de archivos se reiniciará solo para mostrar el nuevo nombre[cite: 3].

## 💻 Código Destacado
El script utiliza la edición de la clave de registro CLSID de la papelera:
[cite_start]`HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID\{645FF040-5081-101B-9F08-00AA002F954E}` [cite: 3]

---
Desarrollado por [0Luchin](https://github.com/0Luchin)
