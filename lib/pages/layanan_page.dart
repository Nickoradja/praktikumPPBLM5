import 'package:flutter/material.dart';

import '../model/layanan_model.dart';
import '../model/pengajuan_model.dart';
import '../navigation/app_routes.dart';
import '../widgets/tombol_favorit.dart';

/// Tujuan Layanan: katalog layanan per bidang (tab), tiap kartu punya
/// ikon bintang favorit.
class LayananPage extends StatelessWidget {
  const LayananPage({super.key});

  @override
  Widget build(BuildContext context) {
    final daftarBidang = OpsiPengajuan.daftarBidang;

    return DefaultTabController(
      length: daftarBidang.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [for (final bidang in daftarBidang) Tab(text: bidang)],
          ),
          Expanded(
            child: TabBarView(
              children: [
                for (final bidang in daftarBidang)
                  _DaftarLayanan(bidang: bidang),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DaftarLayanan extends StatelessWidget {
  const _DaftarLayanan({required this.bidang});

  final String bidang;

  @override
  Widget build(BuildContext context) {
    final daftar = DataLayanan.perBidang(bidang);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: daftar.length,
          separatorBuilder: (context, indeks) => const SizedBox(height: 8),
          itemBuilder: (context, indeks) =>
              _KartuLayanan(layanan: daftar[indeks]),
        ),
      ),
    );
  }
}

class _KartuLayanan extends StatelessWidget {
  const _KartuLayanan({required this.layanan});

  final Layanan layanan;

  Future<void> _bukaRincian(BuildContext context) async {
    // Nilai balik dikirim halaman rincian lewat Navigator.pop(context, nilai).
    final hasil = await Navigator.pushNamed<String>(
      context,
      AppRoutes.detailLayanan,
      arguments: layanan.nama,
    );
    if (!context.mounted || hasil == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(hasil)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Icon(layanan.ikon)),
        title: Text(layanan.nama),
        subtitle: Text(layanan.deskripsi),
        trailing: TombolFavorit(namaLayanan: layanan.nama),
        onTap: () => _bukaRincian(context),
      ),
    );
  }
}
