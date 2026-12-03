# **Widgets útiles — referencia de constructores Flutter**

## **1. Aplicación y estructura principal**

### `MaterialApp`

```
MaterialApp({
  Key? key,
  GlobalKey<NavigatorState>? navigatorKey,
  Widget? home,
  Map<String, WidgetBuilder> routes,
  String? initialRoute,
  Route<dynamic>? Function(RouteSettings)? onGenerateRoute,
  Route<dynamic>? Function(RouteSettings)? onUnknownRoute,
  List<NavigatorObserver> navigatorObservers,
  Widget Function(BuildContext, Widget?)? builder,
  String title = '',
  ThemeData? theme,
  ThemeData? darkTheme,
  ThemeMode themeMode = ThemeMode.system,
  Locale? locale,
  Iterable<LocalizationsDelegate<dynamic>>? localizationsDelegates,
  Iterable<Locale> supportedLocales = const <Locale>[Locale('en', 'US')],
  bool debugShowCheckedModeBanner = true,
})
```

- `home`: pantalla inicial.
- `title`: título de la aplicación.
- `theme`: tema visual.
- `darkTheme`: tema oscuro.
- `themeMode`: modo de visualización.
- `routes`: rutas con nombre.

### `MaterialApp.router`

```
MaterialApp.router({
  Key? key,
  RouteInformationProvider? routeInformationProvider,
  RouteInformationParser<Object>? routeInformationParser,
  RouterDelegate<Object>? routerDelegate,
  BackButtonDispatcher? backButtonDispatcher,
  String? title,
  ThemeData? theme,
  ThemeData? darkTheme,
  ThemeMode themeMode = ThemeMode.system,
  Locale? locale,
  Iterable<LocalizationsDelegate<dynamic>>? localizationsDelegates,
  Iterable<Locale> supportedLocales = const <Locale>[Locale('en', 'US')],
  RouterConfig<Object>? routerConfig,
})
```

- `routerConfig`: configuración del sistema de navegación, por ejemplo `GoRouter`.
- `routerDelegate`: delegado del enrutamiento.
- `routeInformationParser`: interpreta las rutas.

### `Scaffold`

```
Scaffold({
  Key? key,
  PreferredSizeWidget? appBar,
  Widget? body,
  Widget? floatingActionButton,
  FloatingActionButtonLocation? floatingActionButtonLocation,
  Widget? drawer,
  Widget? endDrawer,
  Widget? bottomNavigationBar,
  Widget? bottomSheet,
  Color? backgroundColor,
  bool resizeToAvoidBottomInset = true,
})
```

- `appBar`: barra superior.
- `body`: contenido principal.
- `floatingActionButton`: botón flotante.
- `drawer`: menú lateral.
- `bottomNavigationBar`: navegación inferior.
- `backgroundColor`: color de fondo.

## **2. Widgets de distribución**

### `Center`

```
Center({
  Key? key,
  double? widthFactor,
  double? heightFactor,
  Widget? child,
})
```

- `child`: widget que quieres centrar.
- `widthFactor`: factor del ancho.
- `heightFactor`: factor de la altura.

### `Column`

```
Column({
  Key? key,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  List<Widget> children = const <Widget>[],
})
```

- `children`: lista de widgets.
- `mainAxisAlignment`: alineación vertical.
- `crossAxisAlignment`: alineación horizontal.
- `mainAxisSize`: tamaño del eje principal.

### `Row`

```
Row({
  Key? key,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  List<Widget> children = const <Widget>[],
})
```

- `children`: lista de widgets.
- `mainAxisAlignment`: alineación horizontal.
- `crossAxisAlignment`: alineación vertical.
- `mainAxisSize`: tamaño del eje principal.

### `Divider`

```
Divider({
  Key? key,
  double? height,
  double? thickness,
  double? indent,
  double? endIndent,
  Color? color,
})
```

- `height`: espacio vertical ocupado.
- `thickness`: grosor de la línea.
- `indent`: margen izquierdo.
- `endIndent`: margen derecho.
- `color`: color de la línea.

## **3. Widgets de texto e iconos**

### `Text`

```
Text(
  String data, {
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

- `data`: texto que se muestra.
- `style`: estilo del texto.
- `textAlign`: alineación.
- `overflow`: comportamiento cuando no cabe.
- `maxLines`: máximo de líneas.

### `AppBar`

```
AppBar({
  Key? key,
  Widget? leading,
  bool automaticallyImplyLeading = true,
  Widget? title,
  List<Widget>? actions,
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
  bool automaticallyImplyActions = true,
})
```

- `leading`: widget izquierdo (normalmente volver).
- `title`: título.
- `actions`: botones de la derecha.
- `bottom`: contenido inferior.
- `backgroundColor`: fondo.
- `elevation`: sombra.

### `Icon`

```
Icon(
  IconData? icon, {
  Key? key,
  double? size,
  Color? color,
  String? semanticLabel,
  TextDirection? textDirection,
  bool? applyTextScaling,
  BlendMode? blendMode,
})
```

- `icon`: icono, por ejemplo `Icons.home`.
- `size`: tamaño.
- `color`: color.
- `semanticLabel`: descripción accesible.

## **4. Botones e interacción**

### `ElevatedButton`

```
ElevatedButton({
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

- `onPressed`: función al pulsar.
- `onLongPress`: función al mantener pulsado.
- `style`: apariencia.
- `child`: contenido del botón.

### `FilledButton`

```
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

### `TextButton`

```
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

### `FloatingActionButton`

```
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
  required VoidCallback? onPressed,
})
```

- `onPressed`: acción del botón.
- `child`: normalmente un `Icon`.
- `tooltip`: descripción emergente.
- `heroTag`: identificador para animaciones Hero.
- `isExtended`: indica si es un botón extendido.

### `TextField`

```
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

- `controller`: controla el texto.
- `decoration`: decoración y etiquetas.
- `keyboardType`: tipo de teclado.
- `obscureText`: oculta el texto (contraseñas).
- `onChanged`: detecta cambios.
- `onSubmitted`: detecta el envío.

## **5. Navegación**

### `MaterialPageRoute<T>`

```
MaterialPageRoute<T>({
  required WidgetBuilder builder,
  RouteSettings? settings,
  bool maintainState = true,
  bool fullscreenDialog = false,
  bool allowSnapshotting = true,
})
```

- `builder`: construye la pantalla.
- `settings`: configuración de la ruta.
- `maintainState`: conserva el estado.
- `fullscreenDialog`: presenta la ruta como diálogo a pantalla completa.

### `NavigationBar`

```
NavigationBar({
  Key? key,
  int selectedIndex = 0,
  required ValueChanged<int>? onDestinationSelected,
  double? height,
  Color? backgroundColor,
  double? elevation,
  NavigationDestinationLabelBehavior? labelBehavior,
  List<Widget> destinations = const <Widget>[],
  bool animationDuration = true,
})
```

- `selectedIndex`: índice seleccionado.
- `onDestinationSelected`: detecta la selección.
- `destinations`: destinos de navegación.
- `backgroundColor`: fondo.
- `labelBehavior`: comportamiento de las etiquetas.

### `NavigationDestination`

```
NavigationDestination({
  Key? key,
  required Widget icon,
  Widget? selectedIcon,
  required String label,
  String? tooltip,
})
```

- `icon`: icono normal.
- `selectedIcon`: icono seleccionado.
- `label`: texto del destino.
- `tooltip`: descripción emergente.

## **6. Diálogos**

### `AlertDialog`

```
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

- `icon`: icono del diálogo.
- `title`: título.
- `content`: contenido.
- `actions`: lista de botones.
- `backgroundColor`: fondo.
- `shape`: forma del diálogo.
- `scrollable`: permite desplazamiento.

## **7. Programación asíncrona**

### `FutureBuilder<T>`

```
FutureBuilder<T>({
  Key? key,
  Future<T>? future,
  T? initialData,
  required AsyncWidgetBuilder<T> builder,
})
```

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

## **8. GoRouter**

### `GoRouter`

```
GoRouter({
  List<RouteBase> routes = const <RouteBase>[],
  String? initialLocation,
  bool overridePlatformDefaultLocation = false,
  String? restorationScopeId,
  GlobalKey<NavigatorState>? navigatorKey,
  List<NavigatorObserver>? observers,
  bool debugLogDiagnostics = false,
  String? redirect,
  int redirectLimit = 5,
  ExceptionHandler? onException,
  GoRouterRedirect? redirect,
  Listenable? refreshListenable,
  String? errorPageBuilder,
  String? errorBuilder,
})
```

*Nota: `redirect`, `errorBuilder` y otros callbacks tienen tipos específicos; la firma exacta depende de la versión del paquete.*

Los argumentos principales son:

- `routes`: lista de rutas.
- `initialLocation`: ruta inicial.
- `navigatorKey`: clave del navegador.
- `observers`: observadores.
- `debugLogDiagnostics`: activa los registros de diagnóstico.
- `redirect`: redirección.

### `GoRoute`

```
GoRoute({
  required String path,
  String? name,
  GoRouterWidgetBuilder? builder,
  GoRouterPageBuilder? pageBuilder,
  GlobalKey<NavigatorState>? parentNavigatorKey,
  GoRouterRedirect? redirect,
  List<RouteBase> routes = const <RouteBase>[],
})
```

- `path`: dirección de la ruta.
- `name`: nombre identificativo.
- `builder`: construye la pantalla.
- `pageBuilder`: construye una página personalizada.
- `routes`: rutas hijas.
- `redirect`: redirección.

### `ShellRoute`

```
ShellRoute({
  GoRouterRedirect? redirect,
  ShellRouteBuilder? builder,
  ShellRoutePageBuilder? pageBuilder,
  bool notifyRootObserver = true,
  List<NavigatorObserver>? observers,
  Map<String, dynamic>? metadata,
  required List<RouteBase> routes,
  GlobalKey<NavigatorState>? parentNavigatorKey,
  GlobalKey<NavigatorState>? navigatorKey,
  String? restorationScopeId,
  Clip clipBehavior = Clip.hardEdge,
})
```

- `builder`: construye la estructura compartida.
- `routes`: rutas hijas.
- `navigatorKey`: clave del navegador interno.
- `parentNavigatorKey`: navegador padre.
- `redirect`: redirección.

`ShellRoute` permite mantener elementos compartidos, como una barra de navegación inferior, mientras cambian las pantallas.

## **9. Riverpod**

### `ProviderScope`

```
ProviderScope({
  Key? key,
  List<Override> overrides = const [],
  ProviderContainer? parent,
  Widget? child,
})
```

- `overrides`: sobrescribe providers.
- `parent`: contenedor padre.
- `child`: aplicación o widget que tendrá acceso a Riverpod.

### `ValueListenableBuilder<T>`

```
ValueListenableBuilder<T>({
  Key? key,
  required ValueListenable<T> valueListenable,
  required ValueWidgetBuilder<T> builder,
  Widget? child,
})
```

- `valueListenable`: objeto observable.
- `builder`: reconstruye la interfaz cuando cambia el valor.
- `child`: widget que no necesita reconstruirse.

### `AsyncNotifierProvider<NotifierT, StateT>`

```
AsyncNotifierProvider<NotifierT extends AsyncNotifier<StateT>, StateT>(
  NotifierT Function() create, {
  String? name,
  Iterable<ProviderOrFamily>? dependencies,
  Retry? retry,
})
```

**Importante:** `AsyncNotifierProvider` no tiene `.when()` como constructor. El método `.when()` pertenece a `AsyncValue`, que es el estado que devuelve el provider.

### `AsyncValue<T>.when`

```
when<R>({
  required R Function(T data) data,
  required R Function(Object error, StackTrace stackTrace) error,
  required R Function() loading,
  bool skipLoadingOnReload = false,
  bool skipLoadingOnRefresh = true,
  bool skipError = false,
})
```

- `data`: contenido cuando hay datos.
- `error`: contenido cuando ocurre un error.
- `loading`: contenido durante la carga.
- `skipLoadingOnReload`: controla la presentación de carga al recargar.
- `skipLoadingOnRefresh`: controla la presentación de carga al actualizar.

Ejemplo:

```
final asyncValue = ref.watch(myProvider);

return asyncValue.when(
  data: (data) => Text('$data'),
  error: (error, stackTrace) => Text('Error: $error'),
  loading: () => const CircularProgressIndicator(),
);
```



