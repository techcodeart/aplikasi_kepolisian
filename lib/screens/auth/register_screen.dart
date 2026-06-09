import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../providers/auth_provider.dart';
import '../home/home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _nikCtrl = TextEditingController();
  final _nrpCtrl = TextEditingController();
  final _satuanCtrl = TextEditingController();

  String _role = 'masyarakat';
  String? _selectedPangkat;
  bool _obscurePassword = true;
  int _currentStep = 0;

  @override
  void dispose() {
    for (final c in [
      _namaCtrl, _emailCtrl, _passwordCtrl,
      _phoneCtrl, _nikCtrl, _nrpCtrl, _satuanCtrl
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final success = await auth.register(
      nama: _namaCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
      phone: _phoneCtrl.text.trim(),
      nik: _nikCtrl.text.trim(),
      role: _role,
      nrp: _role == 'polisi' ? _nrpCtrl.text.trim() : null,
      pangkat: _role == 'polisi' ? _selectedPangkat : null,
      satuan: _role == 'polisi' ? _satuanCtrl.text.trim() : null,
    );
    if (!mounted) return;
    if (success) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (_) => false,
      );
    } else {
      Helpers.showSnackBar(context, auth.error ?? 'Registrasi gagal',
          isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AuthProvider>().isLoading;
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: Form(
        key: _formKey,
        child: Stepper(
          currentStep: _currentStep,
          onStepContinue: () {
            if (_currentStep < 2) {
              setState(() => _currentStep++);
            } else {
              _register();
            }
          },
          onStepCancel: () {
            if (_currentStep > 0) setState(() => _currentStep--);
          },
          controlsBuilder: (context, details) {
            return Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isLoading ? null : details.onStepContinue,
                      child: isLoading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2))
                          : Text(
                              _currentStep < 2 ? 'Lanjut' : 'Daftar'),
                    ),
                  ),
                  if (_currentStep > 0) ...[
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: details.onStepCancel,
                      child: const Text('Kembali'),
                    ),
                  ],
                ],
              ),
            );
          },
          steps: [
            Step(
              title: const Text('Data Pribadi'),
              isActive: _currentStep >= 0,
              state: _currentStep > 0
                  ? StepState.complete
                  : StepState.indexed,
              content: _buildStep1(),
            ),
            Step(
              title: const Text('Akun'),
              isActive: _currentStep >= 1,
              state: _currentStep > 1
                  ? StepState.complete
                  : StepState.indexed,
              content: _buildStep2(),
            ),
            Step(
              title: const Text('Peran'),
              isActive: _currentStep >= 2,
              content: _buildStep3(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep1() {
    return Column(
      children: [
        TextFormField(
          controller: _namaCtrl,
          decoration: const InputDecoration(
            labelText: AppStrings.name,
            prefixIcon: Icon(Icons.person_outline),
          ),
          validator: (v) =>
              v == null || v.isEmpty ? AppStrings.errorRequired : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _nikCtrl,
          keyboardType: TextInputType.number,
          maxLength: 16,
          decoration: const InputDecoration(
            labelText: AppStrings.nik,
            prefixIcon: Icon(Icons.badge_outlined),
            counterText: '',
          ),
          validator: (v) {
            if (v == null || v.isEmpty) return AppStrings.errorRequired;
            if (v.length != 16) return 'NIK harus 16 digit';
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _phoneCtrl,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: AppStrings.phone,
            prefixIcon: Icon(Icons.phone_outlined),
            prefixText: '+62 ',
          ),
          validator: (v) =>
              v == null || v.isEmpty ? AppStrings.errorRequired : null,
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      children: [
        TextFormField(
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: AppStrings.email,
            prefixIcon: Icon(Icons.email_outlined),
          ),
          validator: (v) {
            if (v == null || v.isEmpty) return AppStrings.errorRequired;
            if (!v.contains('@')) return AppStrings.errorEmailFormat;
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _passwordCtrl,
          obscureText: _obscurePassword,
          decoration: InputDecoration(
            labelText: AppStrings.password,
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(_obscurePassword
                  ? Icons.visibility_off
                  : Icons.visibility),
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
          validator: (v) {
            if (v == null || v.isEmpty) return AppStrings.errorRequired;
            if (v.length < 6) return AppStrings.errorPasswordLength;
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pilih peran Anda',
          style: TextStyle(
              fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 12),
        _RoleCard(
          value: 'masyarakat',
          groupValue: _role,
          icon: Icons.people_rounded,
          label: 'Masyarakat',
          description: 'Laporkan kejadian dan pantau status laporan',
          onChanged: (v) => setState(() => _role = v!),
        ),
        const SizedBox(height: 8),
        _RoleCard(
          value: 'polisi',
          groupValue: _role,
          icon: Icons.local_police_rounded,
          label: 'Anggota Polisi',
          description: 'Kelola laporan, kasus, dan data personel',
          onChanged: (v) => setState(() => _role = v!),
        ),
        if (_role == 'polisi') ...[
          const SizedBox(height: 16),
          TextFormField(
            controller: _nrpCtrl,
            decoration: const InputDecoration(
              labelText: 'NRP (Nomor Registrasi Polisi)',
              prefixIcon: Icon(Icons.numbers),
            ),
            validator: (v) => _role == 'polisi' && (v == null || v.isEmpty)
                ? AppStrings.errorRequired
                : null,
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _selectedPangkat,
            decoration: const InputDecoration(
              labelText: 'Pangkat',
              prefixIcon: Icon(Icons.military_tech_outlined),
            ),
            items: AppStrings.pangkatList
                .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                .toList(),
            onChanged: (v) => setState(() => _selectedPangkat = v),
            validator: (v) => _role == 'polisi' && v == null
                ? AppStrings.errorRequired
                : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _satuanCtrl,
            decoration: const InputDecoration(
              labelText: 'Satuan Kerja',
              prefixIcon: Icon(Icons.business_outlined),
            ),
            validator: (v) => _role == 'polisi' && (v == null || v.isEmpty)
                ? AppStrings.errorRequired
                : null,
          ),
        ],
      ],
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String value;
  final String groupValue;
  final IconData icon;
  final String label;
  final String description;
  final ValueChanged<String?> onChanged;

  const _RoleCard({
    required this.value,
    required this.groupValue,
    required this.icon,
    required this.label,
    required this.description,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final selected = value == groupValue;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.07)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.inputBorder,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.primary.withValues(alpha: 0.12)
                    : AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(icon,
                  color: selected ? AppColors.primary : AppColors.textSecondary,
                  size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: selected
                              ? AppColors.primary
                              : AppColors.textPrimary)),
                  Text(description,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.inputBorder,
                  width: 2,
                ),
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
