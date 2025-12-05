import 'package:flutter/foundation.dart';
import '../features/authentication/personalisation/models/address_model.dart';

class AddressProvider extends ChangeNotifier {
  final List<AddressModel> _addresses = [];
  AddressModel? _selectedAddress;

  List<AddressModel> get addresses => List.unmodifiable(_addresses);
  AddressModel? get selectedAddress => _selectedAddress;

  // Constructor to auto-initialize
  AddressProvider() {
    _loadAddresses();
  }

  void init() {
    _loadAddresses();
  }

  void _loadAddresses() {
    _addresses.addAll([
      AddressModel(
        id: '1',
        name: 'Usman Mohammed',
        phoneNumber: '+234-803-7761-560',
        street: 'State Library',
        city: 'Kano Central',
        state: 'Kano',
        postalCode: '700001',
        country: 'Nigeria',
        isDefault: true,
      ),
      AddressModel(
        id: '2',
        name: 'Aisha Abdullahi',
        phoneNumber: '+234-906-1234-567',
        street: 'Gidan Rumfa',
        city: 'Kano Municipal',
        state: 'Kano',
        postalCode: '700002',
        country: 'Nigeria',
        isDefault: false,
      ),
    ]);

    _selectedAddress = _addresses.firstWhere((address) => address.isDefault);
    notifyListeners();
  }

  void addAddress(AddressModel newAddress) {
    _addresses.add(newAddress);
    if (newAddress.isDefault) {
      for (int i = 0; i < _addresses.length; i++) {
        if (_addresses[i].id != newAddress.id) {
          _addresses[i] = AddressModel(
            id: _addresses[i].id,
            name: _addresses[i].name,
            phoneNumber: _addresses[i].phoneNumber,
            street: _addresses[i].street,
            city: _addresses[i].city,
            state: _addresses[i].state,
            postalCode: _addresses[i].postalCode,
            country: _addresses[i].country,
            isDefault: false,
          );
        }
      }
    }
    notifyListeners();
  }

  void updateAddress(String addressId, AddressModel updatedAddress) {
    final index = _addresses.indexWhere((address) => address.id == addressId);
    if (index != -1) {
      _addresses[index] = updatedAddress;
      if (updatedAddress.isDefault) {
        for (int i = 0; i < _addresses.length; i++) {
          if (i != index) {
            _addresses[i] = AddressModel(
              id: _addresses[i].id,
              name: _addresses[i].name,
              phoneNumber: _addresses[i].phoneNumber,
              street: _addresses[i].street,
              city: _addresses[i].city,
              state: _addresses[i].state,
              postalCode: _addresses[i].postalCode,
              country: _addresses[i].country,
              isDefault: false,
            );
          }
        }
      }
      notifyListeners();
    }
  }

  void deleteAddress(String addressId) {
    _addresses.removeWhere((address) => address.id == addressId);
    if (_selectedAddress?.id == addressId) {
      _selectedAddress = _addresses.isNotEmpty ? _addresses.first : null;
    }
    notifyListeners();
  }

  void selectAddress(AddressModel address) {
    _selectedAddress = address;
    notifyListeners();
  }

  AddressModel? getDefaultAddress() {
    try {
      return _addresses.firstWhere((address) => address.isDefault);
    } catch (e) {
      return _addresses.isNotEmpty ? _addresses.first : null;
    }
  }

  void setDefaultAddress(String addressId) {
    for (int i = 0; i < _addresses.length; i++) {
      _addresses[i] = AddressModel(
        id: _addresses[i].id,
        name: _addresses[i].name,
        phoneNumber: _addresses[i].phoneNumber,
        street: _addresses[i].street,
        city: _addresses[i].city,
        state: _addresses[i].state,
        postalCode: _addresses[i].postalCode,
        country: _addresses[i].country,
        isDefault: _addresses[i].id == addressId,
      );
    }

    _selectedAddress = _addresses.firstWhere(
      (address) => address.id == addressId,
    );
    notifyListeners();
  }
}
