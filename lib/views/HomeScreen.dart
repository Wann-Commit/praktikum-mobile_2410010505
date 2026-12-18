import 'package:flutter/material.dart';

import 'mahasiswa_view.dart';
import 'matakuliah_views.dart';
import 'jadwal_view.dart';

const _ink = Color(0xFF1B1F24);
const _muted = Color(0xFF6B7280);
const _paper = Color(0xFFF6F5F1);
const _line = Color(0xFFE2E0D8);
const _accent = Color(0xFF0E5A57);

const String kLogoUrl =
    'https://upload.wikimedia.org/wikipedia/id/6/62/Logo-uniska-ok.png?utm_source=id.wikipedia.org&utm_campaign=index&utm_content=thumbnail_unscaled&_=20240320181218';

class _ModuleItem {
  const _ModuleItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.page,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final WidgetBuilder page;
}

final List<_ModuleItem> _modules = [
  _ModuleItem(
    title: 'Data Mahasiswa',
    subtitle: 'Tambah, ubah, dan hapus data mahasiswa',
    icon: Icons.groups_outlined,
    page: (_) => MahasiswaView(),
  ),
  _ModuleItem(
    title: 'Mata Kuliah',
    subtitle: 'Kelola kode, nama, SKS, dan semester',
    icon: Icons.menu_book_outlined,
    page: (_) => MatakuliahView(),
  ),
  _ModuleItem(
    title: 'Jadwal Kuliah',
    subtitle: 'Atur hari, jam, dan ruangan',
    icon: Icons.event_note_outlined,
    page: (_) => JadwalPage(),
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _paper,
      appBar: AppBar(
        backgroundColor: _paper,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: _ink,
        title: const Text(
          'Beranda',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      drawer: const _AppDrawer(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          children: [
            const Text(
              'PRAKTIKUM MOBILE · SEMESTER 5',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w500,
                color: _muted,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Selamat datang',
              style: TextStyle(
                fontSize: 30,
                height: 1.15,
                fontWeight: FontWeight.w700,
                color: _ink,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pilih modul untuk mengelola data akademik.',
              style: TextStyle(fontSize: 15, height: 1.5, color: _muted),
            ),
            const SizedBox(height: 36),
            const Text(
              'MODUL',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w500,
                color: _muted,
              ),
            ),
            const SizedBox(height: 4),
            for (var i = 0; i < _modules.length; i++) ...[
              _ModuleRow(index: i + 1, item: _modules[i]),
              if (i < _modules.length - 1)
                const Divider(color: _line, height: 1),
            ],
          ],
        ),
      ),
    );
  }
}

class _ModuleRow extends StatelessWidget {
  const _ModuleRow({required this.index, required this.item});

  final int index;
  final _ModuleItem item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: item.page)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Row(
          children: [
            SizedBox(
              width: 32,
              child: Text(
                index.toString().padLeft(2, '0'),
                style: const TextStyle(fontSize: 13, color: _muted),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: _ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: const TextStyle(fontSize: 13, color: _muted),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward, color: _muted, size: 18),
          ],
        ),
      ),
    );
  }
}

class _AppDrawer extends StatelessWidget {
  const _AppDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: _paper,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Row(
                children: [
                  const _Logo(),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Admin',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: _ink,
                        ),
                      ),
                      Text(
                        'Praktikum Mobile',
                        style: TextStyle(fontSize: 13, color: _muted),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(color: _line, height: 1),
            const SizedBox(height: 8),
            for (final item in _modules)
              ListTile(
                leading: Icon(item.icon, color: _ink),
                title: Text(item.title, style: const TextStyle(color: _ink)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: item.page),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    final monogram = Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _accent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Text(
        'A',
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    if (kLogoUrl.isEmpty) return monogram;

    return SizedBox(
      width: 44,
      height: 44,
      child: Image.network(
        kLogoUrl,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => monogram,
      ),
    );
  }
}
