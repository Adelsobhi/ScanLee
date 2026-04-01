import 'package:flutter/material.dart';
import 'package:scanlee/screens/qr/generate_qr_screen.dart';
import 'package:scanlee/screens/qr/scan_qr_screen.dart';
import 'barcode/generate_barcode_screen.dart';
import 'barcode/scan_barcode_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ScanLee"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset('assets/images/logo.png', width: 150, height: 150),
            const SizedBox(height: 20),
            const Text(
              "Choose an option",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                children: [

                  _buildCard(
                    context,
                    "Generate QR",
                    Icons.qr_code,
                     GenerateQrScreen(),
                  ),

                  _buildCard(
                    context,
                    "Generate Barcode",
                    Icons.barcode_reader,
                     GenerateBarcodeScreen(),
                  ),

                  _buildCard(
                    context,
                    "Scan QR",
                    Icons.qr_code_scanner,
                     ScanQrScreen(),
                  ),

                  _buildCard(
                    context,
                    "Scan Barcode",
                    Icons.document_scanner,
                     ScanBarcodeScreen(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
      BuildContext context,
      String title,
      IconData icon,
      Widget screen,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
              ),
            )
          ],
        ),
      ),
    );
  }
}