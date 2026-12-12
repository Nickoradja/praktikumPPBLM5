import 'package:flutter/material.dart';

@immutable
class Layanan {
  const Layanan({
    required this.nama,
    required this.bidang,
    required this.deskripsi,
    required this.persyaratan,
    required this.estimasi,
    required this.ikon,
  });

  final String nama;
  final String bidang;
  final String deskripsi;
  final List<String> persyaratan;
  final String estimasi;
  final IconData ikon;
}

/// Data layanan contoh (nilai tetap). Yang berubah dan dikelola Cubit hanyalah
/// status favorit dan daftar pengajuan.
class DataLayanan {
  static const List<Layanan> semua = [
    // Kependudukan
    Layanan(
      nama: 'Pembuatan KTP Elektronik',
      bidang: 'Kependudukan',
      deskripsi: 'Pembuatan atau penggantian KTP elektronik warga.',
      persyaratan: ['Kartu Keluarga asli', 'Surat pengantar RT/RW'],
      estimasi: '3 hari kerja',
      ikon: Icons.badge_outlined,
    ),
    Layanan(
      nama: 'Kartu Keluarga Baru',
      bidang: 'Kependudukan',
      deskripsi: 'Penerbitan Kartu Keluarga baru atau perubahan data keluarga.',
      persyaratan: ['Buku nikah/akta perkawinan', 'KTP kedua pasangan'],
      estimasi: '5 hari kerja',
      ikon: Icons.family_restroom,
    ),
    Layanan(
      nama: 'Akta Kelahiran',
      bidang: 'Kependudukan',
      deskripsi: 'Pencatatan kelahiran dan penerbitan akta kelahiran anak.',
      persyaratan: ['Surat keterangan lahir', 'KK dan KTP orang tua'],
      estimasi: '3 hari kerja',
      ikon: Icons.child_care,
    ),
    // Perizinan
    Layanan(
      nama: 'Persetujuan Bangunan Gedung',
      bidang: 'Perizinan',
      deskripsi: 'Izin pendirian atau perubahan bangunan gedung.',
      persyaratan: ['Sertifikat tanah', 'Gambar rencana bangunan'],
      estimasi: '14 hari kerja',
      ikon: Icons.apartment,
    ),
    Layanan(
      nama: 'Izin Usaha Mikro',
      bidang: 'Perizinan',
      deskripsi: 'Pendaftaran izin usaha mikro dan kecil bagi warga.',
      persyaratan: ['KTP pemilik usaha', 'Foto lokasi usaha'],
      estimasi: '5 hari kerja',
      ikon: Icons.storefront_outlined,
    ),
    Layanan(
      nama: 'Izin Keramaian',
      bidang: 'Perizinan',
      deskripsi: 'Izin penyelenggaraan acara atau kegiatan di ruang publik.',
      persyaratan: ['Proposal kegiatan', 'Surat izin lingkungan'],
      estimasi: '7 hari kerja',
      ikon: Icons.celebration_outlined,
    ),
    // Kesehatan
    Layanan(
      nama: 'Pendaftaran BPJS Kesehatan',
      bidang: 'Kesehatan',
      deskripsi: 'Pendaftaran peserta jaminan kesehatan nasional.',
      persyaratan: ['KTP dan KK', 'Nomor telepon aktif'],
      estimasi: '2 hari kerja',
      ikon: Icons.health_and_safety_outlined,
    ),
    Layanan(
      nama: 'Surat Rujukan Puskesmas',
      bidang: 'Kesehatan',
      deskripsi: 'Permintaan surat rujukan ke fasilitas kesehatan lanjutan.',
      persyaratan: ['Kartu BPJS/identitas', 'Hasil pemeriksaan awal'],
      estimasi: '1 hari kerja',
      ikon: Icons.local_hospital_outlined,
    ),
    Layanan(
      nama: 'Jadwal Vaksinasi',
      bidang: 'Kesehatan',
      deskripsi: 'Pendaftaran jadwal vaksinasi di puskesmas terdekat.',
      persyaratan: ['KTP', 'Kartu vaksinasi sebelumnya (jika ada)'],
      estimasi: '1 hari kerja',
      ikon: Icons.vaccines_outlined,
    ),
    // Pendidikan
    Layanan(
      nama: 'Pendaftaran Sekolah Negeri',
      bidang: 'Pendidikan',
      deskripsi: 'Pendaftaran peserta didik baru pada sekolah negeri.',
      persyaratan: ['Akta kelahiran', 'Kartu Keluarga', 'Ijazah/SKL'],
      estimasi: '7 hari kerja',
      ikon: Icons.school_outlined,
    ),
    Layanan(
      nama: 'Beasiswa Daerah',
      bidang: 'Pendidikan',
      deskripsi: 'Pengajuan beasiswa bagi pelajar dan mahasiswa berprestasi.',
      persyaratan: ['Transkrip nilai', 'Surat keterangan tidak mampu'],
      estimasi: '30 hari kerja',
      ikon: Icons.workspace_premium_outlined,
    ),
    Layanan(
      nama: 'Bantuan Perlengkapan Sekolah',
      bidang: 'Pendidikan',
      deskripsi: 'Bantuan seragam dan alat tulis untuk siswa kurang mampu.',
      persyaratan: ['Kartu Indonesia Pintar', 'Surat keterangan sekolah'],
      estimasi: '10 hari kerja',
      ikon: Icons.backpack_outlined,
    ),
  ];

  static List<Layanan> perBidang(String bidang) =>
      semua.where((l) => l.bidang == bidang).toList();

  static Layanan? cari(String nama) {
    for (final layanan in semua) {
      if (layanan.nama == nama) return layanan;
    }
    return null;
  }
}
