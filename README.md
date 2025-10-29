# Tugas 5 Praktikum Pemrograman Mobile 

## Identitas

Nama : Nabila Rizki Banati

NIM : H1D023086

Shift Awal : C

Shift Baru : D

## Program Konversi Suhu Otomatis (Dart)

Program ini dibuat menggunakan bahasa Dart untuk melakukan konversi suhu antar tiga satuan, yaitu:
- Celsius (°C)
- Fahrenheit (°F)
- Kelvin (K)

Program ini berbasis CLI (Command Line Interface). Pengguna dapat memilih satuan suhu yang akan dikonversi, lalu program menampilkan hasil konversinya ke dua satuan lainnya secara otomatis.


## Penjelasan Program

### 1. Inisialisasi dan Import Library

```
import 'dart:io'; 
```

dart:io digunakan agar program dapat membaca input dari pengguna (stdin.readLineSync()) dan menampilkan output ke layar (print()).

### 2. Definisi Fungsi Konversi

Program memiliki beberapa fungsi untuk melakukan konversi antar satuan suhu:

``` 
celsiusToFahrenheit(celsius)
celsiusToKelvin(celsius)
fahrenheitToCelsius(fahrenheit)
fahrenheitToKelvin(fahrenheit)
kelvinToCelsius(kelvin)
kelvinToFahrenheit(kelvin)
```
Setiap fungsi menerima parameter suhu dan mengembalikan hasil dalam bentuk double. Contoh:

``` 
double celsiusToFahrenheit(double celsius) {
  return (celsius * 9 / 5) + 32;
}
```

### 3. Tampilan Menu Utama

Pada fungsi tampilkanMenu(), program menampilkan daftar pilihan satuan suhu kepada pengguna:

``` 
print('================================');
print('==   KONVERTER SUHU OTOMATIS  ==');
print('================================');
print('  C - Input Celsius');
print('  F - Input Fahrenheit');
print('  K - Input Kelvin');
print('  X - Keluar');
print('================================');
```
Pengguna diminta memilih salah satu opsi (C, F, K, atau X).

### 4. Input Data Suhu

Program membaca nilai suhu dari pengguna menggunakan fungsi berikut:

```
stdout.write('Masukkan nilai suhu: ');
String? input = stdin.readLineSync();
double nilai = double.parse(input!);
```
Jika input bukan angka, program menampilkan pesan kesalahan:

```
Error: Input tidak valid! Harap masukkan angka.
```

### 5. Proses Konversi
Berdasarkan satuan yang dipilih pengguna, program akan menjalankan fungsi konversi yang sesuai.Contoh pada pilihan Celsius:

```
void konversiDariCelsius(double celsius) {
  print('HASIL KONVERSI:');
  print('  Input: ${celsius.toStringAsFixed(2)}°C');
  print('  → ${celsiusToFahrenheit(celsius).toStringAsFixed(2)}°F');
  print('  → ${celsiusToKelvin(celsius).toStringAsFixed(2)}K');
}
```
Program akan menampilkan hasil konversi ke Fahrenheit dan Kelvin dengan dua angka di belakang koma.

### 6. Validasi Input dan Pilihan

Program menggunakan struktur switch-case untuk menangani setiap pilihan pengguna:

```
switch (pilihan) {
  case 'C': ... 
  case 'F': ... 
  case 'K': ... 
  case 'X': ... 
  default:
    print('Pilihan tidak valid! Silakan pilih C, F, K, atau X.');
}
```
Khusus untuk satuan Kelvin, program juga melakukan validasi agar nilai yang dimasukkan tidak kurang dari 0:

```
if (kelvin < 0) {
  print('Error: Suhu Kelvin tidak boleh kurang dari 0!');
}
```

### 7. Program Selesai

Setelah pengguna memilih X, program menampilkan pesan penutup dan keluar dari loop utama.