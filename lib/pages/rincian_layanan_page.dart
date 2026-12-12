import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/pengajuan_cubit.dart';
import '../model/pengajuan_model.dart';

class RincianLayananPage extends StatefulWidget {
  const RincianLayananPage({super.key, this.halamanTersendiri = false});

  /// true jika dibuka lewat named route (membawa Scaffold + AppBar sendiri),
  /// false jika ditampilkan sebagai tujuan di KerangkaNavigasi.
  final bool halamanTersendiri;

  @override
  State<RincianLayananPage> createState() => _RincianLayananPageState();
}

class _RincianLayananPageState extends State<RincianLayananPage> {
  final namaController = TextEditingController();
  final emailController = TextEditingController();
  bool setujuDataPribadi = false;
  String? bidangTerpilih;
  String? sesiTerpilih;
  bool sedangMengirim = false;

  // Validasi sederhana: email wajib mengandung karakter "@".
  String? get pesanErrorEmail {
    final email = emailController.text.trim();
    if (email.isEmpty) return null;
    if (!email.contains('@')) return 'Email harus mengandung karakter @';
    return null;
  }

  bool get formLengkap =>
      namaController.text.trim().isNotEmpty &&
      emailController.text.trim().isNotEmpty &&
      emailController.text.contains('@') &&
      bidangTerpilih != null &&
      setujuDataPribadi &&
      sesiTerpilih != null;

  @override
  void dispose() {
    namaController.dispose();
    emailController.dispose();
    super.dispose();
  }

  Future<void> kirimPengajuan() async {
    setState(() => sedangMengirim = true);

    // Simulasi proses pengiriman.
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    context.read<PengajuanCubit>().tambah(
          nama: namaController.text.trim(),
          email: emailController.text.trim(),
          bidang: bidangTerpilih!,
          sesi: sesiTerpilih!,
        );

    setState(() {
      sedangMengirim = false;
      namaController.clear();
      emailController.clear();
      setujuDataPribadi = false;
      bidangTerpilih = null;
      sesiTerpilih = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pengajuan berhasil dikirim')),
    );

    if (widget.halamanTersendiri) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isi = SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Formulir Pengajuan Layanan',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: namaController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Nama Lengkap',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: const OutlineInputBorder(),
                  errorText: pesanErrorEmail,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Bidang Layanan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: OpsiPengajuan.daftarBidang.map((bidang) {
                  return ChoiceChip(
                    label: Text(bidang),
                    selected: bidangTerpilih == bidang,
                    onSelected: (dipilih) {
                      setState(() {
                        bidangTerpilih = dipilih ? bidang : null;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: setujuDataPribadi,
                title: const Text(
                  'Saya menyetujui penggunaan data pribadi untuk keperluan layanan',
                ),
                onChanged: (nilai) {
                  setState(() {
                    setujuDataPribadi = nilai ?? false;
                  });
                },
              ),
              const SizedBox(height: 8),
              const Text(
                'Sesi Kunjungan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              // Ketiga RadioListTile berbagi groupValue yang sama
              // (sesiTerpilih) sehingga hanya satu yang aktif.
              Column(
                children: OpsiPengajuan.daftarSesi.map((sesi) {
                  return RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Sesi $sesi'),
                    value: sesi,
                    groupValue: sesiTerpilih,
                    onChanged: (nilai) {
                      setState(() {
                        sesiTerpilih = nilai;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:
                      (formLengkap && !sedangMengirim) ? kirimPengajuan : null,
                  child: sedangMengirim
                      ? const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: 16,
                              width: 16,
                              child:
                                  CircularProgressIndicator(strokeWidth: 2),
                            ),
                            SizedBox(width: 12),
                            Text('Mengirim...'),
                          ],
                        )
                      : const Text('Kirim Pengajuan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.halamanTersendiri) {
      return Scaffold(
        appBar: AppBar(title: const Text('Pengajuan Baru')),
        body: isi,
      );
    }
    return isi;
  }
}
