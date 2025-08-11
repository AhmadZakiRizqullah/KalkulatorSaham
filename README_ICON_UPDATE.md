# Cara Mengupdate Icon Aplikasi

Script ini membantu Anda mengupdate icon aplikasi Flutter menggunakan logo dari folder `assets`.

## Prerequisites

1. Install Python 3.x
2. Install Pillow library:
   ```bash
   pip install Pillow
   ```

## Cara Menggunakan

### 1. Pastikan Logo Tersedia
Pastikan file logo ada di folder `assets/logo.jpg`

### 2. Jalankan Script
```bash
python update_all_icons.py
```

### 3. Script Akan Mengupdate Icon Untuk:
- **Android**: `android/app/src/main/res/mipmap-*/ic_launcher.png`
- **iOS**: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- **Web**: `web/favicon.png` dan `web/icons/`
- **Windows**: `windows/runner/resources/`

## Ukuran Icon yang Dibuat

### Android
- 48x48 (mdpi)
- 72x72 (hdpi)
- 96x96 (xhdpi)
- 144x144 (xxhdpi)
- 192x192 (xxxhdpi)

### iOS
- 20x20, 40x40, 60x60 (iPhone)
- 29x29, 58x58, 87x87 (iPhone)
- 40x40, 80x80, 120x120 (iPhone)
- 60x60, 120x120, 180x180 (iPhone)
- 76x76, 152x152 (iPad)
- 83.5x83.5, 167x167 (iPad)
- 1024x1024 (App Store)

### Web
- 32x32 (favicon)
- 192x192 (PWA icon)
- 512x512 (PWA icon)

### Windows
- 16x16, 32x32, 64x64, 128x128
- 256x256, 512x512, 1024x1024

## Build Aplikasi

Setelah icon diupdate, Anda bisa build aplikasi:

```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web

# Windows
flutter build windows
```

## Troubleshooting

### Error "No module named 'PIL'"
```bash
pip install Pillow
```

### Logo tidak ditemukan
Pastikan file `assets/logo.jpg` ada dan dapat diakses.

### Permission Error
Pastikan Anda memiliki izin untuk menulis ke folder-folder target.

## Script Individual

Jika Anda hanya ingin mengupdate icon untuk platform tertentu:

```bash
# Hanya Android
python update_app_icon.py

# Hanya iOS
python update_ios_icon.py

# Hanya Windows
python update_windows_icon.py
```

## Catatan Penting

1. Logo harus dalam format JPG atau PNG
2. Logo sebaiknya memiliki resolusi minimal 1024x1024 untuk hasil terbaik
3. Logo sebaiknya berbentuk persegi (square)
4. Setelah mengupdate icon, clean build mungkin diperlukan:
   ```bash
   flutter clean
   flutter pub get
   ```

## Struktur File

```
kalkulator_saham/
├── assets/
│   └── logo.jpg          # Logo sumber
├── android/app/src/main/res/
│   ├── mipmap-mdpi/ic_launcher.png
│   ├── mipmap-hdpi/ic_launcher.png
│   ├── mipmap-xhdpi/ic_launcher.png
│   ├── mipmap-xxhdpi/ic_launcher.png
│   └── mipmap-xxxhdpi/ic_launcher.png
├── ios/Runner/Assets.xcassets/AppIcon.appiconset/
│   ├── Icon-App-*.png
│   └── Contents.json
├── web/
│   ├── favicon.png
│   └── icons/
│       ├── Icon-192.png
│       └── Icon-512.png
└── windows/runner/resources/
    ├── app_icon_16.png
    ├── app_icon_32.png
    └── ...
``` 