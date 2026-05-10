import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Privacy Policy".tr), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Privacy Policy Title
              Text(
                "Privacy Policy".tr,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Last Updated
              Text(
                "Last Updated: August 2025".tr,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Introduction
              Text("privacy_intro".tr, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 20),

              // Data Collection
              Text(
                "Data Collection".tr,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "privacy_data_collection".tr,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              // Data Storage
              Text(
                "Data Storage".tr,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "privacy_data_storage".tr,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              // Data Usage
              Text(
                "Data Usage".tr,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "privacy_data_usage".tr,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              // Third-Party Services
              Text(
                "Third-Party Services".tr,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "privacy_third_party".tr,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              // Your Rights
              Text(
                "Your Rights".tr,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "privacy_your_rights".tr,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              // Contact Information
              Text(
                "Contact Information".tr,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text("privacy_contact".tr, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
