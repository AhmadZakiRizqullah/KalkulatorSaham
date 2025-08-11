#!/usr/bin/env python3
"""
Script utama untuk mengupdate semua icon aplikasi menggunakan logo dari folder assets
"""

import os
import sys
from PIL import Image
import json

def create_all_icons():
    """Mengkonversi logo dari assets menjadi icon untuk semua platform"""
    
    # Path ke logo
    logo_path = "assets/logo.jpg"
    
    if not os.path.exists(logo_path):
        print(f"❌ Error: Logo tidak ditemukan di {logo_path}")
        return False
    
    try:
        print("🔄 Memproses logo dari assets...")
        
        # Buka gambar
        img = Image.open(logo_path)
        
        # Konversi ke RGBA jika belum
        if img.mode != 'RGBA':
            img = img.convert('RGBA')
        
        print("✅ Logo berhasil diproses")
        
        # Android icons
        print("\n📱 Membuat icon Android...")
        android_sizes = {
            'mipmap-mdpi': 48,
            'mipmap-hdpi': 72,
            'mipmap-xhdpi': 96,
            'mipmap-xxhdpi': 144,
            'mipmap-xxxhdpi': 192
        }
        
        for folder, size in android_sizes.items():
            resized_img = img.resize((size, size), Image.Resampling.LANCZOS)
            output_path = f"android/app/src/main/res/{folder}/ic_launcher.png"
            os.makedirs(os.path.dirname(output_path), exist_ok=True)
            resized_img.save(output_path, 'PNG')
            print(f"  ✓ {size}x{size} - {output_path}")
        
        # Web icons
        print("\n🌐 Membuat icon Web...")
        web_sizes = {
            'favicon.png': 32,
            'icons/Icon-192.png': 192,
            'icons/Icon-512.png': 512
        }
        
        for filename, size in web_sizes.items():
            resized_img = img.resize((size, size), Image.Resampling.LANCZOS)
            output_path = f"web/{filename}"
            os.makedirs(os.path.dirname(output_path), exist_ok=True)
            resized_img.save(output_path, 'PNG')
            print(f"  ✓ {size}x{size} - {output_path}")
        
        # iOS icons
        print("\n🍎 Membuat icon iOS...")
        ios_sizes = {
            'Icon-App-20x20@1x.png': 20,
            'Icon-App-20x20@2x.png': 40,
            'Icon-App-20x20@3x.png': 60,
            'Icon-App-29x29@1x.png': 29,
            'Icon-App-29x29@2x.png': 58,
            'Icon-App-29x29@3x.png': 87,
            'Icon-App-40x40@1x.png': 40,
            'Icon-App-40x40@2x.png': 80,
            'Icon-App-40x40@3x.png': 120,
            'Icon-App-60x60@2x.png': 120,
            'Icon-App-60x60@3x.png': 180,
            'Icon-App-76x76@1x.png': 76,
            'Icon-App-76x76@2x.png': 152,
            'Icon-App-83.5x83.5@2x.png': 167,
            'Icon-App-1024x1024@1x.png': 1024
        }
        
        ios_icon_path = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
        os.makedirs(ios_icon_path, exist_ok=True)
        
        for filename, size in ios_sizes.items():
            resized_img = img.resize((size, size), Image.Resampling.LANCZOS)
            output_path = os.path.join(ios_icon_path, filename)
            resized_img.save(output_path, 'PNG')
            print(f"  ✓ {size}x{size} - {filename}")
        
        # Update Contents.json untuk iOS
        contents_json = {
            "images": [
                {"filename": "Icon-App-20x20@1x.png", "idiom": "iphone", "scale": "1x", "size": "20x20"},
                {"filename": "Icon-App-20x20@2x.png", "idiom": "iphone", "scale": "2x", "size": "20x20"},
                {"filename": "Icon-App-20x20@3x.png", "idiom": "iphone", "scale": "3x", "size": "20x20"},
                {"filename": "Icon-App-29x29@1x.png", "idiom": "iphone", "scale": "1x", "size": "29x29"},
                {"filename": "Icon-App-29x29@2x.png", "idiom": "iphone", "scale": "2x", "size": "29x29"},
                {"filename": "Icon-App-29x29@3x.png", "idiom": "iphone", "scale": "3x", "size": "29x29"},
                {"filename": "Icon-App-40x40@1x.png", "idiom": "iphone", "scale": "1x", "size": "40x40"},
                {"filename": "Icon-App-40x40@2x.png", "idiom": "iphone", "scale": "2x", "size": "40x40"},
                {"filename": "Icon-App-40x40@3x.png", "idiom": "iphone", "scale": "3x", "size": "40x40"},
                {"filename": "Icon-App-60x60@2x.png", "idiom": "iphone", "scale": "2x", "size": "60x60"},
                {"filename": "Icon-App-60x60@3x.png", "idiom": "iphone", "scale": "3x", "size": "60x60"},
                {"filename": "Icon-App-76x76@1x.png", "idiom": "ipad", "scale": "1x", "size": "76x76"},
                {"filename": "Icon-App-76x76@2x.png", "idiom": "ipad", "scale": "2x", "size": "76x76"},
                {"filename": "Icon-App-83.5x83.5@2x.png", "idiom": "ipad", "scale": "2x", "size": "83.5x83.5"},
                {"filename": "Icon-App-1024x1024@1x.png", "idiom": "ios-marketing", "scale": "1x", "size": "1024x1024"}
            ],
            "info": {"author": "xcode", "version": 1}
        }
        
        contents_path = os.path.join(ios_icon_path, "Contents.json")
        with open(contents_path, 'w') as f:
            json.dump(contents_json, f, indent=2)
        print(f"  ✓ Contents.json diupdate")
        
        # Windows icons
        print("\n💻 Membuat icon Windows...")
        windows_sizes = {
            'app_icon_16.png': 16,
            'app_icon_32.png': 32,
            'app_icon_64.png': 64,
            'app_icon_128.png': 128,
            'app_icon_256.png': 256,
            'app_icon_512.png': 512,
            'app_icon_1024.png': 1024
        }
        
        windows_icon_path = "windows/runner/resources"
        os.makedirs(windows_icon_path, exist_ok=True)
        
        for filename, size in windows_sizes.items():
            resized_img = img.resize((size, size), Image.Resampling.LANCZOS)
            output_path = os.path.join(windows_icon_path, filename)
            resized_img.save(output_path, 'PNG')
            print(f"  ✓ {size}x{size} - {filename}")
        
        print("\n🎉 SELESAI! Semua icon aplikasi berhasil diupdate!")
        print("\n📋 Ringkasan:")
        print("  📱 Android: android/app/src/main/res/mipmap-*/ic_launcher.png")
        print("  🍎 iOS: ios/Runner/Assets.xcassets/AppIcon.appiconset/")
        print("  🌐 Web: web/favicon.png dan web/icons/")
        print("  💻 Windows: windows/runner/resources/")
        print("\n🚀 Sekarang Anda bisa build aplikasi dengan icon baru!")
        
        return True
        
    except Exception as e:
        print(f"❌ Error: {e}")
        return False

if __name__ == "__main__":
    create_all_icons() 