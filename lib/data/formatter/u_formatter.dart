import 'package:intl/intl.dart';

class UFormatter{
  static String formatDate(DateTime? date){
    date ??= DateTime.now();
    return DateFormat("dd-MMM-yy").format(date);
  }

  static String formatCurrency(double amount){
    return NumberFormat.currency(locale: 'en_US', symbol: "\$").format(amount);
  }

  static String formatPhoneNumber(String phoneNumber){
    // -- Assuming a 10-digit US phone number format : (123) 456-7890
    if(phoneNumber.length == 10){
      return "(${phoneNumber.substring(0, 3)})${phoneNumber.substring(3, 6)} ${phoneNumber.substring(6)}";
    }else if(phoneNumber.length == 11){
      return "(${phoneNumber.substring(0, 4)})${phoneNumber.substring(4, 7)} ${phoneNumber.substring(7)}";
    }
    // Add more custom phone number formatting logic 4 d/f format
    return phoneNumber;
  }

  static String internationalFormatPhoneNumber(String phoneNumber){
    // Remove any non-digit characters from the phone number
var digitsOnly = phoneNumber.replaceAll(RegExp(r'\n'), '');

//-- extract the country code from the digitsOnly
  String countryCode = '+${digitsOnly.substring(0, 2)}';
  digitsOnly = digitsOnly.substring(2);
  return  phoneNumber;
  }
}