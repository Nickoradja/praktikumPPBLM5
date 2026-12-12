import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class _Kantor {
  const _Kantor(this.nama, this.alamat, this.posisi);

  final String nama;
  final String alamat;
  final LatLng posisi;
}

class LokasiKantorPage extends StatefulWidget {
  const LokasiKantorPage({super.key});

  @override
  State<LokasiKantorPage> createState() => _LokasiKantorPageState();
}

class _LokasiKantorPageState extends State<LokasiKantorPage> {
  // Koordinat contoh; sesuaikan dengan kantor layanan yang dipakai.
  static const List<_Kantor> _daftarKantor = [
    _Kantor('Kantor Layanan Pusat', 'Balai Kota', LatLng(-6.9133, 107.6097)),
    _Kantor('Kantor Layanan Utara', 'Wilayah Dago', LatLng(-6.8915, 107.6107)),
    _Kantor('Kantor Layanan Selatan', 'Wilayah Bojongsoang',
        LatLng(-6.9731, 107.6300)),
  ];

  GoogleMapController? _petaController;

  Set<Marker> get _markers => {
        for (final kantor in _daftarKantor)
          Marker(
            markerId: MarkerId(kantor.nama),
            position: kantor.posisi,
            infoWindow: InfoWindow(title: kantor.nama, snippet: kantor.alamat),
          ),
      };

  @override
  void dispose() {
    _petaController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Wrap(
            spacing: 8,
            children: _daftarKantor.map((kantor) {
              return ActionChip(
                avatar: const Icon(Icons.location_on, size: 18),
                label: Text(kantor.nama),
                onPressed: () {
                  _petaController?.animateCamera(
                    CameraUpdate.newLatLngZoom(kantor.posisi, 16),
                  );
                },
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(-6.9300, 107.6200),
              zoom: 11.5,
            ),
            markers: _markers,
            onMapCreated: (controller) => _petaController = controller,
          ),
        ),
      ],
    );
  }
}
