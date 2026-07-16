import 'package:flutter/material.dart';

import '../services/transaction_service.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() =>
      _AddTransactionScreenState();
}

class _AddTransactionScreenState
    extends State<AddTransactionScreen> {

  final TextEditingController noteController =
      TextEditingController();

  final TextEditingController amountController =
      TextEditingController();

  bool isLoading = false;

  Future<void> saveTransaction() async {

    setState(() {
      isLoading = true;
    });

    final success =
        await TransactionService.addTransaction(

      userId: 7,
      categoryId: 1,
      amount: int.parse(
        amountController.text,
      ),
      note: noteController.text,
    );

    setState(() {
      isLoading = false;
    });

    if (success) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Transaksi berhasil ditambahkan",
          ),
        ),
      );

      Navigator.pop(context);

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Gagal menambahkan transaksi",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Tambah Transaksi",
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(24),

        child: Column(

          children: [

            TextField(

              controller: noteController,

              decoration: InputDecoration(

                hintText: "Catatan",

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(

              controller: amountController,

              keyboardType: TextInputType.number,

              decoration: InputDecoration(

                hintText: "Nominal",

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                onPressed:
                    isLoading ? null : saveTransaction,

                child: isLoading

                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )

                    : const Text(
                        "Simpan",
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}