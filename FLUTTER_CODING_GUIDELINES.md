# Flutter Coding Guidelines

## 1. Widgets: Prefer Stateless Components

- **Do:** Extract reusable UI into small **stateless** widget classes instead of inline widget trees.
- **Example:** `AuthFooterLink`, `CustomButton`, `CustomTextField` are stateless components.
- **Why:** Easier to test, reuse, and read.

```dart
// Good: Stateless component
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.promptText,
    required this.actionText,
    required this.onAction,
  });
  final String promptText;
  final String actionText;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Row(...);
}
```

## 2. Common SnackBar

- **Do:** Use `AppSnackBar` for all user messages.
- **Location:** `lib/core/utils/app_snackbar.dart`
- **Methods:** `AppSnackBar.showError(context, message)`, `showSuccess`, `showInfo`, `show(...)`.

```dart
AppSnackBar.showError(context, 'Invalid email');
AppSnackBar.showSuccess(context, 'Saved');
```

## 3. Navigation

- **Do:** Use `AppNavigator` and route names from `RouteConstants`.
- **Route names:** `lib/core/constants/route_constants.dart`
- **Route arguments (typed):** `lib/core/constants/route_arguments.dart`
- **Navigation helper:** `lib/core/navigation/app_navigator.dart`

```dart
AppNavigator.toHome(context);
AppNavigator.toLogin(context);
AppNavigator.toRegister(context);
AppNavigator.push(context, RouteConstants.mantraDetail, arguments: MantraDetailArgs(mantraId: id));
AppNavigator.pop(context);
```

## 4. Separation of Concerns

- **UI logic:** Only layout, local state (e.g. form controllers), and calling BLoC / callbacks.
- **Business logic:** In BLoC (events, states, repository calls). No UI in BLoC.
- **Routing / snackbar:** Use common utilities (AppNavigator, AppSnackBar) from UI layer.

## 5. Common Utilities

- **SnackBar:** `AppSnackBar`
- **Navigation:** `AppNavigator` + `RouteConstants` + `RouteArguments` / typed args classes
- **Auth error messages:** `AuthErrorMessage.fromCode(code, defaultMessage)`
- **Form validation:** `FormValidators` in `lib/core/validators/form_validators.dart`
- **Responsive:** `Responsive.*(context, ...)` in `lib/core/utils/responsive.dart`

## 6. Route Constants and Arguments

- **Route names:** Only in `RouteConstants` (e.g. `RouteConstants.home`, `RouteConstants.login`).
- **Typed arguments:** Use dedicated classes (e.g. `MantraDetailArgs`) when a route needs parameters; pass them via `AppNavigator.push(..., arguments: args)` and read in `ModalRoute.of(context)!.settings.arguments`.

## 7. Error Handling in Auth Flows

- Use `AuthErrorMessage.fromCode(state.code, state.message)` for user-facing auth errors.
- Use `AppSnackBar.showError(context, message)` in BlocConsumer listener when `state is AuthError`.
- On success, use `AppNavigator.toHome(context)` (or the appropriate destination).

---

**Summary:** Stateless components, `AppSnackBar`, `AppNavigator` + `RouteConstants` + typed args, business logic in BLoC, and shared utilities for validation and auth errors.
