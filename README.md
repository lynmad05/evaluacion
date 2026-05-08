# Ocean Calendar

Actividad Sección A — Calendario semanal  
**Ailyn Medina** · Desarrollo de Aplicaciones Móviles

---

## Descripción

Interfaz de calendario mensual desarrollada en Flutter. Permite navegar entre meses, visualizar días con eventos y registrar nuevas entradas desde un modal. El proyecto es de diseño estático, sin backend ni persistencia de datos.

---

## Tecnologías

- Flutter 3.x / Dart
- Material 3
- `showModalBottomSheet` para el flujo de nuevo evento

---

## Estructura

```
lib/
├── main.dart
├── theme/
│   └── app_colors.dart
├── screens/
│   └── calendar_screen.dart
└── widgets/
    ├── calendar_grid.dart
    ├── day_cell.dart
    └── add_event_sheet.dart
```

---

## Paleta de colores

| Rol | Hex |
|---|---|
| Background | `#011C40` |
| Surface | `#023859` |
| Accent principal | `#54ACBF` |
| Accent secundario | `#26658C` |
| Texto secundario | `#A7EBF2` |

---

## Funcionalidades de diseño

- Grilla mensual con offset por día de semana
- Día seleccionado resaltado en color accent
- Punto indicador en días con eventos
- Navegación entre meses
- Badge con día seleccionado y conteo de eventos
- Cards de eventos con barra lateral de color y etiqueta de categoría
- Modal con campos de título, hora, color y nota

---

## Repositorio

[github.com/ailyn-medina/ocean-calendar](https://github.com/ailyn-medina/ocean-calendar)