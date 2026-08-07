# Práctica — Onboarding de Icesi Beats

**Duración:** 2 horas
**Temas:** navegación con rutas nombradas, paso de argumentos entre pantallas,
retorno de datos, `BottomNavigationBar` e input de usuario.

---

## 1. Qué vas a construir

Una app de música estilo Spotify. El usuario entra, la app le hace tres preguntas
para conocerlo, le muestra un resumen y lo deja en la pantalla principal.

```
Login ──pushNamed('/onboarding', arguments: correo)──►  un String simple
  │
  ├─ OnboardingScreen   (una sola Screen, cuatro Pages)
  │     Step1Page ──onContinue(profile.copyWith(...))──► Step2Page
  │     Step2Page ──onContinue(profile.copyWith(...))──► Step3Page
  │     Step3Page ──onContinue(profile.copyWith(...))──► SummaryPage
  │     SummaryPage ──pushNamedAndRemoveUntil('/main', (r) => false)──►
  │
  └─ MainScreen         (una sola Screen, tres Pages)
        BottomNavigationBar: Inicio · Playlist · Perfil
        ProfilePage ──await pushNamed('/edit-profile')──►  pop(context, perfilNuevo)
```

Los diseños están en `mockups/`.

**Lo importante:** el `MusicProfile` es un solo objeto que se va llenando. Cada paso
lo recibe, le agrega lo suyo con `copyWith` y lo reporta hacia arriba. Cuando llega a
`MainScreen`, ya trae todo lo que el usuario respondió.

Fíjate en que el proyecto usa la convención Screen/Page **dos veces**: la
`OnboardingScreen` hostea los tres pasos y el resumen, y la `MainScreen` hostea los
tres tabs. En los dos casos el estado vive en la Screen y las Pages solo reportan
hacia arriba con un callback. Moverse entre pasos NO es navegar: no hay `Navigator`
de por medio, solo un índice que cambia con `setState`.

## 2. Lo que ya te damos

El repositorio trae **todos los componentes hechos**. No tienes que maquetar ni pelear
con colores: tu trabajo es **ensamblarlos** en pantallas y cablear la navegación.

### Componentes (`lib/components/`) — todos listos

| Componente | Para qué sirve |
|---|---|
| `AppTopBar` | Barra superior de `MainScreen` (marca + título del tab) |
| `LabeledTextField` | Campo de texto con su etiqueta encima |
| `PrimaryButton` | Botón verde de ancho completo |
| `SecondaryButton` | Botón con borde, fondo transparente |
| `MoodButton` | Botón de mood, cambia de color según `seleccionado` |
| `StepHeader` | El chip "PASO X DE 3" + título + subtítulo |
| `HighlightCard` | Tarjeta de ancho completo con título y subtítulo |
| `InfoRow` | Una línea "etiqueta ─── valor" con separador |
| `PlaylistCover` | Cuadrado con la portada (aguanta URLs inválidas) |
| `PlaylistHero` | Portada grande centrada + nombre + mood |
| `PlaylistCard` | Portada + nombre + mood en horizontal |
| `ProfileHeader` | Avatar con la inicial + nombre + @username |
| `SectionTitle` | Título de sección |

### Pantallas de ejemplo, ya resueltas

- **`lib/screens/login_screen.dart`** — cómo una Screen guarda lo que escribe el
  usuario y manda un dato a la siguiente pantalla.
- **`lib/screens/onboarding_screen.dart`** — **el molde de Screen anfitriona**. Hostea
  cuatro Pages, guarda el índice y el perfil, y las Pages le reportan con un callback.
  Es exactamente lo que vas a replicar en `MainScreen`.
- **`lib/pages/step1_page.dart`** — **el molde de paso**. El patrón que vas a repetir
  en los pasos 2 y 3: RECIBIR → COMPLETAR → REPORTAR.
- **`lib/pages/home_page.dart`** — el molde de una Page de contenido.

### Modelo

`lib/models/music_profile.dart` ya trae el método `copyWith`, que es el que te
permite agregarle datos al perfil sin volver a escribirlos todos:

```dart
final updated = profile.copyWith(favoriteArtist: 'Bad Bunny', mood: 'Chill');
```

## 3. Screen vs Page

Esta distinción es obligatoria en la práctica.

| | **Screen** | **Page** |
|---|---|---|
| ¿Qué es? | Una pantalla completa a la que se **navega** | Un pedazo de UI **hosteado** por una Screen |
| Widget raíz | **`Scaffold`** | `Column` o `SingleChildScrollView` — **nunca `Scaffold`** |
| ¿Cómo aparece? | `Navigator.pushNamed(...)` | Cambiando el índice del `BottomNavigationBar` |
| Carpeta | `lib/screens/` | `lib/pages/` |

Analogía Android: **Screen ≈ Activity**, **Page ≈ Fragment**.

Al terminar, el proyecto debe tener **exactamente 4 `Scaffold`**: `LoginScreen`,
`OnboardingScreen`, `MainScreen` y `EditProfileScreen`. **Ninguno** en `lib/pages/`,
donde viven las 7 Pages.

Si le pones `Scaffold` a una Page vas a terminar con dos `BottomNavigationBar`
encimados, o con un fondo que tapa al de la Screen que la hostea.

## 4. Las 8 partes

Cada archivo que te toca tiene, arriba, un comentario con el detalle de lo que debe
hacer. Los tiempos son una guía para que sepas si vas bien.

| Parte | Tiempo | Archivo | Qué haces |
|---|---|---|---|
| 0 | 0:00–0:10 | — | Corre la app. Recorre `lib/components/`. Lee `onboarding_screen.dart` y `step1_page.dart`. |
| 1 | 0:10–0:15 | `main.dart` | Registra las 4 rutas |
| 2 | 0:15–0:35 | `pages/step2_page.dart` | Artista favorito + los 3 botones de mood |
| 3 | 0:35–0:50 | `pages/step3_page.dart` | Playlist + URL de portada + "Previsualizar" |
| 4 | 0:50–1:00 | `pages/summary_page.dart` | Las 6 filas + el botón final |
| 5 | 1:00–1:20 | `screens/main_screen.dart` | La `AppTopBar` + el `BottomNavigationBar` de 3 tabs |
| 6 | 1:20–1:35 | `pages/playlist_page.dart`, `pages/profile_page.dart` | Las otras dos Pages + "Cerrar sesión" |
| 7 | 1:35–1:50 | `screens/edit_profile_screen.dart` | Devolver un dato con `pop` |
| 8 | 1:50–2:00 | `components/labeled_text_field.dart` | **El arreglo** + la reflexión |

### ⚠️ Aviso sobre la Parte 2

Cuando toques un botón de mood vas a ver que **se borra el artista que acababas de
escribir**.

No es tu culpa y **no lo arregles todavía**. Anota en un papel:

- ¿En qué momento exacto se borra el texto?
- ¿Se borra también en el Login o en el Paso 1? ¿Por qué crees que sí o que no?

Lo resolvemos en la Parte 8. Mientras tanto, para probar los pasos 2 y 3, llena el
campo de texto **después** de elegir el mood.

### La Parte 8

En el Paso 3 el botón "Previsualizar" te va a mostrar el mismo problema.

Tu tarea es arreglar `lib/components/labeled_text_field.dart` de una sola vez, para todas las
pantallas que piden datos. Pista: mira dónde está creado el `TextEditingController` y qué tipo de
widget es `LabeledTextField` hoy.

Cuando lo arregles, agrega también el `dispose()` que libera el controller.

## 5. Reflexión (entrégala en el README)

Responde en máximo 10 líneas:

1. ¿Qué se ejecuta de nuevo cada vez que Flutter reconstruye un widget?
   ¿Dónde estaba creado el `TextEditingController` de `LabeledTextField`?
2. En el Login y en el Paso 1 el campo nunca se borraba. ¿Por qué sí se borraba
   en el Paso 2?
3. ¿Por qué un componente que maneja input **tiene que ser** un `StatefulWidget`?
   ¿Qué pasa si nunca llamas a `dispose()`?

## 6. Restricciones

- **Sin listas.** Nada de `ListView`, `.map()` ni `for` sobre colecciones. Todo lo que
  necesitas mostrar cabe en widgets escritos uno por uno.
- **Sin paquetes de gestión de estado** (`provider`, `riverpod`, `bloc`). Solo
  `setState`.
- **Sin `go_router`.** Rutas nombradas y `Navigator`, a propósito, para que se vea
  la pila de navegación.
- Los datos viven en memoria. No hay backend ni persistencia.

## 7. Entregables

1. El repositorio con tu solución.
2. Un `README.md` con una captura de cada pantalla.
3. La reflexión de la sección 5 dentro de ese `README.md`.

## 8. Rúbrica (100 pts)

| Criterio | Pts |
|---|---|
| Las 4 rutas registradas, `initialRoute` correcto, sin `home:` | 10 |
| Los pasos 2 y 3 reciben el perfil, lo completan con `copyWith` y lo reportan con `onContinue` | 20 |
| "Previsualizar" funcionando con `setState` + `PlaylistCover` | 10 |
| `SummaryPage` sin `Scaffold`, y `pushNamedAndRemoveUntil` dejando `MainScreen` sin flecha de retroceso | 10 |
| `MainScreen` con `AppTopBar` y `BottomNavigationBar` de 3 items funcional | 15 |
| `PlaylistPage` y `ProfilePage` sin `Scaffold`, ensamblando los componentes dados | 10 |
| "Cerrar sesión" volviendo al login con `pushNamedAndRemoveUntil` | 5 |
| `EditProfileScreen` devolviendo el perfil con `pop`, y `MainScreen` reflejando el cambio | 10 |
| `LabeledTextField` convertido a `StatefulWidget` con `dispose()` | 5 |
| Reflexión escrita | 5 |

## 9. Cómo correr el proyecto

```bash
cd app
flutter pub get
flutter run
```

El proyecto corre en Android, iOS, macOS y web. Para escritorio:

```bash
flutter run -d macos
```

### Autoevaluación

El proyecto trae un test que recorre el flujo completo:

```bash
flutter test
```

Al empezar **falla**, y eso está bien: va fallando cada vez más adelante a medida que
avanzas. Úsalo como semáforo. Cuando pase, terminaste la práctica.

Fíjate en particular en esta línea del test:

```dart
await tester.tap(find.text('Chill'));
expect(find.text('Karol G'), findsOneWidget,
    reason: 'picking a mood must not clear the text field');
```

Ese `expect` es exactamente el bug de la Parte 8. No va a pasar hasta que arregles
`LabeledTextField`.

Para probar la portada del Paso 3, cualquiera de estas URLs sirve:

```
https://picsum.photos/300
https://picsum.photos/id/1082/300
```
