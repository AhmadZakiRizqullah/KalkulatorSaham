import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'utils/storage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final modalController = TextEditingController();
  final buyController = TextEditingController();
  final sellController = TextEditingController();

  double risk = 0;
  double nilaiSahamDibeli = 0;
  double jumlahSaham = 0;
  int jumlahLot = 0;
  bool hasCalculated = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadModal();
  }

  Future<void> _loadModal() async {
    final modal = await Storage.getModal();
    modalController.text = modal.toStringAsFixed(0);
  }

  String _formatNumber(String value) {
    if (value.isEmpty) return '';
    final number = double.tryParse(value.replaceAll(',', ''));
    if (number == null) return value;
    return number.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match match) => '${match[1]},',
    );
  }

  void _formatInput(TextEditingController controller) {
    final text = controller.text;
    final formatted = _formatNumber(text);
    if (formatted != text) {
      controller.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  void hitung() async {
    final modal = double.tryParse(modalController.text.replaceAll(',', '')) ?? 0;
    final buy = double.tryParse(buyController.text.replaceAll(',', '')) ?? 0;
    final sell = double.tryParse(sellController.text.replaceAll(',', '')) ?? 0;

    if (modal <= 0 || buy <= 0) {
      _showErrorSnackBar('Modal dan harga beli harus diisi dengan nilai yang valid');
      return;
    }

    setState(() {
      isLoading = true;
    });

    // Simulasi loading untuk UX yang lebih baik
    await Future.delayed(const Duration(milliseconds: 500));

    if (modal > 0 && buy > 0) {
      final riskValue = modal * 0.005;
      
      double nilaiSahamDibeliValue = 0;
      if (buy != sell && sell > 0) {
        nilaiSahamDibeliValue = (buy / (buy - sell)) * modal * 0.005;
      } else {
        nilaiSahamDibeliValue = riskValue;
      }
      
      final jumlahSahamValue = (nilaiSahamDibeliValue / buy);
      final jumlahlotValue = jumlahSahamValue / 100 ;
      final lot = jumlahlotValue.toInt();

      setState(() {
        risk = riskValue;
        nilaiSahamDibeli = nilaiSahamDibeliValue;
        jumlahSaham = jumlahSahamValue;
        jumlahLot = lot;
        hasCalculated = true;
        isLoading = false;
      });

      Storage.saveModal(modal);
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFFEF4444),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  void dispose() {
    modalController.dispose();
    buyController.dispose();
    sellController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.jpg',
              width: 32,
              height: 32,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 12),
            const Text(
              'Kalkulator Saham',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 20,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              modalController.clear();
              buyController.clear();
              sellController.clear();
              setState(() {
                hasCalculated = false;
              });
            },
            icon: const Icon(Icons.refresh, color: Color(0xFF6B7280)),
            tooltip: 'Reset',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              
              // Header Section
              const Text(
                'Hitung Risiko Investasi',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Masukkan data untuk menghitung risiko dan jumlah saham yang optimal',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 32),

              // Input Section
              Column(
                children: [
                  _buildInputField(
                    controller: modalController,
                    label: 'Modal (Rp)',
                    hint: 'Contoh: 10,000,000',
                    icon: Icons.account_balance_wallet,
                    onChanged: (value) => _formatInput(modalController),
                  ),
                  const SizedBox(height: 16),
                  _buildInputField(
                    controller: buyController,
                    label: 'Harga Beli (Rp)',
                    hint: 'Contoh: 1,000',
                    icon: Icons.trending_up,
                    onChanged: (value) => _formatInput(buyController),
                  ),
                  const SizedBox(height: 16),
                  _buildInputField(
                    controller: sellController,
                    label: 'Stop Loss (Rp)',
                    hint: 'Contoh: 1,200',
                    icon: Icons.trending_down,
                    onChanged: (value) => _formatInput(sellController),
                  ),
                  const SizedBox(height: 32),
                  
                  // Calculate Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : hitung,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              'Hitung',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Results Section
              if (hasCalculated) _buildResultsCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool isOptional = false,
    Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: const Color(0xFF6B7280)),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF374151),
              ),
            ),
            if (isOptional) ...[
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Opsional',
                  style: TextStyle(
                    fontSize: 10,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
          ),
        ),
      ],
    );
  }

  Widget _buildResultsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2563EB).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.analytics,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Hasil Perhitungan',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildResultItem('Risiko Per Transaksi', _formatNumber(risk.toStringAsFixed(0)), Icons.warning),
          const SizedBox(height: 16),
          _buildResultItem('Nilai Saham Dibeli', _formatNumber(nilaiSahamDibeli.toStringAsFixed(0)), Icons.trending_up),
          const SizedBox(height: 16),
          _buildResultItem('Jumlah Saham Dibeli', '${jumlahSaham.toStringAsFixed(0)} lembar', Icons.stacked_line_chart),
          const SizedBox(height: 16),
          _buildResultItem('Jumlah Lot Dibeli', '$jumlahLot lot', Icons.inventory),
        ],
      ),
    );
  }

  Widget _buildResultItem(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.white.withValues(alpha: 0.8), size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
