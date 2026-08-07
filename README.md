# Icesi Beats — práctica de navegación e input

Práctica de laboratorio (2 horas) para el curso de desarrollo móvil con Flutter.

- **Enunciado:** [`ENUNCIADO.md`](ENUNCIADO.md)
- **Diseños:** [`mockups/`](mockups/)
- **Proyecto Flutter:** [`app/`](app/)

## Ramas

| Rama | Qué contiene |
|---|---|
| `main` | Lo que reciben los estudiantes: componentes y pantallas de ejemplo hechos, el resto con `TODO`. |
| `solution` | La solución completa. **No compartir con los estudiantes antes de la sesión.** |

```bash
git checkout main      # versión del estudiante
git checkout solution  # solución del profesor
```

## Correr

```bash
cd app
flutter pub get
flutter run           # o: flutter run -d macos
```

Plataformas habilitadas: Android, iOS, macOS y web.

En `macos/Runner/*.entitlements` viene activado `com.apple.security.network.client`.
Las apps de macOS arrancan sin permiso de red saliente, y sin esa entitlement el
`Image.network` de `PlaylistCover` no puede descargar la portada del Paso 3.

## Nota para el profesor — el bug plantado

En la rama `main`, `lib/components/labeled_text_field.dart` es un `StatelessWidget` que crea su
`TextEditingController` **dentro de `build()`**. Es intencional.

En el Login y en el Paso 1 nadie llama `setState`, así que nada se reconstruye y el
campo se comporta bien. El síntoma aparece en el **Paso 2**, cuando el estudiante
agrega los botones de mood: seleccionar uno dispara `setState`, se reconstruye el
árbol, el controller se crea de nuevo y **se borra el texto que había escrito**.
Vuelve a aparecer en el Paso 3 con "Previsualizar".

El arreglo es uno solo y repara las cinco pantallas a la vez: convertir `LabeledTextField`
en `StatefulWidget`, mover el controller a un campo del `State` y agregar `dispose()`.
Es la Parte 8 del enunciado, y de ahí sale la reflexión.

El enunciado avisa del síntoma en la Parte 2 para que nadie se atore, y les pide
anotarlo en vez de arreglarlo.
