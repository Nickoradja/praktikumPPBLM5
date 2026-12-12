import 'package:flutter/material.dart';

class _Pesan {
  const _Pesan(this.teks, this.dariWarga);

  final String teks;
  final bool dariWarga;
}

class TanyaPetugasPage extends StatefulWidget {
  const TanyaPetugasPage({super.key});

  @override
  State<TanyaPetugasPage> createState() => _TanyaPetugasPageState();
}

class _TanyaPetugasPageState extends State<TanyaPetugasPage> {
  final pesanController = TextEditingController();

  final List<_Pesan> _pesan = [
    const _Pesan('Selamat datang di layanan Nusantara Cerdas Mobile. '
        'Ada yang bisa kami bantu?', false),
  ];

  @override
  void dispose() {
    pesanController.dispose();
    super.dispose();
  }

  void _kirimPesan() {
    final teks = pesanController.text.trim();
    if (teks.isEmpty) return;

    setState(() {
      _pesan.add(_Pesan(teks, true));
      pesanController.clear();
    });

    // Simulasi balasan petugas.
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {
        _pesan.add(const _Pesan(
          'Terima kasih, pertanyaan Anda sudah kami terima dan akan segera ditindaklanjuti.',
          false,
        ));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            reverse: true,
            padding: const EdgeInsets.all(8),
            itemCount: _pesan.length,
            itemBuilder: (context, index) {
              final data = _pesan[_pesan.length - 1 - index];
              return Align(
                alignment: data.dariWarga
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 300),
                  margin: const EdgeInsets.all(6),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: data.dariWarga
                        ? skema.primary
                        : skema.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        data.dariWarga ? 'Warga' : 'Petugas',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: data.dariWarga
                              ? skema.onPrimary
                              : skema.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        data.teks,
                        style: TextStyle(
                          color: data.dariWarga
                              ? skema.onPrimary
                              : skema.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: pesanController,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _kirimPesan(),
                    decoration: const InputDecoration(
                      hintText: 'Tulis pesan...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _kirimPesan,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
