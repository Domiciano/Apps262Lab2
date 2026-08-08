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
  │     Step1Page ──► Step2Page ──► Step3Page ──► SummaryPage
  │       (los tres van llenando el mismo MusicProfile)
  │     SummaryPage ──pushNamedAndRemoveUntil('/main', (r) => false)──►
  │
  └─ MainScreen         (una sola Screen, tres Pages)
        BottomNavigationBar: Inicio · Playlist · Perfil
        ProfilePage ──await pushNamed('/edit-profile')──►  pop(context, perfilNuevo)
```

Los diseños están en `mockups/`.

**Lo importante:** el `MusicProfile` es un solo objeto que se va llenando. Cada paso
lo recibe, le agrega lo suyo y lo reporta hacia arriba. Cuando llega a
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

### Pantallas ya resueltas

- **`lib/screens/components_gallery_screen.dart`** — la pantalla que ves al correr el
  proyecto por primera vez. Muestra los 13 componentes funcionando, uno debajo del
  otro, para que sepas con qué cuentas. Deja de ser la pantalla inicial en cuanto
  registres las rutas.
- **`lib/screens/login_screen.dart`** — cómo una Screen guarda lo que escribe el
  usuario y manda un dato a la siguiente pantalla.

### Modelo

`lib/models/music_profile.dart` viene vacío: **el modelo lo diseñas tú**. Tiene que
guardar todo lo que el usuario llena en los tres pasos del onboarding, más el correo
que llega del login. Cómo lo modeles es decisión tuya.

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

El detalle de cada archivo está en la sección 5. Los tiempos son una guía para que
sepas si vas bien.

| Parte | Tiempo | Archivo | Qué haces |
|---|---|---|---|
| 0 | 0:00–0:10 | — | Corre la app: verás la galería de componentes. Léela y lee `login_screen.dart`. |
| 1 | 0:10–0:15 | `main.dart` | Registra las 4 rutas |
| 2 | 0:15–0:50 | `models/`, `screens/onboarding_screen.dart`, `pages/step1_page.dart`, `pages/step2_page.dart` | El modelo, la Screen anfitriona y los dos primeros pasos |
| 3 | 0:50–1:05 | `pages/step3_page.dart` | Playlist + URL de portada + "Previsualizar" |
| 4 | 1:05–1:15 | `pages/summary_page.dart` | Las 6 filas + el botón final |
| 5 | 1:15–1:35 | `screens/main_screen.dart` | La `AppTopBar` + el `BottomNavigationBar` de 3 tabs |
| 6 | 1:35–1:55 | `pages/home_page.dart`, `pages/playlist_page.dart`, `pages/profile_page.dart` | Las tres Pages de los tabs + "Cerrar sesión" |
| 7 | 1:55–2:10 | `screens/edit_profile_screen.dart` | Devolver un dato con `pop` |
| 8 | 2:10–2:20 | `components/labeled_text_field.dart` | **El arreglo** + la reflexión |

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

## 5. Detalle por archivo

El código viene sin comentarios de instrucciones. El detalle de cada archivo que te
toca está acá.

### Parte 1 — `lib/main.dart`

Reemplaza `home:` por `initialRoute:` y `routes:`. Cuando usas `routes` **no** se
declara `home`, y la ruta `'/'` es la pantalla inicial.

```
'/'             -> LoginScreen()
'/onboarding'   -> OnboardingScreen()
'/main'         -> MainScreen()
'/edit-profile' -> EditProfileScreen()
```

Son solo cuatro rutas porque los tres pasos y el resumen son Pages, no Screens.
Mientras no hagas esto, el botón "Entrar" del login falla: navega a una ruta que
todavía no existe.

### Parte 2 — el modelo, la `OnboardingScreen` y los dos primeros pasos

Archivos: `lib/models/music_profile.dart`, `lib/screens/onboarding_screen.dart`,
`lib/pages/step1_page.dart` y `lib/pages/step2_page.dart`.
Mockups: `mockups/02-paso1.png` y `mockups/03-paso2.png`.

**El modelo.** Construye una clase `MusicProfile` que modele todo lo que se llena en
los tres pasos del onboarding. El correo llega del login.

**La `OnboardingScreen`.** Es la Screen que hostea las cuatro Pages del onboarding.
Guarda en qué paso va y el perfil que se está llenando, muestra la Page que
corresponda y le pasa a cada una lo que necesita. Las Pages le reportan de vuelta lo
que el usuario escribió. Al terminar el resumen, entra a la app borrando el historial.

Las cuatro Pages son Pages: **sin `Scaffold` y sin AppBar** — esos son de la Screen.

**`Step1Page`** pide el nombre completo y el nombre de usuario, con dos
`LabeledTextField`, un `StepHeader` de paso 1 y un `PrimaryButton` "Continuar". Como el
correo llega del login, es este paso el que crea el perfil.

**`Step2Page`**:

1. Un `StepHeader` con `step: 2`, título "¿Qué te mueve?" y subtítulo
   "Con esto armamos tus recomendaciones".
2. Un `LabeledTextField` con label "Artista favorito" y hint "Bad Bunny".
3. Debajo, un `Wrap` con `spacing: 12` y tres `MoodButton`: "Chill", "Fiesta" y
   "Enfoque". (Un `Row` también sirve, pero en pantallas angostas los tres botones
   no caben en una línea y se desborda.) Solo uno puede estar seleccionado a la vez:
   guarda cuál en un campo del State y actualízalo con `setState`.
4. Un `PrimaryButton` "Continuar" que guarde el artista y el mood en el perfil, y lo
   reporte a la Screen.

⚠️ Al tocar un botón de mood se borra el artista que acabas de escribir.
**No lo arregles todavía.** Anota cuándo pasa. Se resuelve en la parte 8.

### Parte 3 — `lib/pages/step3_page.dart`

Mockup: `mockups/04-paso3.png`. Es una Page, y su raíz es un
`SingleChildScrollView` porque el contenido no cabe en un celular.

1. Un `StepHeader` con `step: 3`, título "Tu primera playlist" y subtítulo
   "Dale un nombre y una portada".
2. Un `LabeledTextField` "Nombre de la playlist" (hint "Chill Vibes Songs").
3. Un `LabeledTextField` "URL de la portada" (hint "https://picsum.photos/300",
   `icon: Icons.link`).
4. Un `SecondaryButton` "Previsualizar" que muestre esa imagen en un
   `PlaylistCover` de `size: 180`, centrado. Para que la portada cambie tienes que
   guardar la URL en un campo del State y llamar `setState`.
5. Un `PrimaryButton` "Continuar" que guarde el nombre y la portada en el perfil, y lo
   reporte a la Screen.

Si la URL no carga, `PlaylistCover` ya muestra un icono de nota musical: no tienes
que manejar ese error.

### Parte 4 — `lib/pages/summary_page.dart`

Mockup: `mockups/05-resumen.png`. Es una Page con raíz `SingleChildScrollView`.
Puede ser `StatelessWidget`: no tiene nada que recordar.

1. Un círculo verde de 64 con un check negro, el título "Así te vamos a conocer" y
   el subtítulo "Puedes cambiar esto después en tu perfil".
2. Seis `InfoRow`, uno por campo del perfil: Correo, Nombre, Usuario, Artista
   favorito, Mood y Playlist.
3. Un `PrimaryButton` "Empezar a escuchar" cuyo `onPressed` sea `onStart`.

⚠️ Esta Page **no navega**. Mira quién lo hace: el método `_start` de
`onboarding_screen.dart`. El onboarding terminó y el usuario no debe poder
devolverse, así que se borra todo el historial con `pushNamedAndRemoveUntil` y su
`(route) => false`.

Cómo compruebas que quedó bien: al llegar a la pantalla principal **no** debe haber
flecha de retroceso.

### Parte 5 — `lib/screens/main_screen.dart`

Mockups: `06-home-inicio.png`, `07-home-playlist.png`, `08-home-perfil.png`.
Molde: `onboarding_screen.dart`, que hace lo mismo con sus cuatro Pages.

1. `StatefulWidget` con `int _currentIndex = 0`.
2. Recibe el `MusicProfile` con
   `ModalRoute.of(context)!.settings.arguments as MusicProfile`.
3. En el `body`, muestra la Page del índice: 0 → `HomePage`, 1 → `PlaylistPage`,
   2 → `ProfilePage`. A las tres les pasas el perfil por el constructor.
4. Un `AppTopBar` en el `appBar` del `Scaffold`, con el título del tab activo:
   'Inicio', 'Tu playlist' o 'Perfil'. El título es de la Screen, no de las Pages;
   por eso la barra se queda quieta mientras el body cambia.
5. Un `BottomNavigationBar` con **exactamente 3 items**: "Inicio" (`Icons.home`),
   "Playlist" (`Icons.music_note`) y "Perfil" (`Icons.person`), con
   `currentIndex: _currentIndex` y un `onTap` que llame `setState`.
   Usa `type: BottomNavigationBarType.fixed`, si no Flutter esconde las etiquetas
   de los items inactivos.

### Parte 6 — `lib/pages/playlist_page.dart` y `lib/pages/profile_page.dart`

Molde: `home_page.dart`. Las dos son Pages: **sin `Scaffold`**, raíz
`SingleChildScrollView`.

**`PlaylistPage`** (mockup `07-home-playlist.png`):

1. Un `PlaylistHero` con `profile.playlistName`, `profile.mood` y
   `profile.coverUrl`. Ya dibuja la portada grande, el nombre y la línea
   "Playlist · mood", así que no escribes nada de eso a mano.
2. Dos `InfoRow`: "Creada por" → `'@${profile.username}'` e "Inspirada en" →
   `profile.favoriteArtist`.

Sin título: el `AppTopBar` de `MainScreen` ya muestra "Tu playlist".

**`ProfilePage`** (mockup `08-home-perfil.png`):

1. Un `ProfileHeader` con `profile.name` y `profile.username`.
2. Cuatro `InfoRow`: "Correo", "Artista favorito", "Mood" y "Playlist".
3. Un `SecondaryButton` "Editar perfil" con `fullWidth: true`, cuyo `onPressed`
   sea `onEdit`.
4. Debajo, otro `SecondaryButton` "Cerrar sesión" con `fullWidth: true`, cuyo
   `onPressed` sea `onSignOut`.

Fíjate en que esta Page tampoco navega: recibe `onEdit` y `onSignOut` y los llama.
Quien navega es `MainScreen`.

### Parte 7 — `lib/screens/edit_profile_screen.dart` + el `await` en `MainScreen`

Es la única pantalla que **devuelve** un valor. Visualmente es el paso 1, con
AppBar "Editar perfil" y un botón "Guardar".

1. Recibe el `MusicProfile` actual con `ModalRoute`.
2. Dos `LabeledTextField`: "Nombre completo" y "Nombre de usuario", usando los
   valores actuales como hint.
3. Un `PrimaryButton` "Guardar" que arme el perfil actualizado y lo devuelva: `Navigator.pop(context, updatedProfile);`

El segundo argumento de `pop` es el valor de retorno. Del otro lado, `MainScreen`
lo espera con `await`. Para guardarlo necesita un campo que empieza en `null` y le
gana al argumento original cuando se llena:

```dart
MusicProfile? _editedProfile;

@override
Widget build(BuildContext context) {
  final original = ModalRoute.of(context)!.settings.arguments as MusicProfile;
  final profile = _editedProfile ?? original;
  ...
}

Future<void> _editProfile(MusicProfile profile) async {
  final result = await Navigator.pushNamed(
    context, '/edit-profile', arguments: profile,
  );
  if (!mounted) return;
  if (result != null) {
    setState(() => _editedProfile = result as MusicProfile);
  }
}
```

Dos trampas de ese método:

- **No** puedes escribir `pushNamed<MusicProfile>(...)`. Las rutas de la tabla
  `routes` de `MaterialApp` producen un `MaterialPageRoute<dynamic>`, y ese tipo no
  se deja convertir. Se pide sin tipo y se le hace cast al resultado, igual que con
  `arguments`.
- Si el usuario se devuelve con la flecha en vez de guardar, llega `null`. Por eso
  se pregunta antes de tocar el estado.

`MainScreen` también le pasa a `ProfilePage` un `onSignOut`, que vuelve al login
borrando todo el historial — el mismo `pushNamedAndRemoveUntil` del resumen, pero en
sentido contrario:

```dart
void _signOut() {
  Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
}
```

### Parte 8 — `lib/components/labeled_text_field.dart`

El arreglo del bug. Ver la sección siguiente.

## 6. Reflexión (entrégala en el README)

Responde en máximo 10 líneas:

1. ¿Qué se ejecuta de nuevo cada vez que Flutter reconstruye un widget?
   ¿Dónde estaba creado el `TextEditingController` de `LabeledTextField`?
2. En el Login y en el Paso 1 el campo nunca se borraba. ¿Por qué sí se borraba
   en el Paso 2?
3. ¿Por qué un componente que maneja input **tiene que ser** un `StatefulWidget`?
   ¿Qué pasa si nunca llamas a `dispose()`?

## 7. Restricciones

- **Sin listas.** Nada de `ListView`, `.map()` ni `for` sobre colecciones. Todo lo que
  necesitas mostrar cabe en widgets escritos uno por uno.
- **Sin paquetes de gestión de estado** (`provider`, `riverpod`, `bloc`). Solo
  `setState`.
- **Sin `go_router`.** Rutas nombradas y `Navigator`, a propósito, para que se vea
  la pila de navegación.
- Los datos viven en memoria. No hay backend ni persistencia.

## 8. Entregables

1. El repositorio con tu solución.
2. Un `README.md` con una captura de cada pantalla.
3. La reflexión de la sección 6 dentro de ese `README.md`.

## 9. Rúbrica (100 pts)

| Criterio | Pts |
|---|---|
| Las 4 rutas registradas, `initialRoute` correcto, sin `home:` | 10 |
| El `MusicProfile` modela los datos de los tres pasos, y cada paso lo completa y lo reporta | 20 |
| "Previsualizar" funcionando con `setState` + `PlaylistCover` | 10 |
| `SummaryPage` sin `Scaffold`, y `pushNamedAndRemoveUntil` dejando `MainScreen` sin flecha de retroceso | 10 |
| `MainScreen` con `AppTopBar` y `BottomNavigationBar` de 3 items funcional | 15 |
| `PlaylistPage` y `ProfilePage` sin `Scaffold`, ensamblando los componentes dados | 10 |
| "Cerrar sesión" volviendo al login con `pushNamedAndRemoveUntil` | 5 |
| `EditProfileScreen` devolviendo el perfil con `pop`, y `MainScreen` reflejando el cambio | 10 |
| `LabeledTextField` convertido a `StatefulWidget` con `dispose()` | 5 |
| Reflexión escrita | 5 |

## 10. Cómo correr el proyecto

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
