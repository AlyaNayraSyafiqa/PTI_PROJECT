import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/auth_provider.dart';
import '../../providers/transaction_provider.dart';
import '../../models/transaction_model.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  final _transactionIdController = TextEditingController();
  bool _isProcessing = false;

  @override
  void dispose() {
    _transactionIdController.dispose();
    super.dispose();
  }

  Future<void> _processTransaction(String transactionId) async {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
    });

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final transactionProvider =
        Provider.of<TransactionProvider>(context, listen: false);
    final user = authProvider.currentUser!;

    // Cari transaksi berdasarkan ID
    final transaction = transactionProvider.transactions
        .firstWhere((t) => t.id == transactionId, orElse: () {
      throw Exception('Transaksi tidak ditemukan');
    });

    if (transaction.status != TransactionStatus.pending) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Transaksi sudah diproses'),
            backgroundColor: Colors.orange,
          ),
        );
      }
      setState(() {
        _isProcessing = false;
      });
      return;
    }

    // Cek saldo
    if (!user.isWalletActivated || user.balance < transaction.totalAmount) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Saldo tidak cukup. Silakan top up terlebih dahulu.'),
            backgroundColor: Colors.red,
          ),
        );
      }
      setState(() {
        _isProcessing = false;
      });
      return;
    }

    // Konfirmasi pembayaran
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => _buildConfirmationDialog(transaction),
    );

    if (confirmed == true && mounted) {
      try {
        // Update transaksi
        await transactionProvider.completeTransaction(
          transactionId,
          user.id,
          user.name,
          user.balance,
        );

        // Update saldo buyer (kurangi)
        await authProvider.updateBalance(-transaction.totalAmount);

        // Update stats seller (akan dilakukan di backend dalam produksi)
        // Untuk demo, kita skip update stats seller

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Pembayaran berhasil!'),
              backgroundColor: Colors.green,
            ),
          );

          Navigator.of(context).pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }

    setState(() {
      _isProcessing = false;
    });
  }

  Widget _buildConfirmationDialog(TransactionModel transaction) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return AlertDialog(
      title: const Text('Konfirmasi Pembayaran'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Penjual: ${transaction.sellerName}'),
          Text('Total Berat: ${transaction.totalWeight.toStringAsFixed(2)} kg'),
          Text('Total Poin: ${transaction.totalPoints} poin'),
          const SizedBox(height: 8),
          Text(
            'Total: ${currencyFormatter.format(transaction.totalAmount)}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green.shade600,
            foregroundColor: Colors.white,
          ),
          child: const Text('Bayar'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan QR Code'),
        backgroundColor: Colors.green.shade600,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.qr_code_scanner,
              size: 100,
              color: Colors.grey,
            ),
            const SizedBox(height: 24),
            const Text(
              'Masukkan ID Transaksi',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Atau scan QR Code dari penjual',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _transactionIdController,
              decoration: const InputDecoration(
                labelText: 'ID Transaksi',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
                hintText: 'Masukkan ID transaksi',
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _isProcessing
                    ? null
                    : () {
                        if (_transactionIdController.text.isNotEmpty) {
                          _processTransaction(_transactionIdController.text);
                        }
                      },
                icon: _isProcessing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.payment),
                label: Text(_isProcessing ? 'Memproses...' : 'Bayar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Note: Fitur scan QR dengan kamera akan tersedia di versi selanjutnya',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
