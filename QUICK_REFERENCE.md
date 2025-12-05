# GetX to Provider - Quick Reference Guide

## 🚀 Quick Start

### Run the App
```bash
flutter pub get
flutter run
```

### Check Progress
See `MIGRATION_PROGRESS.md` for current status

---

## 📋 Common Patterns

### 1. Create a Provider

```dart
import 'package:flutter/foundation.dart';

class MyProvider extends ChangeNotifier {
  // Private state
  int _count = 0;
  
  // Public getter
  int get count => _count;
  
  // Methods that modify state
  void increment() {
    _count++;
    notifyListeners(); // ⚠️ Don't forget this!
  }
}
```

### 2. Register Provider in main.dart

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => MyProvider()),
  ],
  child: MyApp(),
)
```

### 3. Use Provider in UI - Consumer

```dart
Consumer<MyProvider>(
  builder: (context, myProvider, child) {
    return Text('Count: ${myProvider.count}');
  },
)
```

### 4. Use Provider in UI - Selector (Better Performance)

```dart
Selector<MyProvider, int>(
  selector: (context, provider) => provider.count,
  builder: (context, count, child) {
    return Text('Count: $count');
  },
)
```

### 5. Access Provider Without Listening

```dart
// In a button onPressed, etc.
context.read<MyProvider>().increment();

// Or
Provider.of<MyProvider>(context, listen: false).increment();
```

### 6. Access Provider With Listening

```dart
// In build method
final myProvider = context.watch<MyProvider>();
return Text('Count: ${myProvider.count}');

// Or
final myProvider = Provider.of<MyProvider>(context);
return Text('Count: ${myProvider.count}');
```

---

## 🔄 Migration Cheat Sheet

| GetX | Provider |
|------|----------|
| `extends GetxController` | `extends ChangeNotifier` |
| `var count = 0.obs;` | `int _count = 0;` + getter |
| `count.value++` | `_count++; notifyListeners();` |
| `count.value` | `count` (just use the getter) |
| `Obx(() => Widget)` | `Consumer<T>((ctx, provider, _) => Widget)` |
| `Get.put(Controller())` | Add to `MultiProvider` |
| `Get.lazyPut(() => Controller())` | Add to `MultiProvider` (lazy by default) |
| `Get.find<Controller>()` | `context.read<Provider>()` |
| `controller.method()` | `provider.method()` |
| `Get.to(() => Screen())` | `Navigator.push(...)` (keep GetX for now) |

---

## ⚠️ Common Mistakes

### 1. Forgetting notifyListeners()
```dart
// ❌ Wrong
void increment() {
  _count++;
  // UI won't update!
}

// ✅ Correct
void increment() {
  _count++;
  notifyListeners();
}
```

### 2. Using context.read() in build method
```dart
// ❌ Wrong - Won't rebuild on changes
@override
Widget build(BuildContext context) {
  final provider = context.read<MyProvider>();
  return Text('${provider.count}'); // Won't update!
}

// ✅ Correct - Use Consumer or context.watch()
@override
Widget build(BuildContext context) {
  return Consumer<MyProvider>(
    builder: (context, provider, child) {
      return Text('${provider.count}');
    },
  );
}
```

### 3. Modifying state without notifyListeners()
```dart
// ❌ Wrong
void addItem(Item item) {
  _items.add(item);
  // Forgot notifyListeners()!
}

// ✅ Correct
void addItem(Item item) {
  _items.add(item);
  notifyListeners();
}
```

### 4. Not using final for lists/maps
```dart
// ⚠️ Okay but not ideal
List<Item> _items = [];

// ✅ Better
final List<Item> _items = [];
```

---

## 🎯 Migration Workflow

### For Each Controller:

1. **Create Provider**
   ```bash
   # Create file: lib/providers/my_provider.dart
   ```

2. **Convert Controller**
   - Change `GetxController` → `ChangeNotifier`
   - Remove `.obs` from variables
   - Add `notifyListeners()` after state changes
   - Add getters for private variables

3. **Register Provider**
   ```dart
   // In main.dart MultiProvider
   ChangeNotifierProvider(create: (_) => MyProvider()),
   ```

4. **Update UI Files**
   - Replace `Get.find<Controller>()` → `context.read<Provider>()`
   - Replace `Obx(() => ...)` → `Consumer<Provider>(...)`
   - Import `package:provider/provider.dart`

5. **Test**
   ```bash
   flutter analyze
   flutter run
   # Test functionality
   ```

6. **Update Progress**
   - Mark as complete in `MIGRATION_PROGRESS.md`

---

## 🧪 Testing Checklist

After each migration:

- [ ] Code compiles without errors
- [ ] No lint warnings
- [ ] App runs without crashes
- [ ] Feature works as expected
- [ ] UI updates correctly
- [ ] No performance issues
- [ ] Dark mode works (if applicable)

---

## 📁 Project Structure

```
lib/
├── providers/              # ✅ New - All ChangeNotifier providers
│   ├── navigation_provider.dart
│   ├── cart_provider.dart
│   └── ...
├── features/
│   └── shop/
│       └── controller/     # ⏳ Old - Will be removed after migration
│           ├── cart_controller.dart
│           └── ...
├── bindings/              # ⏳ Will be removed after migration
│   └── general_bindings.dart
└── main.dart              # ✅ Updated with MultiProvider
```

---

## 🔍 Find GetX Usage

### Find all GetX controllers
```powershell
Get-ChildItem -Path lib -Recurse -Filter "*.dart" | Select-String -Pattern "GetxController"
```

### Find all .obs usage
```powershell
Get-ChildItem -Path lib -Recurse -Filter "*.dart" | Select-String -Pattern "\.obs"
```

### Find all Obx usage
```powershell
Get-ChildItem -Path lib -Recurse -Filter "*.dart" | Select-String -Pattern "Obx\("
```

### Find all Get.find usage
```powershell
Get-ChildItem -Path lib -Recurse -Filter "*.dart" | Select-String -Pattern "Get\.find"
```

### Find specific controller usage
```powershell
Get-ChildItem -Path lib -Recurse -Filter "*.dart" | Select-String -Pattern "CartController"
```

---

## 📚 Documentation Files

| File | Purpose |
|------|---------|
| `MIGRATION_PROGRESS.md` | Current status and checklist |
| `MIGRATION_SESSION_1_SUMMARY.md` | What was done in session 1 |
| `STEP_BY_STEP_MIGRATION_GUIDE.md` | Detailed migration guide |
| `MIGRATION_EXAMPLE.md` | Before/after code examples |
| `MIGRATION_VERDICT.md` | Why we're migrating |
| `GETX_TO_PROVIDER_MIGRATION_ANALYSIS.md` | Full analysis |
| `QUICK_REFERENCE.md` | This file |

---

## 🆘 Troubleshooting

### "Could not find the correct Provider"
**Problem:** Provider not registered or not in widget tree  
**Solution:** Add provider to `MultiProvider` in `main.dart`

### "The method 'notifyListeners' isn't defined"
**Problem:** Class doesn't extend `ChangeNotifier`  
**Solution:** Change `class MyProvider extends ChangeNotifier`

### UI not updating
**Problem:** Forgot to call `notifyListeners()`  
**Solution:** Add `notifyListeners()` after state changes

### "context.read() not found"
**Problem:** Provider package not imported  
**Solution:** Add `import 'package:provider/provider.dart';`

### Performance issues
**Problem:** Using `Consumer` rebuilds too much  
**Solution:** Use `Selector` for specific values

---

## 💡 Pro Tips

1. **Use Selector for performance** - Only rebuilds when specific value changes
2. **Keep providers focused** - One provider per feature/domain
3. **Use const constructors** - Better performance
4. **Test incrementally** - Don't migrate everything at once
5. **Keep GetX temporarily** - Remove only after all migrations complete
6. **Use LoggingService** - Instead of print statements
7. **Document as you go** - Update MIGRATION_PROGRESS.md

---

## 🎓 Learning Resources

- [Provider Package](https://pub.dev/packages/provider)
- [Provider Documentation](https://pub.dev/documentation/provider/latest/)
- [Flutter State Management](https://docs.flutter.dev/development/data-and-backend/state-mgmt/simple)
- [Provider Examples](https://github.com/rrousselGit/provider/tree/master/example)

---

## ✅ Current Status

**Completed:** 2/15 controllers (13%)  
**Next:** Test current migrations, then migrate FavoriteController

See `MIGRATION_PROGRESS.md` for detailed status.

---

**Last Updated:** December 5, 2025
