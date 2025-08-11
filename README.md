# Kalkulator Saham

Aplikasi Flutter yang minimalis dan modern untuk menghitung risiko investasi saham dengan tampilan yang clean dan performant.

## Fitur Utama

### 🎨 Desain Minimalis & Modern
- **Material Design 3** dengan tema yang clean
- **Gradient colors** untuk hasil perhitungan
- **Rounded corners** dan **soft shadows** untuk tampilan modern
- **Responsive layout** yang optimal untuk mobile

### ⚡ Performa Ringan
- **Optimized rendering** dengan widget yang efisien
- **Lazy loading** untuk komponen yang berat
- **Minimal dependencies** untuk ukuran aplikasi yang kecil
- **Smooth animations** tanpa lag

### 💰 Kalkulasi Investasi
- **Risk calculation** berdasarkan modal (0.5% dari modal)
- **Nilai saham optimal** berdasarkan harga beli dan jual
- **Jumlah saham** dalam lembar dan lot
- **Auto-formatting** angka dengan pemisah ribuan

### 🔧 Fitur Tambahan
- **Input validation** dengan pesan error yang jelas
- **Loading state** untuk feedback visual
- **Reset button** untuk mengosongkan form
- **Local storage** untuk menyimpan modal terakhir
- **Number formatting** otomatis saat input

## Cara Penggunaan

1. **Masukkan Modal**: Input jumlah modal yang tersedia untuk investasi
2. **Harga Beli**: Masukkan harga per lembar saham yang akan dibeli
3. **Harga Jual (Opsional)**: Masukkan target harga jual untuk perhitungan yang lebih akurat
4. **Klik Hitung**: Aplikasi akan menampilkan hasil perhitungan

## Rumus Perhitungan

- **Risk** = Modal × 0.5%
- **Nilai Saham Dibeli** = (Harga Beli / (Harga Beli - Harga Jual)) × Modal × 0.5%
- **Jumlah Saham** = (Nilai Saham Dibeli / Harga Beli) / 100
- **Jumlah Lot** = Jumlah Saham (dibulatkan ke bawah)

## Teknologi

- **Flutter 3.x** dengan Material Design 3
- **Shared Preferences** untuk local storage
- **Custom themes** untuk konsistensi desain
- **Optimized widgets** untuk performa maksimal

## Screenshots

Aplikasi memiliki tampilan yang clean dengan:
- Header yang jelas dengan judul dan deskripsi
- Form input yang user-friendly dengan icon dan label
- Hasil perhitungan dalam card dengan gradient background
- Loading state dan error handling yang smooth

## Installation

```bash
# Clone repository
git clone [repository-url]

# Install dependencies
flutter pub get

# Run aplikasi
flutter run
```

## Build untuk Production

```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: ^2.2.2
```

## Performance Tips

- Aplikasi menggunakan **const constructors** untuk optimasi
- **SingleChildScrollView** untuk scrolling yang smooth
- **Efficient state management** dengan setState yang minimal
- **Lazy loading** untuk komponen yang tidak langsung terlihat

## Contributing

1. Fork repository
2. Buat feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

## License

Distributed under the MIT License. See `LICENSE` for more information.

## Contact

- Email: [your-email@example.com]
- Project Link: [https://github.com/username/kalkulator_saham]

---

Dibuat dengan ❤️ menggunakan Flutter
