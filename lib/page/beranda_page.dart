import 'package:flutter/material.dart';
import 'package:cherry_toast/cherry_toast.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Beranda"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 🔔 BUTTON TOAST
            ElevatedButton(
              onPressed: () {
                CherryToast.success(
                  title: const Text("Berhasil"),
                  description: const Text("Data berhasil disimpan"),
                ).show(context);
              },
              child: const Text("Tampilkan Toast"),
            ),

            const SizedBox(height: 20),

            // ⚠️ BUTTON ALERT DIALOG
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Peringatan"),
                    content: const Text("Apakah kamu yakin?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Batal"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Tampilkan Alert"),
            ),
          ],
        ),
      ),
    );
  }
}