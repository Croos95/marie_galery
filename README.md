# marie_galery

Proyecto Flutter para una galería de arte digital.

## Tabla de Contenidos

- [Descripción](#descripción)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Configuración Inicial](#configuración-inicial)
- [Rutas y Endpoints](#rutas-y-endpoints)
- [Recursos Útiles](#recursos-útiles)

---

## Descripción

**marie_galery** es una aplicación Flutter diseñada para mostrar una galería de arte digital, con una arquitectura modular y escalable.

---

## Estructura del Proyecto

lib/
│
├── app/
├── core/
├── features/
├── config/
└── main.dart


- **main.dart**: Inicializa dependencias y ejecuta la app.
- **app/**: Configuración global (temas, rutas, providers).
- **core/**: Utilidades, servicios y componentes reutilizables.
- **features/**: Cada módulo funcional tiene su propia estructura.
- **config/**: Variables de entorno y configuraciones generales.

---

## Configuración Inicial

1. **Instalar dependencias:**
   ```sh
   flutter pub get

## Configuración Inicial

1. **Instalar dependencias:**
   ```sh
   flutter pub get
   ```

2. **Ejecutar aplicacion**
    ```sh
    flutter run
    ```

3. **Compilar para producción:**
    ```sh
    flutter build apk   # Android
    flutter build ios   # iOS
    flutter build macos # macOS
    flutter build linux # Linux
    flutter build web   # Web
    ```

## Rutas y Endpoints (Futuras)
La configuración de rutas y endpoints se encuentra en el directorio lib/config.