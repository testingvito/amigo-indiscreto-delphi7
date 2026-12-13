# Amigo Indiscreto v1.0

Aplicación de escritorio para organizar sorteos de **Amigo Indiscreto** sin auto-asignación. Desarrollada por **Víctor Eduardo Carreño Cáceres (@testingvito)** con Borland Delphi 7 y Object Pascal.

## Entorno de desarrollo

- **Entorno:** Borland Delphi 7
- **Arquitectura:** Windows 32 bits
- **Lenguaje:** Object Pascal
- **Componentes principales:** VCL, `TDateTimePicker`, `TStringGrid`, `TStringList`, COM Automation y WinMM mediante uFMOD

## Características principales

- Sorteo sin auto-asignación para hasta **20 participantes**.
- Importación masiva desde archivos CSV separados por **coma** o **punto y coma**.
- Selector de fecha del evento mediante `TDateTimePicker`.
- Exportación de una planilla maestra para el organizador en **Excel (.xls)**.
- Generación alternativa de la planilla maestra en **CSV** cuando Excel no está disponible.
- Creación automática de una tarjeta `.txt` individual por participante en `Tarjetas_Participantes/`.
- Música chiptune embebida desde `INDISCRETO.xm`, reproducida mediante `uFMOD` y WinMM.
- Botón para silenciar o volver a activar la música.

## Requisitos

- Windows 32 bits.
- Borland Delphi 7 instalado.
- Microsoft Excel, opcionalmente, para guardar directamente la planilla maestra en formato `.xls`.
- El recurso `musica.res` debe existir antes de compilar el proyecto.

## Compilación

1. Abra una ventana de símbolos del sistema de Windows.
2. Ubíquese en la carpeta del proyecto:

   ```cmd
   cd C:\Proyectos\AmigoIndiscreto
   ```

3. Compile el recurso de música con `brcc32.exe`. Normalmente se encuentra en la carpeta `Bin` de Delphi 7:

   ```cmd
   "C:\Program Files\Borland\Delphi7\Bin\brcc32.exe" musica.rc -fo musica.res
   ```

   Si `brcc32.exe` está disponible en la variable `PATH`, el comando puede abreviarse:

   ```cmd
   brcc32.exe musica.rc -fo musica.res
   ```

4. Abra `Project1.dpr` desde el IDE de Borland Delphi 7.
5. Seleccione **Project > Build Project1** o presione **Ctrl+F9**.
6. Ejecute el programa con **Run > Run** o **F9**.

El proyecto incluye `Project1.res`, `musica.res`, `INDISCRETO.xm`, `musica.rc`, `uFMOD.pas` y `ufmod.obj`, necesarios para compilar y ejecutar la aplicación.

## Uso básico

1. Ingrese los nombres uno por uno o importe un archivo CSV.
2. Seleccione la fecha del evento.
3. Pulse **REALIZAR SORTEO**.
4. Pulse **Guardar Resultados en Excel (.xls)**.
5. Elija dónde guardar la planilla maestra.

La aplicación genera las tarjetas individuales en la subcarpeta `Tarjetas_Participantes/` situada junto al archivo maestro. Si Excel no está disponible, crea el archivo maestro en formato CSV.

## Archivos fuente y recursos

- `Project1.dpr`: programa principal.
- `Project1.res`: recurso del proyecto.
- `Unit1.pas`: lógica de la aplicación.
- `Unit1.dfm`: interfaz VCL.
- `uFMOD.pas`: interfaz de reproducción de música.
- `ufmod.obj`: objeto nativo requerido por uFMOD.
- `INDISCRETO.xm`: música chiptune.
- `musica.rc`: definición del recurso de música.
- `musica.res`: recurso compilado de música.

## Créditos y apoyo

Desarrollado por **Víctor Eduardo Carreño Cáceres (@testingvito)**.

Si este proyecto le resulta útil, puede apoyar su desarrollo con una contribución voluntaria:

https://www.paypal.com/paypalme/vcarreno1983
