# Laboratorio: inventario SQLite

Aplicacion movil desarrollada con Flutter y SQLite para administrar productos
localmente mediante operaciones CRUD.

> **Antes de entregar:** completa el nombre del estudiante y la fecha en la
> [matriz de pruebas](docs/matriz_pruebas.md), y ejecuta los casos que siguen
> pendientes.

## Requisitos

- Flutter stable y Dart compatibles con las versiones declaradas en
  `pubspec.yaml`.
- Android Studio o VS Code, con Android SDK o un dispositivo Android/iOS
  configurado.
- Git.

La aplicacion usa `sqflite`; ejecutala en Android o iOS. Windows y Web no estan
configurados para esta base de datos.

## Instalacion y ejecucion

Desde la raiz del proyecto:

```bash
flutter pub get
flutter devices
flutter run
```

Para verificar el proyecto:

```bash
flutter analyze
flutter test
```

## Funcionalidades

- Alta de productos con nombre, descripcion, precio y cantidad.
- Consulta ordenada alfabeticamente y estado visible cuando la lista esta vacia.
- Edicion y eliminacion con confirmacion.
- Validacion de nombre obligatorio, precio numerico no negativo y cantidad
  entera no negativa.
- Persistencia local en `inventario.db`; la base y la tabla `productos` se
  crean automaticamente al iniciar el acceso a datos.

## Estructura

```text
lib/
  main.dart
  database/database_helper.dart
  models/producto.dart
  screens/
    formulario_producto_screen.dart
    lista_productos_screen.dart
  widgets/producto_card.dart
docs/
  matriz_pruebas.md
  evidencias/
test/
```

La interfaz delega las operaciones de datos a `DatabaseHelper`; las consultas
de actualizacion y eliminacion seleccionan por ID.

## Pruebas y evidencias

La [matriz de pruebas](docs/matriz_pruebas.md) documenta los 16 casos y su
estado de ejecucion. Las capturas fueron obtenidas de la aplicacion en un
emulador Android el 30 de noviembre de 2026:

| Evidencia | Descripcion |
|---|---|
| [E1: lista vacia](docs/evidencias/E1_lista_vacia.png) | Inicio y estado sin productos |
| [E2: formulario](docs/evidencias/E2_formulario.png) | Formulario de registro |
| [E3: producto registrado](docs/evidencias/E3_producto_registrado.png) | Producto visible en la lista |
| [E4: edicion](docs/evidencias/E4_edicion.png) | Producto actualizado |
| [E5: confirmacion](docs/evidencias/E5_confirmar_eliminacion.png) | Dialogo de confirmacion |
| [E6: validaciones](docs/evidencias/E6_validaciones.png) | Errores al guardar campos obligatorios vacios |
| [E7: persistencia](docs/evidencias/E7_persistencia.png) | Productos conservados tras cerrar y abrir |
| [E8: lista vacia tras reinicio](docs/evidencias/E8_lista_vacia_tras_reinicio.png) | Estado vacio conservado tras eliminar y reiniciar |

## Estado de verificacion

- `flutter analyze`: sin problemas.
- `flutter test`: todos los tests existentes pasaron.
- Ejecucion Android: la aplicacion inicio correctamente en el emulador.
- La matriz indica por separado los casos manuales aprobados y los pendientes;
  no se consideran aprobados casos que no se ejecutaron.
