# Inventario — rama `main` (versión del estudiante)

Lo que hay en el proyecto de partida y lo que vas a necesitar para completarlo.

---

## 1. Componentes propios (`lib/widgets/`)

Los 13 vienen hechos. Tu trabajo es ensamblarlos.

| Componente | Para qué sirve |
|---|---|
| `AppTopBar` | Barra superior de `MainScreen` (marca + título del tab) |
| `HighlightCard` | Tarjeta de ancho completo con título y subtítulo |
| `InfoRow` | Una línea "etiqueta ─── valor" con separador |
| `LabeledTextField` | Campo de texto con su etiqueta encima |
| `MoodButton` | Botón de mood, cambia de color según `isSelected` |
| `PlaylistCard` | Portada pequeña + nombre + mood, en horizontal |
| `PlaylistCover` | Cuadrado con la portada (aguanta URLs inválidas) |
| `PlaylistHero` | Portada grande centrada + nombre + mood |
| `PrimaryButton` | Botón verde de ancho completo |
| `ProfileHeader` | Avatar con la inicial + nombre + @username |
| `SecondaryButton` | Botón con borde, fondo transparente |
| `SectionTitle` | Título de sección |
| `StepHeader` | Chip "PASO X DE 3" + título + subtítulo |

## 2. Screens (`lib/screens/`)

| Screen | Estado |
|---|---|
| `LoginScreen` | ✅ dada |
| `OnboardingScreen` | ✅ dada — molde de Screen anfitriona |
| `MainScreen` | ⬜ la haces tú |
| `EditProfileScreen` | ⬜ la haces tú |

## 3. Pages (`lib/pages/`)

| Page | Hosteada por | Estado |
|---|---|---|
| `Step1Page` | `OnboardingScreen` | ✅ dada — molde de paso |
| `Step2Page` | `OnboardingScreen` | ⬜ la haces tú |
| `Step3Page` | `OnboardingScreen` | ⬜ la haces tú |
| `SummaryPage` | `OnboardingScreen` | ⬜ la haces tú |
| `HomePage` | `MainScreen` | ✅ dada — molde de Page |
| `PlaylistPage` | `MainScreen` | ⬜ la haces tú |
| `ProfilePage` | `MainScreen` | ⬜ la haces tú |

## 4. Widgets de Flutter que ya aparecen en el código dado

**Estructura de pantalla:** `MaterialApp`, `Scaffold`, `AppBar`, `SafeArea`, `SnackBar`

**Layout:** `Column`, `Row`, `Center`, `Align`, `Padding`, `SizedBox`, `Spacer`,
`Expanded`, `Container`, `SingleChildScrollView`

**Contenido:** `Text`, `Icon`, `Image` (`Image.network`)

**Entrada del usuario:** `TextField`, `ElevatedButton`, `OutlinedButton`,
`TextButton`, `IconButton`

## 5. Widgets de Flutter que vas a necesitar tú

| Widget | Dónde |
|---|---|
| `BottomNavigationBar` | `MainScreen` |
| `BottomNavigationBarItem` | `MainScreen`, tres de estos |
| `Wrap` | `Step2Page`, para los tres botones de mood |

## 6. Tipos de datos

### Básicos de Dart

| Tipo | Dónde aparece |
|---|---|
| `String` | casi todos los campos del perfil y de los componentes |
| `int` | `step` de `StepHeader`, `_currentIndex` de `MainScreen` |
| `double` | `size` de `PlaylistCover` y `PlaylistHero` |
| `bool` | `isPassword` de `LabeledTextField`, `isSelected` de `MoodButton`, `fullWidth` de `SecondaryButton` |
| `void` | retorno de los métodos que no devuelven nada |

### Tipos función

Un callback no es más que **una función guardada en un campo**, que el widget
llama cuando pasa algo. Se declara con la sintaxis de tipo función:

| Tipo | Significado | Dónde |
|---|---|---|
| `Function()` | función sin parámetros | `onPressed`, `onEdit`, `onSignOut`, `onStart` |
| `Function(String)` | recibe un `String` | `onChanged` de `LabeledTextField` |
| `Function(MusicProfile)` | recibe un `MusicProfile` | `onContinue` de los pasos |

```dart
// Se declara como un campo más:
final Function(MusicProfile) onContinue;

// Y se llama como cualquier función:
widget.onContinue(updated);
```

Ojo: los widgets de Flutter piden su propio tipo (`VoidCallback`), así que
nuestros componentes envuelven la llamada:

```dart
ElevatedButton(onPressed: () => onPressed(), ...)
```

### Tipos anulables

El `?` significa "puede venir sin valor".

| Tipo | Dónde |
|---|---|
| `String?` | `url` de `PlaylistCover`, `coverUrl` de `PlaylistCard` y `PlaylistHero` |
| `IconData?` | `icon` de `LabeledTextField`, `icon` de `PrimaryButton` |
| `MusicProfile?` | `_editedProfile` de `MainScreen` — empieza en `null` |

### Del proyecto

| Tipo | Qué es |
|---|---|
| `MusicProfile` | el modelo que se va llenando durante el onboarding, con `copyWith` |

### De Flutter

| Tipo | Para qué |
|---|---|
| `Widget` | lo que devuelve todo `build` |
| `BuildContext` | el parámetro de `build`; es lo que permite `Navigator.of`, `ModalRoute.of`… |
| `State<T>` | el estado de un `StatefulWidget` |
| `TextEditingController` | controla el texto de un `TextField` (dentro de `LabeledTextField`) |
| `Color` / `IconData` | colores de `AppColors` e iconos de `Icons` |
| `Size` | lo devuelve `preferredSize` de `AppTopBar` |
| `PreferredSizeWidget` | lo implementa `AppTopBar` para poder ir en el `appBar` del `Scaffold` |
| `Route<dynamic>` | el parámetro del predicado de `pushNamedAndRemoveUntil` |
| `Future<void>` | lo devuelve el método `async` que espera el resultado del editor |
