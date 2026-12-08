import 'dart:io';


typedef MataKuliah = ({String nama, int sks, String nilai, double bobot});

void main() {
  final List<MataKuliah> daftarMk = [];

  print('Masukkan data mata kuliah. Kosongkan nama untuk selesai.\n');

  
  while (true) {
    stdout.write('Nama MK : ');
    final String nama = (stdin.readLineSync() ?? '').trim();

    if (nama.isEmpty) {
      break;
    }

    
    try {
      stdout.write('SKS     : ');
      final String inputSks = (stdin.readLineSync() ?? '').trim();
      final int sks = validasiSks(inputSks);

      stdout.write('Nilai   : ');
      final String inputNilai = (stdin.readLineSync() ?? '').trim().toUpperCase();
      final double bobot = konversiBobot(inputNilai);

      daftarMk.add((
        nama: nama,
        sks: sks,
        nilai: inputNilai,
        bobot: bobot,
      ));
      print('');
    } on FormatException catch (e) {
      print('Data diabaikan: ${e.message}\n');
    } catch (e) {
      print('Terjadi kesalahan: $e\n');
    }
  }

  if (daftarMk.isEmpty) {
    print('\nTidak ada data mata kuliah yang dimasukkan.');
    return;
  }

  
  cetakKhs(daftarMk, urutkan: true);
}


int validasiSks(String input) {
  final int? sks = int.tryParse(input);
  if (sks == null || sks < 1 || sks > 6) {
    throw FormatException('SKS harus berupa angka 1-6, bukan "$input".');
  }
  return sks;
}


double konversiBobot(String huruf) {
  return switch (huruf) {
    'A' => 4.0,
    'B' => 3.0,
    'C' => 2.0,
    'D' => 1.0,
    'E' => 0.0,
    _ => throw FormatException('Nilai huruf harus A, B, C, D, atau E, bukan "$huruf".'),
  };
}


double hitungIp(List<MataKuliah> data) {
  final int totalSks = data.fold(0, (sum, mk) => sum + mk.sks);
  if (totalSks == 0) return 0.0;

  final double totalMutu = data.fold(0.0, (sum, mk) => sum + (mk.sks * mk.bobot));
  return totalMutu / totalSks;
}


String predikat(double ip) {
  if (ip >= 3.50) return 'Dengan Pujian (Cum Laude)';
  if (ip >= 3.00) return 'Memuaskan';
  if (ip >= 2.50) return 'Cukup';
  return 'Kurang';
}


void cetakKhs(List<MataKuliah> data, {bool urutkan = false}) {
  final List<MataKuliah> daftarTampil = List.of(data);

 
  if (urutkan) {
    daftarTampil.sort((a, b) => b.bobot.compareTo(a.bobot));
  }

  final int totalSks = daftarTampil.fold(0, (sum, mk) => sum + mk.sks);
  final double ip = hitungIp(daftarTampil);

  print('\n==========================================');
  print('${'Mata Kuliah'.padRight(25)} ${'SKS'.padLeft(5)} ${'Nilai'.padLeft(7)}');
  print('------------------------------------------');

  for (final mk in daftarTampil) {
    print(
      '${mk.nama.padRight(25)} ${mk.sks.toString().padLeft(5)} ${mk.nilai.padLeft(7)}',
    );
  }

  print('==========================================');
  print('Total SKS : $totalSks');
  print('IP        : ${ip.toStringAsFixed(2)} (${predikat(ip)})');

 
  final perluDiperbaiki = daftarTampil
      .where((mk) => mk.bobot < 2.0)
      .map((mk) => mk.nama)
      .toList();

  if (perluDiperbaiki.isNotEmpty) {
    print('Perlu diperbaiki: ${perluDiperbaiki.join(', ')}');
  }
}