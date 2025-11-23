# 🧘‍♀️ Meditaciones IA

<div align="center">

**Una aplicación iOS moderna de meditación impulsada por Apple Intelligence**

![iOS](https://img.shields.io/badge/iOS-18.0+-blue.svg)
![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg)
![Xcode](https://img.shields.io/badge/Xcode-16.0+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

[Características](#-características) • [Instalación](#-instalación) • [Uso](#-uso) • [Arquitectura](#-arquitectura) • [Localización](#-localización)

</div>

---

## 📱 Descripción

**Meditaciones IA** es una aplicación iOS de última generación que combina el diseño **Liquid Glass de iOS 26** con la potencia de **Apple Intelligence** para ofrecer una experiencia de meditación personalizada, colorida y pacífica.

### ✨ Características Principales

#### 🎨 Diseño Liquid Glass
- Efectos visuales de vidrio líquido con transparencias dinámicas
- Gradientes animados suaves y fluidos
- Partículas flotantes para un ambiente sereno
- Tarjetas con efectos de blur y brillo característicos de iOS 26
- Paleta de colores vibrante pero relajante (púrpura, cyan, rosa, verde)

#### 🧠 Apple Intelligence Integration
- Sugerencias personalizadas basadas en tu historial de meditación
- Consejos adaptativos según tu nivel de experiencia
- Mensajes motivacionales inteligentes
- Recomendaciones contextuales para cada tipo de meditación

#### 🎯 Tipos de Meditación
1. **Respiración** - Ejercicios de respiración consciente
2. **Atención Plena** - Mindfulness y presencia
3. **Escaneo Corporal** - Conexión mente-cuerpo
4. **Amor y Bondad** - Compasión y empatía
5. **Visualización** - Imaginería guiada
6. **Meditación Guiada** - Acompañamiento paso a paso

#### 📊 Seguimiento de Progreso
- Estadísticas detalladas de sesiones
- Sistema de rachas diarias
- Gráficos semanales de actividad
- Logros desbloqueables
- Historial completo de meditaciones

#### 🌍 Soporte Multiidioma
- 🇪🇸 **Español** (idioma principal)
- 🇺🇸 **English** (inglés)
- 🇫🇷 **Français** (francés)

#### ⏱️ Temporizador Flexible
- Sesiones de 3, 5, 10, 15, 20 o 30 minutos
- Interfaz de temporizador circular elegante
- Indicadores visuales de progreso
- Notificaciones de finalización

---

## 🚀 Instalación

### Requisitos Previos

- **macOS** Sonoma 14.0 o superior
- **Xcode** 16.0 o superior
- **iOS Deployment Target** 18.0 o superior
- Cuenta de desarrollador de Apple (para ejecutar en dispositivo físico)

### Pasos de Instalación

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/tu-usuario/meditaciones.git
   cd meditaciones
   ```

2. **Abrir el proyecto en Xcode**
   ```bash
   open MeditacionesIA.xcodeproj
   ```

3. **Configurar el equipo de desarrollo**
   - En Xcode, selecciona el proyecto `MeditacionesIA`
   - Ve a la pestaña **Signing & Capabilities**
   - Selecciona tu equipo de desarrollo en **Team**

4. **Configurar el icono de la app** (Opcional pero recomendado)
   - El proyecto está configurado para usar un icono
   - Añade una imagen PNG de 1024x1024 llamada `icon-1024.png` en:
     ```
     MeditacionesIA/Assets.xcassets/AppIcon.appiconset/
     ```
   - Puedes generar un icono usando herramientas como:
     - [App Icon Generator](https://appicon.co/)
     - Figma o Sketch con el símbolo de cerebro 🧠 y colores púrpura/cyan

5. **Compilar y ejecutar**
   - Selecciona un simulador de iPhone (iPhone 15 Pro recomendado)
   - Presiona `Cmd + R` o haz clic en el botón ▶️ Play
   - La app debería compilar y ejecutarse sin errores

---

## 💻 Uso

### Primera Ejecución

1. **Selección de Idioma**
   - Al abrir la app por primera vez, selecciona tu idioma preferido
   - Opciones: Español, English, Français

2. **Pantallas de Bienvenida**
   - Desliza para ver las características principales
   - Conoce cómo funciona Apple Intelligence
   - Presiona "Comenzar a Meditar" cuando estés listo

3. **Iniciar una Sesión**
   - Selecciona el tipo de meditación que prefieras
   - Elige la duración de la sesión
   - Toca "Generar Sugerencia" para obtener un consejo de IA
   - Presiona "Iniciar Sesión" para comenzar

4. **Seguimiento**
   - Ve a la pestaña **Progreso** para ver tus estadísticas
   - Consulta tus logros desbloqueados
   - Revisa tu historial de sesiones

### Navegación de la App

#### 🧘 Pestaña Meditar
- Temporizador circular principal
- Selector de tipo de meditación
- Tarjeta de sugerencias de IA
- Control de duración
- Indicador de racha actual

#### 📈 Pestaña Progreso
- Resumen de estadísticas (sesiones, minutos, racha)
- Gráfico de actividad semanal
- Galería de logros
- Historial de sesiones recientes

#### ⚙️ Pestaña Ajustes
- Cambiar idioma de la interfaz
- Activar/desactivar recordatorios
- Ver estadísticas totales
- Información sobre la app

---

## 🏗️ Arquitectura

### Tecnologías Utilizadas

- **SwiftUI** - Framework de UI declarativo
- **Swift 6.0** - Última versión del lenguaje
- **Combine** - Programación reactiva
- **Charts** - Gráficos nativos de iOS
- **UserDefaults** - Persistencia de datos
- **String Catalogs** - Sistema de localización moderno

### Estructura del Proyecto

```
MeditacionesIA/
├── MeditacionesIAApp.swift          # Punto de entrada de la app
├── ContentView.swift                 # Vista principal con TabView
├── Info.plist                        # Configuración de la app
│
├── Models/
│   └── MeditationSession.swift       # Modelos de datos (Sesión, Progreso, Logros)
│
├── Views/
│   ├── WelcomeView.swift             # Pantalla de bienvenida/onboarding
│   ├── MeditationView.swift          # Vista principal de meditación
│   ├── ProgressView.swift            # Vista de estadísticas y progreso
│   └── LiquidGlassCard.swift         # Componentes reutilizables de UI
│
├── Services/
│   ├── DataManager.swift             # Gestión de datos y persistencia
│   └── AIService.swift               # Servicio de Apple Intelligence
│
├── Localizations/
│   └── Localizable.xcstrings         # Traducciones (ES/EN/FR)
│
└── Assets.xcassets/
    ├── AppIcon.appiconset/           # Icono de la app
    ├── AccentColor.colorset/         # Color de acento
    └── Contents.json                 # Configuración de assets
```

### Patrones de Diseño

- **MVVM** - Separación de lógica de negocio y UI
- **ObservableObject** - Manejo de estado reactivo
- **@Published** - Propiedades observables
- **Environment Objects** - Inyección de dependencias
- **Codable** - Serialización de datos

---

## 🌍 Localización

La app soporta completamente 3 idiomas con más de 100 cadenas de texto traducidas:

### Idiomas Soportados

| Idioma | Código | Estado |
|--------|--------|--------|
| Español | `es` | ✅ Completo |
| English | `en` | ✅ Completo |
| Français | `fr` | ✅ Completo |

### Agregar Nuevos Idiomas

Para añadir un nuevo idioma:

1. Abre `Localizable.xcstrings` en Xcode
2. Haz clic en el botón `+` en el inspector de localización
3. Selecciona el idioma deseado
4. Traduce todas las cadenas de texto
5. Actualiza la lista en `Info.plist` → `knownRegions`

---

## 🎨 Diseño y UI/UX

### Efecto Liquid Glass

El diseño implementa el estilo **Liquid Glass** de iOS 26 con:

- **Glassmorphism**: Fondos translúcidos con blur
- **Gradientes Animados**: Transiciones suaves de color
- **Bordes Luminosos**: Contornos con degradados coloridos
- **Sombras Multicapa**: Profundidad y elevación
- **Partículas Flotantes**: Elementos dinámicos en el fondo

### Paleta de Colores

```swift
Púrpura:  #9966CC (Mindfulness, IA)
Cyan:     #00D9FF (Respiración, Temporizador)
Rosa:     #FF6B9D (Amor y Bondad)
Verde:    #00CC88 (Escaneo Corporal)
Azul:     #4D94FF (Visualización)
Naranja:  #FF8C42 (Meditación Guiada, Racha)
Amarillo: #FFD700 (Logros)
```

### Principios de UX

1. **Simplicidad** - Interfaz minimalista y sin distracciones
2. **Accesibilidad** - Tamaños de fuente adecuados, contraste suficiente
3. **Feedback Visual** - Animaciones fluidas y respuestas inmediatas
4. **Consistencia** - Patrones de diseño uniformes en toda la app
5. **Paz Visual** - Colores relajantes y transiciones suaves

---

## 🧪 Características Técnicas

### Persistencia de Datos

```swift
// Los datos se guardan automáticamente usando UserDefaults
// Estructura codificable para fácil serialización
struct UserProgress: Codable {
    var totalSessions: Int
    var totalMinutes: Double
    var currentStreak: Int
    var sessionHistory: [MeditationSession]
    var achievements: [Achievement]
}
```

### Sistema de Logros

La app incluye un sistema de logros desbloqueables:

- 🌟 **Primeros Pasos** - Primera sesión completada
- 🔥 **Guerrero de la Semana** - 7 días consecutivos
- 💎 **Practicante Dedicado** - 10 sesiones completadas
- ⏰ **Maestro de la Hora** - 60+ minutos totales

### Apple Intelligence

El servicio de IA proporciona:

- Sugerencias personalizadas según el tipo de meditación
- Consejos adaptativos para principiantes vs. avanzados
- Mensajes motivacionales basados en rachas
- Contexto histórico de sesiones

---

## 📝 Configuración de Xcode

### Build Settings Importantes

```
IPHONEOS_DEPLOYMENT_TARGET = 18.0
SWIFT_VERSION = 6.0
MARKETING_VERSION = 1.0
CURRENT_PROJECT_VERSION = 1
PRODUCT_BUNDLE_IDENTIFIER = com.iasi.meditacionesia
```

### Capabilities Requeridas

- ✅ SwiftUI Previews
- ✅ Dark Mode Support
- ⚠️ Apple Intelligence (requiere iOS 18.1+)

---

## 🐛 Solución de Problemas

### Error: "No such module 'Charts'"

**Solución**: El framework Charts está disponible desde iOS 16+. Asegúrate de que el deployment target sea iOS 18.0.

### La app no compila

1. Limpia el build: `Cmd + Shift + K`
2. Limpia la carpeta derivada: `Cmd + Shift + Option + K`
3. Reinicia Xcode

### Los colores se ven diferentes

El diseño está optimizado para **Dark Mode**. Asegúrate de que el simulador esté en modo oscuro.

### Las traducciones no aparecen

1. Verifica que el archivo `Localizable.xcstrings` esté incluido en el target
2. Limpia y recompila el proyecto
3. Verifica que estés usando `LocalizedStringKey` en las vistas

---

## 🚀 Próximas Características

- [ ] Sonidos ambientales y música de meditación
- [ ] Sincronización con iCloud
- [ ] Widget de iOS para seguimiento rápido
- [ ] Apple Watch companion app
- [ ] Meditaciones guiadas con audio
- [ ] Integración con HealthKit
- [ ] Modo sin conexión completo
- [ ] Temas personalizables
- [ ] Exportación de datos

---

## 📄 Licencia

Este proyecto está bajo la licencia MIT. Ver el archivo `LICENSE` para más detalles.

---

## 👨‍💻 Autor

Creado con ❤️ usando Claude Code y SwiftUI

---

## 🙏 Agradecimientos

- Apple por SwiftUI y el diseño de iOS 26
- La comunidad de meditación por la inspiración
- Los diseñadores de Glassmorphism por el estilo visual

---

<div align="center">

**¡Que tengas una práctica de meditación pacífica! 🧘‍♀️✨**

Si te gusta esta app, ¡dale una ⭐ en GitHub!

</div>
