import 'package:flutter/foundation.dart';

/// Data satu pengajuan. Bisa berasal dari formulir pengajuan (namaLayanan
/// kosong) atau dari tombol "Ajukan Permohonan" pada rincian layanan
/// (namaLayanan terisi).
@immutable
class Pengajuan {
  final String id;
  final String nama;
  final String email;
  final String bidang;
  final String sesi;
  final DateTime waktu;
  final bool selesai;
  final String? namaLayanan;

  const Pengajuan({
    required this.id,
    required this.nama,
    required this.email,
    required this.bidang,
    required this.sesi,
    required this.waktu,
    this.selesai = false,
    this.namaLayanan,
  });

  /// Pengajuan yang dibuat dari halaman rincian layanan.
  factory Pengajuan.permohonanLayanan({
    required String id,
    required String namaLayanan,
    required String bidang,
    required DateTime waktu,
  }) {
    return Pengajuan(
      id: id,
      nama: 'Warga',
      email: '-',
      bidang: bidang,
      sesi: '-',
      waktu: waktu,
      namaLayanan: namaLayanan,
    );
  }

  Pengajuan copyWith({bool? selesai}) {
    return Pengajuan(
      id: id,
      nama: nama,
      email: email,
      bidang: bidang,
      sesi: sesi,
      waktu: waktu,
      selesai: selesai ?? this.selesai,
      namaLayanan: namaLayanan,
    );
  }

  bool get dariLayanan => namaLayanan != null;

  /// Judul yang ditampilkan pada kartu riwayat.
  String get judul => namaLayanan ?? nama;

  String get waktuFormat {
    String dua(int n) => n.toString().padLeft(2, '0');
    return '${dua(waktu.day)}/${dua(waktu.month)}/${waktu.year} '
        '${dua(waktu.hour)}:${dua(waktu.minute)}';
  }
}

/// Pilihan tetap untuk formulir, statistik, dan katalog layanan.
class OpsiPengajuan {
  static const List<String> daftarBidang = [
    'Kependudukan',
    'Perizinan',
    'Kesehatan',
    'Pendidikan',
  ];

  static const List<String> daftarSesi = ['Pagi', 'Siang', 'Sore'];
}
