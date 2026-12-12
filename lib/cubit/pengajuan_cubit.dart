import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/pengajuan_model.dart';

class PengajuanState {
  const PengajuanState([this.semua = const []]);

  /// Seluruh pengajuan, urutan terlama ke terbaru.
  final List<Pengajuan> semua;

  /// Pengajuan dengan yang terbaru di urutan pertama.
  List<Pengajuan> get daftar => semua.reversed.toList(growable: false);

  /// Turunan state: jumlah pengajuan, dipakai untuk badge pada tujuan Warga.
  int get totalPengajuan => semua.length;

  int get jumlahSelesai => semua.where((p) => p.selesai).length;

  int jumlahBidang(String bidang) =>
      semua.where((p) => p.bidang == bidang).length;

  Pengajuan? cari(String id) {
    for (final p in semua) {
      if (p.id == id) return p;
    }
    return null;
  }

  /// True jika layanan ini sudah diajukan dan belum selesai ditindaklanjuti.
  bool sudahDiajukan(String namaLayanan) =>
      semua.any((p) => p.namaLayanan == namaLayanan && !p.selesai);
}

class PengajuanCubit extends Cubit<PengajuanState> {
  PengajuanCubit() : super(const PengajuanState());

  String _idBaru() => DateTime.now().microsecondsSinceEpoch.toString();

  /// Dari formulir pengajuan layanan.
  void tambah({
    required String nama,
    required String email,
    required String bidang,
    required String sesi,
  }) {
    final baru = Pengajuan(
      id: _idBaru(),
      nama: nama,
      email: email,
      bidang: bidang,
      sesi: sesi,
      waktu: DateTime.now(),
    );
    emit(PengajuanState([...state.semua, baru]));
  }

  /// Dari tombol "Ajukan Permohonan" pada rincian layanan.
  void ajukanLayanan({required String namaLayanan, required String bidang}) {
    final baru = Pengajuan.permohonanLayanan(
      id: _idBaru(),
      namaLayanan: namaLayanan,
      bidang: bidang,
      waktu: DateTime.now(),
    );
    emit(PengajuanState([...state.semua, baru]));
  }

  /// Mengembalikan true jika status benar-benar berubah.
  bool tandaiSelesai(String id) {
    final indeks = state.semua.indexWhere((p) => p.id == id);
    if (indeks == -1 || state.semua[indeks].selesai) return false;
    final salinan = List<Pengajuan>.from(state.semua);
    salinan[indeks] = salinan[indeks].copyWith(selesai: true);
    emit(PengajuanState(salinan));
    return true;
  }
}
