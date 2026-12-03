Aquí tienes el documento definitivo en Markdown, consolidando todas las correcciones y añadidos de la conversación: firmas actualizadas, parámetros posicionales y `required` marcados, `spacing` en `Row`/`Column`, y las secciones de widgets base y Riverpod.

---

# **Widgets útiles — referencia de constructores Flutter**

## **1. Aplicación y estructura principal**

### `MaterialApp`

```dart
MaterialApp({
  Key? key,
  GlobalKey<ScaffoldMessengerState>? scaffoldMessengerKey,
  Widget? home,
  Map<String, WidgetBuilder> routes = const <String, WidgetBuilder>{},
  String? initialRoute,
  RouteFactory? onGenerateRoute,
  RouteFactory? onUnknownRoute,
  InitialRouteListFactory? onGenerateInitialRoutes,
  List<NavigatorObserver>? navigatorObservers,
  TransitionBuilder? builder,
  String title = '',
  GenerateAppTitle? onGenerateTitle,
  Color? color,
  ThemeData? theme,
  ThemeData? darkTheme,
  ThemeData? highContrastTheme,
  ThemeData? highContrastDarkTheme,
  ThemeMode themeMode = ThemeMode.system,
  Duration themeAnimationDuration = kThemeAnimationDuration,
  Curve themeAnimationCurve = Curves.linear,
  Locale? locale,
  Iterable<LocalizationsDelegate<dynamic>>? localizationsDelegates,
  LocaleListResolutionCallback? localeListResolutionCallback,
  LocaleResolutionCallback? localeResolutionCallback,
  Iterable<Locale> supportedLocales = const <Locale>[Locale('en', 'US')],
  bool debugShowMaterialGrid = false,
  bool showPerformanceOverlay = false,
  bool checkerboardRasterCacheImages = false,
  bool checkerboardOffscreenLayers = false,
  bool showSemanticsDebugger = false,
  bool debugShowCheckedModeBanner = true,
  Map<ShortcutActivator, Intent>? shortcuts,
  Map<Type, Action<Intent>>? actions,
  String? restorationScopeId,
  ScrollBehavior? scrollBehavior,
})
```

**Notas clave:**
- Ningún parámetro es posicional; todos son nombrados.
- Condición de obligatoriedad funcional: al menos uno de `home`, `routes`, `onGenerateRoute` o `builder` debe ser no nulo. No se marca con `required` en la firma porque se valida en tiempo de ejecución.

- `home`: pantalla inicial.
- `title`: título de la aplicación.
- `theme`: tema visual.
- `darkTheme`: tema oscuro.
- `themeMode`: modo de visualización.
- `routes`: rutas con nombre.

### `MaterialApp.router`

```dart
MaterialApp.router({
  Key? key,
  RouteInformationProvider? routeInformationProvider,
  RouteInformationParser<Object>? routeInformationParser,
  RouterDelegate<Object>? routerDelegate,
  BackButtonDispatcher? backButtonDispatcher,
  RouterConfig<Object>? routerConfig,
  String? title,
  ThemeData? theme,
  ThemeData? darkTheme,
  ThemeMode themeMode = ThemeMode.system,
  Locale? locale,
  Iterable<LocalizationsDelegate<dynamic>>? localizationsDelegates,
  Iterable<Locale> supportedLocales = const <Locale>[Locale('en', 'US')],
})
```

- Todos los parámetros son opcionales en la firma, pero debe proporcionarse al menos una configuración de enrutamiento: `routerConfig` o la combinación de `routerDelegate` + `routeInformationParser` (y opcionalmente `routeInformationProvider`).

- `routerConfig`: configuración del sistema de navegación, por ejemplo `GoRouter`.
- `routerDelegate`: delegado del enrutamiento.
- `routeInformationParser`: interpreta las rutas.

### `Scaffold`

```dart
Scaffold({
  Key? key,
  PreferredSizeWidget? appBar,
  Widget? body,
  Widget? floatingActionButton,
  FloatingActionButtonLocation? floatingActionButtonLocation,
  FloatingActionButtonAnimator? floatingActionButtonAnimator,
  Widget? drawer,
  DrawerCallback? onDrawerChanged,
  Widget? endDrawer,
  DrawerCallback? onEndDrawerChanged,
  Widget? bottomNavigationBar,
  Widget? bottomSheet,
  Color? backgroundColor,
  bool? resizeToAvoidBottomInset,
  bool primary = true,
  DragStartBehavior drawerDragStartBehavior = DragStartBehavior.start,
  bool extendBody = false,
  bool extendBodyBehindAppBar = false,
  Color? drawerScrimColor,
  double? drawerEdgeDragWidth,
  bool drawerEnableOpenDragGesture = true,
  bool endDrawerEnableOpenDragGesture = true,
  String? restorationId,
})
```

- Ningún parámetro es posicional ni `required` en la firma. Todos son nombrados y opcionales (`body` puede ser `null`, aunque en la práctica suele proporcionarse).

- `appBar`: barra superior.
- `body`: contenido principal.
- `floatingActionButton`: botón flotante.
- `drawer`: menú lateral.
- `bottomNavigationBar`: navegación inferior.
- `backgroundColor`: color de fondo.

---

## **2. Widgets de distribución**

### `Center`

```dart
Center({
  Key? key,
  double? widthFactor,
  double? heightFactor,
  Widget? child,
})
```

- Todos los parámetros son nombrados y opcionales.
- `child`: widget que quieres centrar.
- `widthFactor`: factor del ancho.
- `heightFactor`: factor de la altura.

### `Column`

```dart
Column({
  Key? key,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  double spacing = 0.0,
  List<Widget> children = const <Widget>[],
})
```

- No hay parámetros posicionales.
- `children` no es `required` en la firma (tiene un valor por defecto de lista vacía), pero en la práctica es el parámetro que define el contenido; si no se proporciona, la columna estará vacía.
- `spacing` establece un espacio fijo entre los hijos a lo largo del eje vertical. Disponible desde Flutter 3.27.

- `children`: lista de widgets.
- `mainAxisAlignment`: alineación vertical.
- `crossAxisAlignment`: alineación horizontal.
- `mainAxisSize`: tamaño del eje principal.
- `spacing`: espacio entre hijos.

### `Row`

```dart
Row({
  Key? key,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  double spacing = 0.0,
  List<Widget> children = const <Widget>[],
})
```

- No hay parámetros posicionales.
- `children` tampoco es `required` en la firma, pero es el parámetro fundamental para añadir hijos.
- `spacing` establece un espacio fijo entre los hijos a lo largo del eje horizontal. Disponible desde Flutter 3.27.

- `children`: lista de widgets.
- `mainAxisAlignment`: alineación horizontal.
- `crossAxisAlignment`: alineación vertical.
- `mainAxisSize`: tamaño del eje principal.
- `spacing`: espacio entre hijos.

### `Divider`

```dart
Divider({
  Key? key,
  double? height,
  double? thickness,
  double? indent,
  double? endIndent,
  Color? color,
})
```

- Todos los parámetros son nombrados y opcionales.

- `height`: espacio vertical ocupado.
- `thickness`: grosor de la línea.
- `indent`: margen izquierdo.
- `endIndent`: margen derecho.
- `color`: color de la línea.

---

## **3. Widgets de texto e iconos**

### `Text`

```dart
Text(
  String data, // POSICIONAL REQUERIDO
  {
  Key? key,
  TextStyle? style,
  StrutStyle? strutStyle,
  TextAlign? textAlign,
  TextDirection? textDirection,
  Locale? locale,
  bool? softWrap,
  TextOverflow? overflow,
  double? textScaleFactor,
  int? maxLines,
  String? semanticsLabel,
})
```

- `data` es el único parámetro posicional y es obligatorio (no puede ser `null`).
- El resto de parámetros son nombrados y opcionales.

- `data`: texto que se muestra.
- `style`: estilo del texto.
- `textAlign`: alineación.
- `overflow`: comportamiento cuando no cabe.
- `maxLines`: máximo de líneas.

### `AppBar`

```dart
AppBar({
  Key? key,
  Widget? leading,
  bool automaticallyImplyLeading = true,
  Widget? title,
  List<Widget>? actions,
  bool automaticallyImplyActions = true,
  Widget? flexibleSpace,
  PreferredSizeWidget? bottom,
  double? elevation,
  Color? backgroundColor,
  Color? foregroundColor,
  Brightness? brightness,
  IconThemeData? iconTheme,
  TextTheme? toolbarTextStyle,
  TextTheme? titleTextStyle,
  double? toolbarHeight,
  bool primary = true,
  bool centerTitle,
  bool excludeHeaderSemantics = false,
  double? titleSpacing,
  double? leadingWidth,
  TextStyle? toolbarOpacity,
  SystemUiOverlayStyle? systemOverlayStyle,
  bool forceMaterialTransparency = false,
})
```

- Ningún parámetro es posicional ni `required` en la firma. Todos son nombrados y opcionales; `leading`, `title` y `actions` pueden ser `null`.

- `leading`: widget izquierdo (normalmente volver).
- `title`: título.
- `actions`: botones de la derecha.
- `bottom`: contenido inferior.
- `backgroundColor`: fondo.
- `elevation`: sombra.

### `Icon`

```dart
Icon(
  IconData? icon, // POSICIONAL, pero no `required` (puede ser null)
  {
  Key? key,
  double? size,
  Color? color,
  String? semanticLabel,
  TextDirection? textDirection,
  bool? applyTextScaling,
  BlendMode? blendMode,
})
```

- `icon` es posicional, pero su tipo es `IconData?` (nullable), por lo que no se marca como `required`. En la práctica, si no se pasa un icono, el widget no muestra nada.
- El resto de parámetros son nombrados y opcionales.

- `icon`: icono, por ejemplo `Icons.home`.
- `size`: tamaño.
- `color`: color.
- `semanticLabel`: descripción accesible.

---

## **4. Botones e interacción**

### `ElevatedButton`

```dart
ElevatedButton({
  Key? key,
  required VoidCallback? onPressed, // REQUIRED (puede ser null para deshabilitar)
  VoidCallback? onLongPress,
  ButtonStyle? style,
  FocusNode? focusNode,
  bool? autofocus,
  Clip clipBehavior = Clip.none,
  required Widget child, // REQUIRED
})
```

- No hay parámetros posicionales.
- `onPressed` y `child` son `required` (aunque `onPressed` puede ser `null` para deshabilitar el botón).

- `onPressed`: función al pulsar.
- `onLongPress`: función al mantener pulsado.
- `style`: apariencia.
- `child`: contenido del botón.

### `FilledButton`

```dart
FilledButton({
  Key? key,
  required VoidCallback? onPressed,
  VoidCallback? onLongPress,
  ButtonStyle? style,
  FocusNode? focusNode,
  bool? autofocus,
  Clip clipBehavior = Clip.none,
  required Widget child,
})
```

Misma estructura que `ElevatedButton`: `onPressed` y `child` son `required`, el resto son nombrados y opcionales.

### `TextButton`

```dart
TextButton({
  Key? key,
  required VoidCallback? onPressed,
  VoidCallback? onLongPress,
  ButtonStyle? style,
  FocusNode? focusNode,
  bool? autofocus,
  Clip clipBehavior = Clip.none,
  required Widget child,
})
```

Igual que los anteriores: `onPressed` y `child` son `required`.

### `FloatingActionButton`

```dart
FloatingActionButton({
  Key? key,
  Widget? child,
  String? tooltip,
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Object? heroTag = const _DefaultHeroTag(),
  double? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? highlightElevation,
  ShapeBorder? shape,
  bool isExtended = false,
  MaterialTapTargetSize? materialTapTargetSize,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  required VoidCallback? onPressed, // REQUIRED
})
```

- No hay parámetros posicionales.
- `onPressed` es `required`; `child` es opcional (aunque en la práctica suele proporcionarse).

- `onPressed`: acción del botón.
- `child`: normalmente un `Icon`.
- `tooltip`: descripción emergente.
- `heroTag`: identificador para animaciones Hero.
- `isExtended`: indica si es un botón extendido.

### `TextField`

```dart
TextField({
  Key? key,
  TextEditingController? controller,
  FocusNode? focusNode,
  InputDecoration? decoration = const InputDecoration(),
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  TextCapitalization textCapitalization = TextCapitalization.none,
  TextStyle? style,
  StrutStyle? strutStyle,
  TextAlign textAlign = TextAlign.start,
  bool autofocus = false,
  bool readOnly = false,
  bool obscureText = false,
  int? maxLines = 1,
  int? minLines,
  int? maxLength,
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onSubmitted,
  bool enabled = true,
  bool? showCursor,
  bool expands = false,
  TextAlignVertical? textAlignVertical,
  InputCounterWidgetBuilder? buildCounter,
})
```

- No hay parámetros posicionales.
- Ningún parámetro es `required` en la firma. `controller` y `decoration` son opcionales (si no se pasa `controller`, el widget crea uno interno; `decoration` tiene un valor por defecto).

- `controller`: controla el texto.
- `decoration`: decoración y etiquetas.
- `keyboardType`: tipo de teclado.
- `obscureText`: oculta el texto (contraseñas).
- `onChanged`: detecta cambios.
- `onSubmitted`: detecta el envío.

---

## **5. Navegación**

### `MaterialPageRoute<T>`

```dart
MaterialPageRoute<T>({
  required WidgetBuilder builder, // REQUIRED
  RouteSettings? settings,
  bool maintainState = true,
  bool fullscreenDialog = false,
  bool allowSnapshotting = true,
})
```

- No hay parámetros posicionales.
- `builder` es `required`; el resto son nombrados y opcionales.

- `builder`: construye la pantalla.
- `settings`: configuración de la ruta.
- `maintainState`: conserva el estado.
- `fullscreenDialog`: presenta la ruta como diálogo a pantalla completa.

### `NavigationBar`

```dart
NavigationBar({
  Key? key,
  required List<NavigationDestination> destinations, // REQUIRED (mínimo 2)
  required int selectedIndex, // REQUIRED
  required ValueChanged<int> onDestinationSelected, // REQUIRED
  Color? backgroundColor,
  double? elevation,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  NavigationDestinationLabelBehavior? labelBehavior,
  double? height,
  Color? shadowColor,
  Color? surfaceTintColor,
  Duration? animationDuration,
  EdgeInsetsGeometry? padding,
  EdgeInsetsGeometry? labelPadding,
  WidgetStateProperty<Color?>? overlayColor,
})
```

- No hay parámetros posicionales.
- `destinations`, `selectedIndex` y `onDestinationSelected` son `required`. La lista `destinations` debe contener al menos dos elementos (assert en tiempo de ejecución).

- `selectedIndex`: índice seleccionado.
- `onDestinationSelected`: detecta la selección.
- `destinations`: destinos de navegación.
- `backgroundColor`: fondo.
- `labelBehavior`: comportamiento de las etiquetas.

### `NavigationDestination`

```dart
NavigationDestination({
  Key? key,
  required Widget icon, // REQUIRED
  Widget? selectedIcon,
  required String label, // REQUIRED
  String? tooltip,
  bool enabled = true,
})
```

- No hay parámetros posicionales.
- `icon` y `label` son `required`; el resto son opcionales.

- `icon`: icono normal.
- `selectedIcon`: icono seleccionado.
- `label`: texto del destino.
- `tooltip`: descripción emergente.

---

## **6. Diálogos**

### `AlertDialog`

```dart
AlertDialog({
  Key? key,
  Widget? icon,
  EdgeInsetsGeometry? iconPadding,
  Color? iconColor,
  Widget? title,
  EdgeInsetsGeometry? titlePadding,
  TextStyle? titleTextStyle,
  Widget? content,
  EdgeInsetsGeometry? contentPadding,
  TextStyle? contentTextStyle,
  List<Widget>? actions,
  MainAxisAlignment? actionsAlignment,
  OverflowBarAlignment? actionsOverflowAlignment,
  EdgeInsetsGeometry? actionsPadding,
  double? actionsSpacing,
  EdgeInsetsGeometry? buttonPadding,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  ShapeBorder? shape,
  AlignmentGeometry? alignment,
  Clip clipBehavior = Clip.none,
  bool scrollable = false,
})
```

- No hay parámetros posicionales.
- Ningún parámetro es `required` en la firma. Todos son nombrados y opcionales; `title`, `content` y `actions` pueden ser `null`.

- `icon`: icono del diálogo.
- `title`: título.
- `content`: contenido.
- `actions`: lista de botones.
- `backgroundColor`: fondo.
- `shape`: forma del diálogo.
- `scrollable`: permite desplazamiento.

---

## **7. Programación asíncrona**

### `FutureBuilder<T>`

```dart
FutureBuilder<T>({
  Key? key,
  required Future<T>? future, // REQUIRED
  T? initialData,
  required AsyncWidgetBuilder<T> builder, // REQUIRED
})
```

- No hay parámetros posicionales.
- `future` y `builder` son `required` (aunque `future` puede ser `null`).

- `future`: operación asíncrona.
- `initialData`: valor inicial.
- `builder`: construye la interfaz según el estado.

Dentro de `builder` puedes utilizar:

```
snapshot.connectionState
snapshot.hasData
snapshot.hasError
snapshot.data
snapshot.error
```

---

## **8. GoRouter**

### `GoRouter`

```dart
GoRouter({
  required List<RouteBase> routes, // REQUIRED
  String? initialLocation,
  Object? initialExtra,
  bool overridePlatformDefaultLocation = false,
  String? restorationScopeId,
  GlobalKey<NavigatorState>? navigatorKey,
  List<NavigatorObserver>? observers,
  bool debugLogDiagnostics = false,
  GoRouterRedirect? redirect,
  int redirectLimit = 5,
  ExceptionHandler? onException,
  Listenable? refreshListenable,
  GoRouterPageBuilder? errorPageBuilder,
  GoRouterWidgetBuilder? errorBuilder,
  bool routerNeglect = false,
})
```

- No hay parámetros posicionales.
- `routes` es `required` y debe contener al menos una ruta que coincida con `/`.
- `redirect` es opcional y de tipo `GoRouterRedirect?`.

- `routes`: lista de rutas.
- `initialLocation`: ruta inicial.
- `navigatorKey`: clave del navegador.
- `observers`: observadores.
- `debugLogDiagnostics`: activa los registros de diagnóstico.
- `redirect`: redirección.

### `GoRoute`

```dart
GoRoute({
  required String path, // REQUIRED
  String? name,
  GoRouterWidgetBuilder? builder,
  GoRouterPageBuilder? pageBuilder,
  GlobalKey<NavigatorState>? parentNavigatorKey,
  GoRouterRedirect? redirect,
  List<RouteBase> routes = const <RouteBase>[],
})
```

- No hay parámetros posicionales.
- `path` es `required`; el resto son opcionales. Al menos uno de `builder` o `pageBuilder` debe proporcionarse para definir la pantalla.

- `path`: dirección de la ruta.
- `name`: nombre identificativo.
- `builder`: construye la pantalla.
- `pageBuilder`: construye una página personalizada.
- `routes`: rutas hijas.
- `redirect`: redirección.

### `ShellRoute`

```dart
ShellRoute({
  GoRouterRedirect? redirect,
  required ShellRouteBuilder builder, // REQUIRED
  ShellRoutePageBuilder? pageBuilder,
  bool notifyRootObserver = true,
  List<NavigatorObserver>? observers,
  Map<String, dynamic>? metadata,
  required List<RouteBase> routes, // REQUIRED
  GlobalKey<NavigatorState>? parentNavigatorKey,
  GlobalKey<NavigatorState>? navigatorKey,
  String? restorationScopeId,
  Clip clipBehavior = Clip.hardEdge,
})
```

- No hay parámetros posicionales.
- `builder` y `routes` son `required`; el resto son opcionales.

- `builder`: construye la estructura compartida.
- `routes`: rutas hijas.
- `navigatorKey`: clave del navegador interno.
- `parentNavigatorKey`: navegador padre.
- `redirect`: redirección.

`ShellRoute` permite mantener elementos compartidos, como una barra de navegación inferior, mientras cambian las pantallas.

---

## **9. Riverpod**

### `ProviderScope`

```dart
ProviderScope({
  Key? key,
  List<Override> overrides = const [],
  ProviderContainer? parent,
  required Widget child, // REQUIRED
})
```

- No hay parámetros posicionales.
- `child` es `required`; `overrides` y `parent` son opcionales.

- `overrides`: sobrescribe providers.
- `parent`: contenedor padre.
- `child`: aplicación o widget que tendrá acceso a Riverpod.

### `ConsumerWidget`

Variante de `StatelessWidget` cuyo método `build` recibe un `WidgetRef` adicional.

```dart
ConsumerWidget({
  Key? key,
})
```

- No hay parámetros posicionales.
- `key` es opcional. Las subclases definen sus propios constructores `const MiWidget({super.key, ...})`.
- El método `build` tiene la firma `Widget build(BuildContext context, WidgetRef ref)`.

### `ConsumerStatefulWidget`

Variante de `StatefulWidget` cuyo estado asociado es un `ConsumerState`, que expone la propiedad `ref`.

```dart
ConsumerStatefulWidget({
  Key? key,
})
```

- No hay parámetros posicionales.
- `key` es opcional. Las subclases definen sus propios constructores igual que en `StatefulWidget`.
- Se usa junto con `ConsumerState`.

### `ConsumerState<T extends ConsumerStatefulWidget>`

Clase base para el estado de un `ConsumerStatefulWidget`. Extiende `State<T>` y añade la propiedad `ref`.

```dart
ConsumerState<T extends ConsumerStatefulWidget>()
```

- No se instancia con argumentos personalizados; el framework la crea mediante `createState()`.
- Los datos del widget se leen desde `widget`; los providers, mediante `ref`.

### `WidgetRef` (métodos principales)

Interfaz para interactuar con providers desde un `ConsumerWidget` o un `ConsumerState`.

| Método | Firma simplificada | Uso |
|---|---|---|
| `watch` | `T watch<T>(ProviderListenable<T> provider)` | Escucha reactivamente; reconstruye el widget cuando el provider cambia. |
| `read` | `T read<T>(ProviderListenable<T> provider)` | Acceso puntual sin suscripción; no reconstruye. |
| `listen` | `void listen<T>(ProviderListenable<T> provider, void Function(T? previous, T next) listener, {bool fireImmediately = false})` | Suscripción imperativa para efectos secundarios. |

- `provider` es posicional y obligatorio en los tres métodos.
- En `listen`, `listener` también es posicional y obligatorio.
- `fireImmediately` es nombrado y opcional.

### `ValueListenableBuilder<T>`

```dart
ValueListenableBuilder<T>({
  Key? key,
  required ValueListenable<T> valueListenable, // REQUIRED
  required ValueWidgetBuilder<T> builder, // REQUIRED
  Widget? child,
})
```

- No hay parámetros posicionales.
- `valueListenable` y `builder` son `required`.

- `valueListenable`: objeto observable.
- `builder`: reconstruye la interfaz cuando cambia el valor.
- `child`: widget que no necesita reconstruirse.

### `AsyncNotifierProvider<NotifierT, StateT>`

```dart
AsyncNotifierProvider<NotifierT extends AsyncNotifier<StateT>, StateT>(
  NotifierT Function() create, { // POSICIONAL (obligatorio en la práctica)
  String? name,
  Iterable<ProviderOrFamily>? dependencies,
  Retry? retry,
})
```

- `create` es un parámetro posicional (la función que instancia el notifier). No lleva la palabra `required` porque es posicional, pero es indispensable para construir el provider.
- El resto son parámetros nombrados y opcionales.

**Importante:** `AsyncNotifierProvider` no tiene `.when()` como constructor. El método `.when()` pertenece a `AsyncValue`, que es el estado que devuelve el provider.

### `AsyncValue<T>.when`

```dart
when<R>({
  required R Function(T data) data, // REQUIRED
  required R Function(Object error, StackTrace stackTrace) error, // REQUIRED
  required R Function() loading, // REQUIRED
  bool skipLoadingOnReload = false,
  bool skipLoadingOnRefresh = true,
  bool skipError = false,
})
```

- Todos los parámetros son nombrados.
- `data`, `error` y `loading` son `required`.

- `data`: contenido cuando hay datos.
- `error`: contenido cuando ocurre un error.
- `loading`: contenido durante la carga.
- `skipLoadingOnReload`: controla la presentación de carga al recargar.
- `skipLoadingOnRefresh`: controla la presentación de carga al actualizar.

Ejemplo:

```dart
final asyncValue = ref.watch(myProvider);

return asyncValue.when(
  data: (data) => Text('$data'),
  error: (error, stackTrace) => Text('Error: $error'),
  loading: () => const CircularProgressIndicator(),
);
```

---

## **10. Widgets base y estado**

### `StatelessWidget`

Clase base para widgets inmutables. Por convención, las subclases usan solo argumentos nombrados y exponen `super.key`.

```dart
// Constructor de la clase base
const StatelessWidget({Key? key})

// Constructor típico de una subclase
const MiWidget({
  super.key,          // opcional
  required this.dato, // requerido si el widget necesita datos
  this.opcional,
})
```

- No hay parámetros posicionales en la clase base ni en la convención de subclases.
- `key` es opcional (`Key?`). En las subclases se pasa mediante `super.key`.
- Los parámetros propios del widget (como `dato`) se declaran como `final` y se marcan como `required` si son indispensables.

### `StatefulWidget`

Clase base para widgets con estado mutable. Su constructor base solo inicializa la `key`. Las subclases añaden sus propios parámetros y deben sobrescribir `createState()`.

```dart
// Constructor de la clase base
const StatefulWidget({Key? key})

// Constructor típico de una subclase
const MiWidgetConEstado({
  super.key,
  required this.valorInicial,
})
```

- No hay parámetros posicionales.
- `key` es opcional (`Key?`), igual que en `StatelessWidget`.
- `createState()` **no** es parte del constructor; es un método que el framework llama para crear el `State`. Debe devolver una instancia nueva de la subclase de `State` y no debe recibir argumentos personalizados.

### `State<T extends StatefulWidget>`

Clase base para el estado mutable asociado a un `StatefulWidget`. **No se instancia con argumentos personalizados**; el framework la crea llamando a `createState()`.

```dart
abstract class State<T extends StatefulWidget>
```

- No tiene un constructor público relevante para el desarrollador.
- No se le pasan parámetros posicionales ni nombrados desde `createState()`; los datos del widget se leen desde la propiedad `widget` (de tipo `T`).
- Regla de estilo: **no añadir constructores personalizados a las subclases de `State`** para pasarles datos. La forma correcta es leer `widget.miPropiedad` dentro del `State`.

---

## **Resumen de parámetros posicionales y `required`**

| Constructor / Elemento | Posicionales | `required` (nombrados) | Observaciones |
|---|---|---|---|
| `Text` | `String data` (obligatorio) | Ninguno | — |
| `Icon` | `IconData? icon` (posicional, no required) | Ninguno | — |
| `ElevatedButton` / `FilledButton` / `TextButton` | Ninguno | `onPressed`, `child` | `onPressed` puede ser `null`. |
| `FloatingActionButton` | Ninguno | `onPressed` | — |
| `NavigationBar` | Ninguno | `destinations`, `selectedIndex`, `onDestinationSelected` | `destinations` debe tener al menos 2 elementos. |
| `NavigationDestination` | Ninguno | `icon`, `label` | — |
| `MaterialPageRoute` | Ninguno | `builder` | — |
| `FutureBuilder` | Ninguno | `future`, `builder` | `future` puede ser `null`. |
| `GoRouter` | Ninguno | `routes` | Debe incluir una ruta para `/`. |
| `GoRoute` | Ninguno | `path` | Al menos uno de `builder` o `pageBuilder`. |
| `ShellRoute` | Ninguno | `builder`, `routes` | — |
| `ProviderScope` | Ninguno | `child` | — |
| `ConsumerWidget` / `ConsumerStatefulWidget` | Ninguno | Ninguno en la base | Las subclases definen sus propios `required`. |
| `ConsumerState` | Ninguno | Ninguno | No se instancia con argumentos. |
| `WidgetRef.watch` / `read` | `provider` (posicional obligatorio) | — | — |
| `WidgetRef.listen` | `provider`, `listener` (posicionales obligatorios) | — | `fireImmediately` es opcional. |
| `ValueListenableBuilder` | Ninguno | `valueListenable`, `builder` | — |
| `AsyncNotifierProvider` | `NotifierT Function() create` (posicional obligatorio) | — | — |
| `AsyncValue.when` | Ninguno | `data`, `error`, `loading` | — |
| `StatelessWidget` | Ninguno | Ninguno en la base | `key` opcional; subclases usan `super.key`. |
| `StatefulWidget` | Ninguno | Ninguno en la base | `key` opcional; `createState()` es método. |
| `State<T>` | Ninguno | Ninguno | No recibe argumentos personalizados. |

**Regla general:** En Flutter, la mayoría de los constructores de widgets no usan parámetros posicionales; los hijos y la configuración se pasan mediante parámetros nombrados. Las excepciones más destacadas son `Text` (que exige un `String` posicional) y `AsyncNotifierProvider` (que recibe la función `create` como posicional). Los parámetros marcados como `required` deben proporcionarse siempre, aunque su tipo sea nullable (p. ej., `onPressed: null` es válido para deshabilitar un botón).

## Proceso de creación

Se han revisado manualmente los widgets, y apuntado lo que se usaba en los ejemplos de los documentos de UNIT 03 y UNIT 04.

Se ha creado una primera versión de los constructores, para que se parezca al hover que sale en VS Code cuando lo dejas en el nombre de la clase, usando ChatGPT. Se intentó con Claude, pero fracasó estrepitósamente.

Se ha creado una segunda versión revisada, corrigiendo algunos errores o descuidos de ChatGPT, usando DeepSeek. Se necesitaron tres interacciones para tenerlo a punto. Esa es la versión que ha quedado en el documento.