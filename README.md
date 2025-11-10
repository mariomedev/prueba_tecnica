# Prueba técnica - App de usuarios (Flutter)

Este repositorio contiene una prueba técnica en Flutter que implementa una pequeña aplicación CRUD de usuarios siguiendo una arquitectura limpia (Clean Architecture) con capas: domain, infrastructure y presentation.

## Estructura principal

- `lib/`
  - `core/` - utilidades y definiciones comunes (failures, etc.).
  - `domain/` - entidades, repositorios y casos de uso (usecases).
  - `infrastructure/` - datasource SQLite, mappers y repositorios concretos.
  - `presentation/` - pantallas, providers (Riverpod) y widgets.

Ejemplo de carpetas relevantes:

- `lib/domain/usecases/users/` - casos de uso:
  - `get_all_users_usecase.dart`
  - `create_user_usecase.dart`
  - `update_user_usecase.dart`
  - `delete_user_usecase.dart`
  - `get_user_by_id_usecase.dart`

- `lib/infrastructure/` - implementación del datasource y repositorio (SQLite).

## Requisitos

- Flutter SDK (compatible con la versión que tengas instalada localmente). Asegúrate de tener `flutter` en tu PATH.

## Dependencias y dev-dependencias

Las dependencias del proyecto están en `pubspec.yaml`. Para instalarlas:

```bash
flutter pub get
```

## Cómo ejecutar la app

Para lanzar la app en un dispositivo o emulador:

```bash
flutter run
```

Para compilar una plataforma específica (ej. iOS/Android/web) usa los parámetros habituales de Flutter.

## Tests

He añadido tests unitarios para cada caso de uso (domain/usecases). Los tests están en:

- `test/domain/usecases/`
  - `get_all_users_usecase_test.dart`
  - `create_user_usecase_test.dart`
  - `update_user_usecase_test.dart`
  - `delete_user_usecase_test.dart`
  - `get_user_by_id_usecase_test.dart`

Estos tests usan una implementación de prueba (Fake) para el repositorio:

- `test/mocks/fake_user_repository.dart`

Por diseño usé un fake en lugar de mocks generados para evitar problemas habituales de Mockito con tipos genéricos (ej. `Either<Failure, void>`) y para que puedas ejecutar los tests sin ejecutar `build_runner`.

### Ejecutar sólo los tests de usecases

```bash
flutter test test/domain/usecases
```

### Ejecutar todos los tests

```bash
flutter test
```



## Cobertura de tests (opcional)

Puedes generar cobertura y un reporte HTML (en macOS):

```bash
flutter test --coverage
# instalar lcov si no está instalado (macOS Homebrew)
brew install lcov
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## Notas de diseño y decisiones

- Clean Architecture: la lógica de negocio está encapsulada en los usecases (`lib/domain/usecases`).
- `Either<Failure, T>` se usa para modelar resultados exitosos o fallos.
- Las pruebas de los casos de uso usan `FakeUserRepository` para ser independientes y fáciles de ejecutar.

## Siguientes pasos sugeridos

- Añadir tests para la capa de `infrastructure` (repositorio concretos) y `presentation` (providers/notifiers). Para esos tests puedes usar mocks generados o fakes.
- Añadir CI (GitHub Actions) que ejecute `flutter test --coverage` y publique los resultados.

Si quieres que adapte los tests para usar `mockito` generado en lugar de fakes, lo preparo y te indico los pasos para ejecutar `build_runner` localmente.

---
