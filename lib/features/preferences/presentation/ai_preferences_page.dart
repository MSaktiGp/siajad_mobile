import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/validator.dart';
import 'package:siajad_mobile/widgets/custom_attachment_field.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_checkbox_list.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class AiPreferencesPage extends StatefulWidget {
  const AiPreferencesPage({super.key});

  @override
  State<AiPreferencesPage> createState() => _AiPreferencesPageState();
}

class _AiPreferencesPageState extends State<AiPreferencesPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _targetGpaController = TextEditingController();
  Map<String, bool> _mainGoal = DbHelper.generateMainGoals()
      .map((e) => e)
      .fold<Map<String, bool>>(
    {},
        (previousValue, element) {
      previousValue[element] = false;
      return previousValue;
    },
  );
  Map<String, bool> _desiredAi = DbHelper.generateAIStyles()
      .map((e) => e)
      .fold<Map<String, bool>>(
    {},
        (previousValue, element) {
      previousValue[element] = false;
      return previousValue;
    },
  );
  late final AuthCubit _cubit = context.read<AuthCubit>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = _cubit.state.user.maybeMap(
        orElse: () => null,
        data: (s) => s.data,
      );
      if (user != null) {
        final detail = user.detail;
        _targetGpaController.text = detail?.targetGPA.toString() ?? '';
        if (detail != null) {
          for (final data in detail.mainGoals) {
            if (_mainGoal.containsKey(data)) {
              _mainGoal[data] = true;
            }
          }
          for (final data in detail.desiredAIStyles) {
            if (_desiredAi.containsKey(data)) {
              _desiredAi[data] = true;
            }
          }
        }
        if (mounted) {
          setState(() {

          });
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // Mengakses status pengguna
    // final isPro = context.watch<UserStatusCubit>().isPro; 
    
    // Untuk contoh ini, kita hardcode false agar terlihat efek 'terkunci'
    final isPro = false; 

    return Scaffold(
      appBar: AppBar(title: const Text('Preferensi Asisten AI')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Pilih Gaya Asisten Anda',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          
          // Gaya Standar (Selalu Terbuka)
          _buildOptionTile(
            title: 'Profesional (Standar)',
            subtitle: 'Gaya bicara formal dan efisien.',
            isSelected: true,
            isLocked: false,
            onTap: () {},
          ),
          
          // Gaya Santai (Terkunci untuk Free User)
          _buildOptionTile(
            title: 'Santai & Bersahabat',
            subtitle: 'Seperti teman belajar yang asik.',
            isSelected: false,
            isLocked: !isPro,
            onTap: () => _handleProFeatureTap(context, isPro),
          ),
          
          // Gaya Galak (Terkunci untuk Free User)
          _buildOptionTile(
            title: 'Tegas & Galak',
            subtitle: 'Cocok buat yang suka menunda-nunda!',
            isSelected: false,
            isLocked: !isPro,
            onTap: () => _handleProFeatureTap(context, isPro),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTile({
    required String title,
    required String subtitle,
    required bool isSelected,
    required bool isLocked,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        leading: Icon(
          isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
          color: isSelected ? Colors.blue : Colors.grey,
        ),
        trailing: isLocked
            ? const Icon(Icons.lock, color: Colors.orange) // Ikon gembok
            : null,
        onTap: onTap,
        enabled: !isLocked || isLocked, // Tetap enable agar bisa di-tap untuk show dialog
      ),
    );
  }

  void _handleProFeatureTap(BuildContext context, bool isPro) {
    if (!isPro) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Fitur Premium'),
          content: const Text(
            'Gaya asisten ini hanya tersedia untuk pengguna SIAJAD PRO. '
            'Upgrade sekarang untuk pengalaman yang lebih personal!',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Nanti Saja'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Arahkan ke halaman pembayaran
                // Navigator.pushNamed(context, '/payment');
              },
              child: const Text('Upgrade ke PRO'),
            ),
          ],
        ),
      );
    } else {
      // Logika memilih opsi
    }
  }
}
