# Laboratorio Inventario SQLite

## Estudiante

Nombre completo: **Completar antes de entregar**

**Asignatura:** Tecnicas de Calidad de Software

## Objetivo

Desarrollar una aplicacion movil con Flutter y SQLite para administrar productos mediante operaciones CRUD con persistencia local.

## Tecnologias

- Flutter 3.44.8
- Dart 3.12.2
- sqflite 2.4.6
- path 1.9.1
- SQLite
- Android o iOS

## Requisitos

- Flutter stable
- Android Studio o VS Code
- Android SDK o un dispositivo/iOS configurado
- Git y GitHub

## Instalacion

```bash
flutter pub get
```

## Ejecucion

```bash
flutter devices
flutter run
```

Ejecutar la aplicacion solamente en Android o iOS. No se admite Windows o Web con sqflite sin configuracion adicional.

## Funcionalidades CRUD

- **Create:** registrar nombre, descripcion, precio y cantidad.
- **Read:** listar productos ordenados alfabeticamente y mostrar el estado vacio.
- **Update:** editar un producto existente.
- **Delete:** confirmar la eliminacion mediante dialogo.
- La base de datos local persiste al cerrar y volver a abrir la aplicacion.

## Analisis

```bash
flutter analyze
flutter test
```

## Estructura

```text
lib/
  main.dart
  models/producto.dart
  database/database_helper.dart
  screens/lista_productos_screen.dart
  screens/formulario_producto_screen.dart
  widgets/producto_card.dart
docs/
  matriz_pruebas.md
  evidencias/
test/
```

## Documentacion y evidencias

- [Matriz de pruebas](docs/matriz_pruebas.md)
- [Evidencias](docs/evidencias/)

## Conclusiones

Completar al finalizar el laboratorio con un resumen de los resultados obtenidos y las dificultades resueltas.
