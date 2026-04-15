import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/credit_provider.dart';

class CreditScreen extends StatefulWidget {
  const CreditScreen({super.key});

  @override
  State<CreditScreen> createState() => _CreditScreenState();
}

class _CreditScreenState extends State<CreditScreen> {
  final TextEditingController userIdController = TextEditingController();
  final TextEditingController creditController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CreditProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("User Credits")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: userIdController,
              decoration: const InputDecoration(
                hintText: "Enter User ID",
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                provider.fetchCredits(userIdController.text);
              },
              child: const Text("Get Credits"),
            ),

            const SizedBox(height: 20),

            if (provider.creditModel != null)
              Text(
                "Credits: ${provider.creditModel!.credits}",
                style: const TextStyle(fontSize: 20),
              ),

            const SizedBox(height: 20),

            TextField(
              controller: creditController,
              decoration: const InputDecoration(
                hintText: "Enter Credits to Deduct",
              ),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                provider.useCredits(
                  userIdController.text,
                  int.parse(creditController.text),
                );
              },
              child: const Text("Use Credits"),
            ),

            const SizedBox(height: 20),

            if (provider.message.isNotEmpty)
              Text(
                provider.message,
                style: const TextStyle(color: Colors.red),
              ),

            if (provider.isLoading)
              const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}