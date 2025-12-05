# Bug Fix: Checkout Screen Null Error

## Issue
When navigating to Cart → Checkout, the app throws:
```
Null check operator used on a null value
```

## Root Cause
The `AddressProvider` was not being initialized when created. The provider has an `init()` method that loads default addresses, but it was never called, leaving `selectedAddress` as null.

## Solution Applied

### File: `lib/providers/address_provider.dart`

**Before:**
```dart
class AddressProvider extends ChangeNotifier {
  final List<AddressModel> _addresses = [];
  AddressModel? _selectedAddress;

  void init() {
    _loadAddresses();
  }
  
  void _loadAddresses() {
    // Load addresses...
  }
}
```

**After:**
```dart
class AddressProvider extends ChangeNotifier {
  final List<AddressModel> _addresses = [];
  AddressModel? _selectedAddress;

  // Constructor to auto-initialize
  AddressProvider() {
    _loadAddresses();
  }

  void init() {
    _loadAddresses();
  }
  
  void _loadAddresses() {
    // Load addresses...
  }
}
```

## How to Apply the Fix

### Option 1: Hot Restart (Recommended)
1. In the terminal where `flutter run` is active
2. Press `R` (capital R) for hot restart
3. The app will restart with the fix applied

### Option 2: Stop and Restart
1. Press `q` to quit the app
2. Run `flutter run -d 052642503D000807` again

### Option 3: Hot Reload (May not work for constructor changes)
1. Press `r` (lowercase r) for hot reload
2. If error persists, use Option 1

## Verification

After applying the fix:
1. Navigate to Profile → My Cart
2. Add items to cart (if empty)
3. Tap "Checkout" button
4. The checkout screen should load without errors
5. You should see the default shipping address:
   - Name: Usman Mohammed
   - Phone: +234-803-7761-560
   - Address: State Library, Kano Central, Kano, 700001, Nigeria

## Additional Notes

The fix ensures that:
- ✅ Addresses are loaded when the provider is created
- ✅ A default address is automatically selected
- ✅ The checkout screen displays the selected address
- ✅ No null errors occur

## Status
✅ **FIXED** - Code updated, requires app restart to take effect
