class Mahasiswa {
  // Properties (atribut)
  String nama;
  String nim;
  String jurusan;
  int angkatan;

  // Constructor
  Mahasiswa({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.angkatan,
  });

  // Method
  void tampilkanData() {
    print("Nama     : $nama");
    print("NIM      : $nim");
    print("Jurusan  : $jurusan");
    print("Angkatan : $angkatan");
  }
}

class AsistenDosen extends Mahasiswa {
  String mataKuliah;

  AsistenDosen({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
    required this.mataKuliah,
  }) : super(
          nama: nama,
          nim: nim,
          jurusan: jurusan,
          angkatan: angkatan,
        );

  // Override method
  @override
  void tampilkanData() {
    super.tampilkanData();
    print("Asisten MK: $mataKuliah");
  }
}

abstract class Pendaftaran {
  void daftarMatkul(String matkul);
}

class MahasiswaAktif extends Mahasiswa implements Pendaftaran {
  List<String> matkulDiambil = [];

  MahasiswaAktif({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
  }) : super(
          nama: nama,
          nim: nim,
          jurusan: jurusan,
          angkatan: angkatan,
        );

  @override
  void daftarMatkul(String matkul) {
    matkulDiambil.add(matkul);
    print("$nama berhasil daftar mata kuliah $matkul");
  }
}

void main() {
  // Buat object mahasiswa biasa
  var maha1 = Mahasiswa(
    nama: "Muhammad Turtusi Afrizal Perdana",
    nim: "1123150012",
    jurusan: "Software Engineering",
    angkatan: 2023,
  );
  maha1.tampilkanData();

  print("----------");

  // Buat object asisten dosen
  var asdos = AsistenDosen(
    nama: "Beryl Rafi",
    nim: "112315007",
    jurusan: "Sistem Informasi",
    angkatan: 1990,
    mataKuliah: "Pemrograman Mobile",
  );
  asdos.tampilkanData();

  print("----------");

  // Mahasiswa aktif implementasi interface
  var maha2 = MahasiswaAktif(
    nama: "Evan Andiartiko",
    nim: "1123150099",
    jurusan: "Teknik Elektro",
    angkatan: 2023,
  );
  maha2.daftarMatkul("Algoritma");
  maha2.daftarMatkul("Basis Data");
  maha2.tampilkanData();
  print("Matkul yang diambil: ${maha2.matkulDiambil}");
}