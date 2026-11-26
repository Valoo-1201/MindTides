<div align="center">

**Español** | [English](README.en.md)

<img src="MindTidesPlayground.swiftpm/Assets.xcassets/AppIcon.appiconset/MindTides.png" width="120" alt="Ícono de MindTides" />

# MindTides

**Gestión del tiempo y la energía para estudiantes universitarios con TDAH**

Proyecto para el Apple Swift Student Challenge

![Swift](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-blue?logo=swift&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-17%2B-000000?logo=apple&logoColor=white)
![Swift Playgrounds](https://img.shields.io/badge/Swift%20Playgrounds-.swiftpm-orange)

</div>

---

## Descripción

MindTides es una aplicación para iOS que ayuda a estudiantes universitarios, en particular a quienes tienen TDAH, a organizar sus actividades sin saturarse. Parte de una metáfora oceánica: la energía y la concentración suben y bajan como las mareas, y la aplicación ayuda a aprovechar los momentos de mayor energía y a respetar los periodos de descanso.

Las tareas extensas se dividen en pasos cortos, el temporizador muestra el avance como una ola que se llena, y el diario registra el estado de ánimo y el nivel de energía para generar recomendaciones personalizadas.

## Capturas de pantalla

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/home.png" width="200" alt="Pantalla de inicio" /><br /><b>Inicio</b></td>
    <td align="center"><img src="docs/screenshots/tasks.png" width="200" alt="Lista de tareas" /><br /><b>Tareas</b></td>
    <td align="center"><img src="docs/screenshots/timer-focus.png" width="200" alt="Temporizador en modo de enfoque" /><br /><b>Temporizador: enfoque</b></td>
    <td align="center"><img src="docs/screenshots/timer-break.png" width="200" alt="Temporizador en modo de descanso" /><br /><b>Temporizador: descanso</b></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/journal.png" width="200" alt="Reflexión diaria" /><br /><b>Reflexión diaria</b></td>
    <td align="center"><img src="docs/screenshots/journal-history.png" width="200" alt="Historial del diario" /><br /><b>Historial del diario</b></td>
    <td align="center"><img src="docs/screenshots/progress.png" width="200" alt="Progreso" /><br /><b>Progreso</b></td>
    <td></td>
  </tr>
</table>

> La interfaz de la aplicación está en inglés.

## Funcionalidades

### Inicio
- Saludo personalizado y hoja de perfil del usuario.
- Ventana óptima (*Optimal Window*): sugiere el mejor horario para trabajar con base en los registros con nivel de energía alto.
- Indicador de progreso semanal representado por un océano cuyo nivel sube conforme se completan tareas.
- Recomendación personalizada según el registro más reciente; por ejemplo, ante un nivel de energía bajo sugiere una tarea de cinco minutos.
- Accesos directos a las demás secciones.

### Tareas
- Barra de avance de tareas completadas.
- Prioridad alta o baja, diferenciada por color.
- División automática en pasos cortos según el tipo de tarea. Para lectura o estudio: revisar encabezados, lectura profunda de la primera sección y resumen. Para problemas de matemáticas o física: identificar variables, aplicar la fórmula y verificar unidades.

### Temporizador
- Modos de enfoque y descanso, con duraciones de 15, 20, 25 o 30 minutos.
- Indicador circular animado en forma de ola: morado durante el enfoque y verde durante el descanso.
- Mensajes según el momento del día (mañana, tarde o noche).
- Guía de respiración 4-7-8 durante los descansos y contador de sesiones completadas.

### Reflexión diaria
- Registro del estado de ánimo (feliz, neutral o bajo) y del nivel de energía (alto, medio o bajo).
- Preguntas guiadas: qué funcionó bien y qué generó distracción.
- Historial de entradas con etiquetas de color.

### Progreso
- Mejor horario del usuario y porcentaje de tareas completadas en la semana.
- Gráfica de rendimiento por hora (enfoque y energía) construida con Swift Charts.
- Registro rápido de fatiga y concentración, que se guarda automáticamente en el diario.
- Recomendaciones personalizadas a partir de los registros.

### Introducción
Tres pantallas de bienvenida presentan los conceptos principales de la aplicación. En el primer inicio se cargan datos de ejemplo para que la aplicación pueda explorarse de inmediato.

## Tecnologías

| Tecnología | Uso |
|---|---|
| SwiftUI | Interfaz y animaciones |
| SwiftData | Persistencia local de tareas, entradas del diario y perfil |
| Swift Charts | Gráfica de rendimiento por hora |
| Swift Playgrounds (.swiftpm) | Formato del proyecto para el Swift Student Challenge |

## Estructura del proyecto

```
MindTidesPlayground.swiftpm/
├── MyApp.swift                 Punto de entrada y contenedor de SwiftData
├── Package.swift
├── Start/                      Pantallas de introducción
├── Content & Home/             Navegación, inicio, indicador de progreso, perfil y datos de ejemplo
├── Tasks/                      Modelo de tareas, tarjetas, registro y división en pasos
├── Timer/                      Temporizador, animación de ola y mensajes según la hora
├── Journal/                    Reflexión diaria e historial
├── Progress/                   Mejor horario, gráfica y recomendaciones
└── Assets.xcassets/            Ícono de la aplicación
```

## Instalación y ejecución

**Requisitos**

- iPad o Mac con Swift Playgrounds 4.4 o posterior, o Mac con Xcode 15 o posterior.
- iOS o iPadOS 17 o posterior (requerido por SwiftData).

**Pasos**

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/Valoo-1201/MindTides.git
   ```
2. Abrir `MindTidesPlayground.swiftpm` en Swift Playgrounds o en Xcode. También puede descomprimirse `MindTidesPlayground.swiftpm.zip`.
3. Seleccionar un simulador o dispositivo con iOS 17 o posterior y ejecutar la aplicación.

## Autora

Desarrollado por [Valoo-1201](https://github.com/Valoo-1201) para el Apple Swift Student Challenge.
