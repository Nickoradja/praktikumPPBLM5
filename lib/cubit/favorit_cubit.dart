import 'package:flutter_bloc/flutter_bloc.dart';

/// Menyimpan kumpulan nama layanan yang ditandai favorit.
/// State bersifat immutable: setiap perubahan meng-emit salinan Set yang baru.
class FavoritCubit extends Cubit<Set<String>> {
  FavoritCubit() : super(<String>{});

  void tandai(String namaLayanan) {
    emit({...state, namaLayanan});
  }

  void batalTandai(String namaLayanan) {
    emit(state.where((nama) => nama != namaLayanan).toSet());
  }
}
