import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/features/authentication/personalisation/screens/address/widget/u_single_address.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../utils/constants/colors.dart';
import 'add_new_address.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: ()=> Get.to(()=> AddNewAddress()),
      child: Icon(Icons.add, color: UColors.white),
      ),
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Address', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(24),
        child: Column(
          children: [
            USingleAddress(selectedAddress: true),
            USingleAddress(selectedAddress: false),
          ],
        ),),
      ),
      
    );
  }
}
