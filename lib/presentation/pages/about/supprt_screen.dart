import 'package:flutter/material.dart';

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';


class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Support"),
        leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.arrow_back_ios, size: 20)
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// ======================== Support Email Field ========================
              CustomTextField(
                title: "Support",
                hintText: "support.info@gmail.com",
                readOnly: true,
                // Using the outlined mail icon as seen in the screenshot
                prefixIcon: const Icon(
                  Icons.mail_outline_rounded,
                  color: Colors.black,
                  size: 22,
                ),
                // Overriding border color to match the screenshot's darker outline
                borderColor: Colors.black,
              ),

            ],
          ),
        ),
      ),
    );
  }
}