import 'dart:io';

double celsiusToFahrenheit(double celsius) {
  return (celsius * 9 / 5) + 32;
}

double celsiusToKelvin(double celsius) {
  return celsius + 273.15;
}

double fahrenheitToCelsius(double fahrenheit) {
  return (fahrenheit - 32) * 5 / 9;
}

double fahrenheitToKelvin(double fahrenheit) {
  return (fahrenheit - 32) * 5 / 9 + 273.15;
}

double kelvinToCelsius(double kelvin) {
  return kelvin - 273.15;
}

double kelvinToFahrenheit(double kelvin) {
  return (kelvin - 273.15) * 9 / 5 + 32;
}

void tampilkanMenu() {
  print('\n================================');
  print('==   KONVERTER SUHU OTOMATIS  ==');
  print('================================');
  print('  C - Input Celsius');
  print('  F - Input Fahrenheit');
  print('  K - Input Kelvin');
  print('  X - Keluar');
  print('================================');
}

double? bacaInputSuhu() {
  stdout.write('Masukkan nilai suhu: ');
  String? input = stdin.readLineSync();
  
  try {
    return double.parse(input!);
  } catch (e) {
    print('Error: Input tidak valid! Harap masukkan angka.');
    return null;
  }
}

void konversiDariCelsius(double celsius) {
  print('HASIL KONVERSI:');
  print('  Input: ${celsius.toStringAsFixed(2)}°C');
  print('  -----------------------------');
  print('  → ${celsiusToFahrenheit(celsius).toStringAsFixed(2)}°F');
  print('  → ${celsiusToKelvin(celsius).toStringAsFixed(2)}K');
  print('===============================');
}

void konversiDariFahrenheit(double fahrenheit) {
  print('HASIL KONVERSI:');
  print('  Input: ${fahrenheit.toStringAsFixed(2)}°F');
  print('  -----------------------------');
  print('  → ${fahrenheitToCelsius(fahrenheit).toStringAsFixed(2)}°C');
  print('  → ${fahrenheitToKelvin(fahrenheit).toStringAsFixed(2)}K');
  print('===============================');
}

void konversiDariKelvin(double kelvin) {
  print('HASIL KONVERSI:');
  print('  Input: ${kelvin.toStringAsFixed(2)}K');
  print('  -----------------------------');
  print('  → ${kelvinToCelsius(kelvin).toStringAsFixed(2)}°C');
  print('  → ${kelvinToFahrenheit(kelvin).toStringAsFixed(2)}°F');
  print('===============================');
}

void main() {
  bool running = true;
  
  while (running) {
    tampilkanMenu();
    stdout.write('Pilih satuan (C/F/K/X): ');
    String? pilihan = stdin.readLineSync()?.toUpperCase();
    
    switch (pilihan) {
      case 'C':
        double? celsius = bacaInputSuhu();
        if (celsius != null) {
          konversiDariCelsius(celsius);
        }
        break;
        
      case 'F':
        double? fahrenheit = bacaInputSuhu();
        if (fahrenheit != null) {
          konversiDariFahrenheit(fahrenheit);
        }
        break;
        
      case 'K':
        double? kelvin = bacaInputSuhu();
        if (kelvin != null) {
          if (kelvin < 0) {
            print('Error: Suhu Kelvin tidak boleh kurang dari 0!');
          } else {
            konversiDariKelvin(kelvin);
          }
        }
        break;
        
      case 'X':
        print('\nTerima kasih! Sampai jumpa!');
        running = false;
        break;
        
      default:
        print('\nPilihan tidak valid! Silakan pilih C, F, K, atau X.');
    }
    
    if (running) {
      print('\n[Tekan Enter untuk melanjutkan...]');
      stdin.readLineSync();
    }
  }
}