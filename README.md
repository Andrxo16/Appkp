# Klasplus – iOS WebView App

Aplicación iOS que muestra el sitio web configurado directamente en pantalla completa.

---

## Estructura del proyecto

```
Klasplus/
├── Klasplus.xcodeproj/
│   └── project.pbxproj          ← Archivo de proyecto Xcode
└── Klasplus/
    ├── KlasplusApp.swift         ← Punto de entrada (@main)
    ├── SplashView.swift          ← Pantalla de inicio con logo y nombre
    ├── ContentView.swift         ← Vista principal con indicador de carga
    ├── WebView.swift             ← Wrapper de WKWebView
    ├── Config.swift              ← URL del sitio (cámbiala aquí)
    ├── Info.plist
    └── Assets.xcassets/
        ├── AppIcon.appiconset/   ← Icono de la app (1024×1024 px)
        ├── Logo.imageset/        ← Logo en la pantalla de inicio
        ├── BrandPrimary.colorset/
        └── BrandSecondary.colorset/
```

---

## Requisitos

- **Mac** con macOS 13 o superior
- **Xcode 15** o superior
- Cuenta de desarrollador Apple (gratis para probar en simulador)

---

## Cómo abrir y compilar

1. Copia la carpeta `Klasplus/` a tu Mac (AirDrop, USB, iCloud, etc.).
2. Abre `Klasplus.xcodeproj` con Xcode.
3. Selecciona un simulador iPhone o conecta un dispositivo real.
4. Presiona **▶ Run** (⌘R).

---

## Cambiar la URL

Abre `Klasplus/Config.swift` y edita la propiedad `siteURL`:

```swift
static let siteURL = URL(string: "https://tu-nuevo-sitio.com")!
```

---

## Agregar el logo

1. Crea una imagen PNG con fondo transparente.
2. Arrástrala a `Assets.xcassets → Logo.imageset` en Xcode.
3. Asigna la imagen a la escala `1x`, `2x` o `3x` según corresponda.

> Mientras no agregues una imagen, la pantalla de inicio mostrará un icono provisional.

## Agregar el ícono de app

1. Crea una imagen **1024 × 1024 px** (PNG, sin transparencia).
2. Arrástrala a `Assets.xcassets → AppIcon.appiconset` en Xcode.

---

## Colores de marca

Los colores de fondo del splash pueden ajustarse en:

- `Assets.xcassets/BrandPrimary.colorset/Contents.json`
- `Assets.xcassets/BrandSecondary.colorset/Contents.json`

Edita los valores `red`, `green`, `blue` (rango 0.0 – 1.0) para personalizar el gradiente.
