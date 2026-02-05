# Posts App

Una aplicación Flutter que demuestra una arquitectura limpia y escalable para consumir APIs REST, con integración de notificaciones nativas mediante Pigeon.

## Descripción General

Posts App es una aplicación multiplataforma (Android, iOS
) que permite ver un listado de posts y comentarios desde [JSONPlaceholder](https://jsonplaceholder.typicode.com/). La aplicación incluye funcionalidades avanzadas como:

- ✅ Consumo de APIs REST
- ✅ Notificaciones nativas mediante Pigeon (iOS/Android)
- ✅ Like/Unlike de posts con notificaciones
- ✅ Enrutamiento tipado con Go Router
- ✅ Gestión de estado reativa con Riverpod
- ✅ Serialización JSON con Freezed y json_serializable

---

## 🎥 Demo en video

Puedes ver una demostración completa de la aplicación haciendo clic en el siguiente enlace:

👉 [Ver demo de Posts App](https://drive.google.com/file/d/1OXGvQNt1rHZsMCn6RZxjM04gI8Hos58a/view?usp=drive_link)

## Arquitectura

La aplicación sigue **Clean Architecture** para una separación clara de responsabilidades:

### Estructura de Capas

```
lib/
├── main.dart                 # Punto de entrada
├── core/                     # Capa compartida (utilidades, servicios)
│   ├── config/              # Configuración de API
│   ├── data/                # Adaptadores de datos
│   ├── di/                  # Inyección de dependencias (Riverpod)
│   ├── exceptions/          # Excepciones personalizadas
│   ├── router/              # Rutas de aplicación (Go Router)
│   ├── services/            # Servicios compartidos (notificaciones)
│   └── theme/               # Temas y estilos
│
└── features/
    └── posts/               # Módulo de features (posts)
        ├── core/            # DI específico del feature
        ├── data/            # Capa de datos
        │   ├── adapters/    # Adaptadores (Entity ↔ Model)
        │   ├── datasources/ # Fuentes de datos (API)
        │   ├── models/      # Modelos de datos serializables
        │   └── repositories/# Implementación de repositorios
        ├── domain/          # Capa de negocio
        │   ├── entities/    # Entidades de dominio
        │   ├── repositories/# Contratos de repositorios
        │   └── usecases/    # Casos de uso
        └── presentation/    # Capa de presentación
            ├── pages/       # Pantallas
            ├── widgets/     # Componentes reutilizables
            └── providers/   # Providers de estado (Riverpod)
```

### Capas Explicadas

1. **Presentation (Presentación)**
   - Widgets y páginas Flutter
   - Manejo de UI y UX
   - Providers de Riverpod para estado reactivo
   - No contiene lógica de negocio

2. **Domain (Dominio)**
   - Entidades puras (sin dependencias externas)
   - Contratos de repositorios (interfaces)
   - Casos de uso (business logic)
   - Completamente independiente de frameworks

3. **Data (Datos)**
   - Implementación de repositorios
   - Data sources (API, caché, etc.)
   - Modelos serializables
   - Adaptadores para convertir entre capas

4. **Core (Núcleo)**
   - Servicios compartidos entre features
   - Configuración global
   - Excepciones personalizadas
   - Inyección de dependencias

---

## Setup General

### Requisitos

- Flutter SDK: `^3.10.7`
- Dart SDK: `^3.10.7`

### Clonación e Instalación

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/frguerrerogo/posts_app
   cd posts_app
   ```

2. Obtener todas las dependencias:
   ```bash
   flutter pub get
   ```

3. Generar archivos necesarios (freezed, json_serializable, go_router, pigeon):
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

### Ejecutar la Aplicación

```bash
# En el emulador/dispositivo Android
flutter run

# En un dispositivo iOS
flutter run -d iphone
```

---

## Configuración de Pigeon

Pigeon permite la comunicación entre Dart y código nativo (Kotlin, Swift). La configuración se define en `pigeon/messages.dart` y genera automáticamente los archivos de interoperabilidad. Para regenerar los archivos después de cambios, ejecuta `dart run pigeon --input pigeon/messages.dart`.

---

## Soporte con IA

Durante el desarrollo se utilizaron asistentes de IA (ChatGPT, Claude) como herramientas de soporte para:
- Consultas sobre patrones de arquitectura
- Sugerencias de code snippets y mejoras
- Resolución de dudas técnicas

La arquitectura, decisiones de diseño y lógica de negocio fueron determinadas y revisadas manualmente.

---

## Scripts Útiles

```bash
# Limpiar y regenerar todo
flutter clean && flutter pub get && flutter pub run build_runner build --delete-conflicting-outputs
```

---

## Dependencias Principales

| Dependencia | Uso |
|------------|-----|
| `flutter_riverpod` | Gestión de estado reactiva e inyección de dependencias |
| `dio` | Cliente HTTP con interceptores |
| `go_router` | Enrutamiento tipado |
| `pigeon` | Interoperabilidad nativa |
| `freezed` | Generación de value objects |
| `json_serializable` | Serialización JSON |
| `flutter_lints` | Análisis de código |

---

## Recursos

- [JSONPlaceholder API](https://jsonplaceholder.typicode.com/)
- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Guide](https://riverpod.dev/)
- [Pigeon Documentation](https://pub.dev/packages/pigeon)
- [Go Router Guide](https://pub.dev/packages/go_router)


---
## 👤 Autor y Contacto

**Desarrollador**: Fabian Guerrero

Para preguntas o soporte, puedes contactarme en:

- **Email**: [frguerrerogo@gmail.com](frguerrerogo@gmail.com)
- **LinkedIn**: [frguerrerogo](https://www.linkedin.com/in/frguerrerogo/)

**Última actualización:** Febrero 2026
