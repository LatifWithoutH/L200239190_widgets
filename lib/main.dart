import 'package:flutter/material.dart';

// ============================================================
// 1. Buat project Flutter baru dengan nama <nim>_widgets
//    (Ganti <nim> dengan NIM kamu saat create project)
//    Contoh: flutter create 12345678_widgets
// ============================================================

void main() {
  runApp(const WorkshopApp());
}

class WorkshopApp extends StatelessWidget {
  const WorkshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workshop Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const RegistrationPage(),
    );
  }
}

// ============================================================
// HALAMAN UTAMA
// ============================================================
class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ Requirement 2: AppBar lengkap (leading, title, 2 actions)
      appBar: const WorkshopAppBar(),
      
      // ✅ Requirement 7 (Bonus): PopupMenuButton
      floatingActionButton: PopupMenuButton<String>(
        tooltip: 'Opsi Lainnya',
        onSelected: (value) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Menu dipilih: $value')),
          );
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
          const PopupMenuItem<String>(value: 'Bantuan', child: Row(children: [Icon(Icons.help), SizedBox(width: 8), Text('Bantuan')])),
          const PopupMenuItem<String>(value: 'Tentang', child: Row(children: [Icon(Icons.info), SizedBox(width: 8), Text('Tentang Kami')])),
          const PopupMenuItem<String>(value: 'Kontak', child: Row(children: [Icon(Icons.email), SizedBox(width: 8), Text('Hubungi Admin')])),
          const PopupMenuItem<String>(value: 'Keluar', child: Row(children: [Icon(Icons.logout, color: Colors.red), SizedBox(width: 8), Text('Keluar', style: TextStyle(color: Colors.red))])),
        ],
      ),

      body: Container(
        color: Colors.grey[100],
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- SECTION 1: INFO EVENT ---
              const Text('Informasi Workshop', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              // ✅ Requirement 3 & 4: Container + RichText
              const InfoCard(),

              const SizedBox(height: 24),

              // --- SECTION 2: PILIHAN PAKET ---
              const Text('Pilihan Paket', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              // ✅ Requirement 6: Deteksi Orientasi
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: const OrientationGrid(),
              ),

              const SizedBox(height: 24),

              // --- SECTION 3: FORM REGISTRASI ---
              const Text('Formulir Pendaftaran', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              // ✅ Requirement 5: Form + 3 TextFormField + Validasi
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 3, offset: const Offset(0, 1))],
                ),
                child: const RegistrationForm(),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// WIDGET: APP BAR (Requirement 2)
// ============================================================
class WorkshopAppBar extends StatelessWidget implements PreferredSizeWidget {
  const WorkshopAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      leading: IconButton(icon: const Icon(Icons.menu), onPressed: () => debugPrint('Menu drawer')),
      title: const Text('Workshop Flutter'),
      actions: [
        IconButton(icon: const Icon(Icons.search), onPressed: () => debugPrint('Search')),
        IconButton(icon: const Icon(Icons.notifications), onPressed: () => debugPrint('Notifikasi')),
      ],
    );
  }
}

// ============================================================
// WIDGET: INFO CARD (Requirement 3 & 4)
// ============================================================
// ============================================================
// WIDGET: INFO CARD (Requirement 3 & 4)
// ============================================================
class InfoCard extends StatelessWidget {
  const InfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      // ️ HAPUS 'const' di Column agar tidak memaksa children jadi const
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Promo Spesial',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple),
          ),
          const SizedBox(height: 8),
          
          // ⚠️ HAPUS 'const' di RichText supaya aman dari error compiler
          RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 14, color: Colors.black87),
              children: [
                const TextSpan(text: 'Diskon '),
                TextSpan(text: '50% ', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                const TextSpan(text: 'untuk '),
                TextSpan(text: 'Early Bird ', style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.green)),
                TextSpan(text: 'hari ini!', style: const TextStyle(decoration: TextDecoration.underline)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// WIDGET: ORIENTATION GRID (Requirement 6)
// ============================================================
class OrientationGrid extends StatelessWidget {
  const OrientationGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        // ✅ Requirement 6: portrait 2 kolom, landscape 4 kolom
        final crossAxisCount = orientation == Orientation.portrait ? 2 : 4;
        
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: 8,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.primaries[index % Colors.primaries.length],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  'Paket ${index + 1}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ============================================================
// WIDGET: REGISTRATION FORM (Requirement 5)
// ============================================================
class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  // Validasi Name
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) return 'Nama wajib diisi';
    if (value.length < 3) return 'Nama minimal 3 karakter';
    return null;
  }

  // Validasi Email
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email wajib diisi';
    if (!value.contains('@') || !value.contains('.')) return 'Format email tidak valid';
    return null;
  }

  // Validasi Phone
  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'No. HP wajib diisi';
    if (!RegExp(r'^[0-9]{10,13}$').hasMatch(value)) return 'No. HP 10-13 digit';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // ✅ Requirement 5: TextFormField 1
          TextFormField(
            controller: _nameCtrl,
            decoration: const InputDecoration(labelText: 'Nama Lengkap', prefixIcon: Icon(Icons.person), border: OutlineInputBorder()),
            validator: _validateName,
          ),
          const SizedBox(height: 12),
          // ✅ Requirement 5: TextFormField 2
          TextFormField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email), border: OutlineInputBorder()),
            validator: _validateEmail,
          ),
          const SizedBox(height: 12),
          // ✅ Requirement 5: TextFormField 3
          TextFormField(
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'No. HP', prefixIcon: Icon(Icons.phone_android), border: OutlineInputBorder()),
            validator: _validatePhone,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pendaftaran berhasil!'), backgroundColor: Colors.green),
                  );
                }
              },
              child: const Text('Daftar Sekarang', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}
