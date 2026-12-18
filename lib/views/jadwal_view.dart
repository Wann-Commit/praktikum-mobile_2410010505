import 'package:flutter/material.dart';
import 'package:appakademik/models/jadwal.dart';
import 'package:appakademik/controllers/jadwal_controller.dart';

class JadwalPage extends StatefulWidget {
  const JadwalPage({super.key});

  @override
  State<JadwalPage> createState() => _JadwalPageState();
}

class _JadwalPageState extends State<JadwalPage> {
  final JadwalService _service = JadwalService();
  List<Jadwal> _jadwalList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchJadwal();
  }

  Future<void> _fetchJadwal() async {
    try {
      final data = await _service.getJadwal();
      if (!mounted) return;
      setState(() {
        _jadwalList = data;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showError('$e');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _showForm({Jadwal? jadwal}) {
    final namaController = TextEditingController(
      text: jadwal?.namaMatakuliah ?? '',
    );
    final tanggalController = TextEditingController(
      text: jadwal?.tanggal ?? '',
    );
    final jamController = TextEditingController(text: jadwal?.jam ?? '');
    final ruanganController = TextEditingController(
      text: jadwal?.ruangan ?? '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Mata Kuliah',
                ),
              ),
              TextField(
                controller: tanggalController,
                decoration: const InputDecoration(
                  labelText: 'Tanggal (YYYY-MM-DD)',
                ),
              ),
              TextField(
                controller: jamController,
                decoration: const InputDecoration(labelText: 'Jam'),
              ),
              TextField(
                controller: ruanganController,
                decoration: const InputDecoration(labelText: 'Ruangan'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final newJadwal = Jadwal(
                    id: jadwal?.id,
                    namaMatakuliah: namaController.text,
                    tanggal: tanggalController.text,
                    jam: jamController.text,
                    ruangan: ruanganController.text,
                  );
                  try {
                    if (jadwal != null) {
                      await _service.updateJadwal(jadwal.id!, newJadwal);
                    } else {
                      await _service.createJadwal(newJadwal);
                    }
                    if (sheetContext.mounted) Navigator.pop(sheetContext);
                    _fetchJadwal();
                  } catch (e) {
                    _showError('$e');
                  }
                },
                child: Text(jadwal == null ? 'Simpan' : 'Update'),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _deleteJadwal(int id) async {
    try {
      await _service.deleteJadwal(id);
      _fetchJadwal();
    } catch (e) {
      _showError('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Kuliah')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _jadwalList.isEmpty
          ? const Center(child: Text('Belum ada jadwal'))
          : RefreshIndicator(
              onRefresh: _fetchJadwal,
              child: ListView.builder(
                itemCount: _jadwalList.length,
                itemBuilder: (context, index) {
                  final jadwal = _jadwalList[index];
                  return ListTile(
                    title: Text(jadwal.namaMatakuliah),
                    subtitle: Text(
                      '${jadwal.tanggal} - ${jadwal.jam} (${jadwal.ruangan})',
                    ),
                    onTap: () => _showForm(jadwal: jadwal),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _showForm(jadwal: jadwal),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => _deleteJadwal(jadwal.id!),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
