# 🍎 AI ile Profesyonel macOS Uygulama Geliştirme: Ustalık Rehberi

Bu rehber, **hiçbir teknik detayı atlamadan**, bir AI Coding Assistant (Yapay Zeka Kodlama Asistanı) ile sıfırdan App Store'a kabul edilen profesyonel bir macOS uygulaması geliştirmenin **kesin ve en ayrıntılı** yol haritasıdır.

---

## 📋 İÇİNDEKİLER

1.  [BÖLÜM 1: Mutlak Hazırlık (Başlamadan Önce)](#bölüm-1-mutlak-hazırlık-başlamadan-önce)
2.  [BÖLÜM 2: Modern Proje Mimarisi Kurulumu](#bölüm-2-modern-proje-mimarisi-kurulumu)
3.  [BÖLÜM 3: AI ile Kodlama Stratejisi](#bölüm-3-ai-ile-kodlama-stratejisi)
4.  [BÖLÜM 4: Görsel Kimlik ve Icon Mühendisliği](#bölüm-4-görsel-kimlik-ve-icon-mühendisliği)
5.  [BÖLÜM 5: Kritik Ayarlar (İmzalama, Sandbox, İzinler)](#bölüm-5-kritik-ayarlar-imzalama-sandbox-izinler)
6.  [BÖLÜM 6: Derleme ve Arşivleme (Build & Archive)](#bölüm-6-derleme-ve-arşivleme-build--archive)
7.  [BÖLÜM 7: App Store Connect ve Dijital Vitrin](#bölüm-7-app-store-connect-ve-dijital-vitrin)
8.  [BÖLÜM 8: Yükleme ve İncelemeye Gönderme](#bölüm-8-yükleme-ve-incelemeye-gönderme)
9.  [BÖLÜM 9: Güncelleme Döngüsü (Update Cycle)](#bölüm-9-güncelleme-döngüsü-update-cycle)
10. [BÖLÜM 10: TestFlight ile Beta Testing](#bölüm-10-testflight-ile-beta-testing)
11. [BÖLÜM 11: Privacy Policy (Gizlilik Politikası)](#bölüm-11-privacy-policy-gizlilik-politikası)
12. [BÖLÜM 12: Fiyatlandırma ve Bölge Ayarları](#bölüm-12-fiyatlandırma-ve-bölge-ayarları)
13. [BÖLÜM 13: App Review Süreci](#bölüm-13-app-review-süreci)
14. [BÖLÜM 14: Red (Rejection) Senaryoları](#bölüm-14-red-rejection-senaryoları)
15. [BÖLÜM 15: Yayın Sonrası Yönetim](#bölüm-15-yayın-sonrası-yönetim)
16. [BÖLÜM 16: Çoklu Dil Desteği (Localization)](#bölüm-16-çoklu-dil-desteği-localization)
17. [BÖLÜM 17: DMG Oluşturma (Doğrudan Dağıtım)](#bölüm-17-dmg-oluşturma-doğrudan-dağıtım)
18. [EK: Sorun Giderme Sözlüğü](#ek-sorun-giderme-sözlüğü)

---

## BÖLÜM 1: Mutlak Hazırlık (Başlamadan Önce)

Bu araçlar olmadan yola çıkmayın. Hepsini bir kez kuracaksınız.

### 1.1. Apple Developer Hesabı
*   **Nedir:** App Store'a uygulama yüklemek için zorunludur.
*   **Maliyet:** Yıllık $99.
*   **Nasıl:** [developer.apple.com](https://developer.apple.com) adresinden "Enroll" diyerek kaydolun.
*   **Kritik Bilgi:** Hesabınız onaylandıktan sonra **Team ID**'nizi (Örn: `A5MK8Y4G2L`) bir yere not edin. Bunu `Membership` sayfasında bulabilirsiniz.

### 1.2. Xcode (Ana Fabrika)
*   **Nedir:** Apple'ın resmi geliştirme ortamı.
*   **Nasıl:** Mac App Store'dan indirin. Boyutu büyüktür (10GB+), inmesi zaman alır.
*   **İlk Açılış:** İndirdikten sonra bir kez açın ve gerekli bileşenlerin (Components) yüklenmesine izin verin.

### 1.3. Homebrew (Alet Çantası)
*   **Nedir:** Mac için eksik paket yöneticisi. Terminal araçlarını kurar.
*   **Kurulum:** Terminal'i açın ve şu komutu yapıştırın:
    ```bash
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    ```

### 1.4. Yardımcı Araçlar (Olmazsa Olmazlar)
Terminal'de şu komutu çalıştırarak gerekli araçları kurun:
```bash
brew install xcodegen imagemagick
```
*   **xcodegen:** Proje dosyası (`.xcodeproj`) sorunlarını kökten çözer. Dosyaları metin tabanlı (`project.yml`) yönetmenizi sağlar.
*   **imagemagick:** Icon kalitesini bozmadan boyutlandırmak için dünyadaki en iyi araçtır.

---

## BÖLÜM 2: Modern Proje Mimarisi Kurulumu

Klasik "File > New Project" yöntemini unutun. AI ile çalışırken **dosya tabanlı yönetim** en iyisidir.

### 2.1. Klasör Yapısı
Masaüstünde projeniz için bir klasör açın (Örn: `VacuumApp`) ve içine şu boş klasörleri oluşturun:

```text
VacuumApp/
├── Sources/          (Tüm kodlar buraya)
│   └── App/          (Uygulama kodları)
└── Resources/        (Resimler, sesler, iconlar buraya)
```

### 2.2. `project.yml` (Projenin Beyni)
Ana klasörde `project.yml` adında bir dosya oluşturun. Bu dosya projenin her şeyini yönetir. İçeriği şöyle olmalıdır:

```yaml
name: VacuumApp  # Uygulamanın Xcode'daki ve cihazdaki adı
options:
  bundleIdPrefix: com.sirketiniz  # Kendi domain tersiniz
  deploymentTarget:
    macOS: "13.0"  # En düşük hangi sürümde çalışsın?
  developmentTeam: A5MK8Y4G2L  # BURAYA KENDİ TEAM ID'NİZİ YAZIN!
targets:
  VacuumApp:
    type: application
    platform: macOS
    sources:
      - path: Sources
    settings:
      base:
        PRODUCT_BUNDLE_IDENTIFIER: com.sirketiniz.VacuumApp
        INFOPLIST_FILE: Info.plist
        CODE_SIGN_ENTITLEMENTS: VacuumApp.entitlements
        MARKETING_VERSION: 1.0.0
        CURRENT_PROJECT_VERSION: 1
        CODE_SIGN_STYLE: Automatic
        ENABLE_HARDENED_RUNTIME: YES
        ASSETCATALOG_COMPILER_APPICON_NAME: AppIcon
```

### 2.3. Projeyi Oluşturma (Generate)
Herhangi bir ayar değiştirdiğinizde veya yeni dosya eklediğinizde Terminal'de şu komutu çalıştırın:
```bash
xcodegen generate
```
Bu komut size tertemiz bir `VacuumApp.xcodeproj` dosyası üretir.

---

## BÖLÜM 3: AI ile Kodlama Stratejisi

### 3.1. İlk Prompt (Başlangıç Vuruşu)
AI'ya (Cursor/Windsurf) projenin temelini attırın:
> "Sources/App klasörü altında SwiftUI kullanarak bir macOS menü çubuğu (menu bar) uygulaması başlat. `App.swift` ve `ContentView.swift` dosyalarını oluştur. Uygulama açıldığında menü çubuğunda bir ikon görünsün, tıklayınca 'Quit' butonu olan bir popover açılsın."

### 3.2. Dosya Yönetimi
*   Asla tüm kodu tek dosyaya yazdırmayın.
*   AI'ya: "Bu özelliği yeni bir dosyada, `Sources/App/Features/` altında oluştur" diyerek düzenli gitmesini sağlayın.

---

## BÖLÜM 4: Görsel Kimlik ve Icon Mühendisliği

App Store reddedilme sebeplerinin başında kötü iconlar gelir.

### 4.1. Icon Tasarımı
*   **Boyut:** 1024x1024 piksel.
*   **Format:** PNG (Şeffaflık destekli).
*   **İçerik:** Kenarlardan taşmayan, tam ortalanmış tasarım. macOS iconları "squircle" (yuvarlak kare) şeklindedir ama siz **tam kare** yapın, Apple onu otomatik kırpar.

### 4.2. Asset Catalog Kurulumu
Xcode iconları `Assets.xcassets` klasöründe arar.
1.  `Sources/App/Resources/` altına `Assets.xcassets` klasörü açın.
2.  İçine `AppIcon.appiconset` klasörü açın.
3.  1024x1024 boyutundaki ana iconunuzu buraya `master_1024.png` adıyla koyun.

### 4.3. Kaliteli Icon Üretimi (Sihirli Komut)
Iconların bulanık olmaması için Terminal'de şu komutla ImageMagick kullanın:

```bash
cd Sources/App/Resources/Assets.xcassets/AppIcon.appiconset
# Önce master'ı temizle
magick master_1024.png -quality 100 master_fixed.png
mv master_fixed.png master_1024.png
# Tüm boyutları üret
magick master_1024.png -resize 16x16 icon_16x16.png
magick master_1024.png -resize 32x32 icon_16x16@2x.png
magick master_1024.png -resize 32x32 icon_32x32.png
magick master_1024.png -resize 64x64 icon_32x32@2x.png
magick master_1024.png -resize 128x128 icon_128x128.png
magick master_1024.png -resize 256x256 icon_128x128@2x.png
magick master_1024.png -resize 256x256 icon_256x256.png
magick master_1024.png -resize 512x512 icon_256x256@2x.png
magick master_1024.png -resize 512x512 icon_512x512.png
magick master_1024.png -resize 1024x1024 icon_512x512@2x.png
```

---

## BÖLÜM 5: Kritik Ayarlar (İmzalama, Sandbox, İzinler)

App Store'un en katı olduğu bölüm burasıdır.

### 5.1. App Sandbox (Güvenli Alan)
Uygulamanızın sistemin her yerine erişmesini engellemek zorundasınız.
1.  Ana dizinde `VacuumApp.entitlements` dosyası oluşturun.
2.  İçine şunu yapıştırın:
    ```xml
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
    <plist version="1.0">
    <dict>
        <key>com.apple.security.app-sandbox</key>
        <true/>
        <key>com.apple.security.files.user-selected.read-only</key>
        <true/>
    </dict>
    </plist>
    ```

### 5.2. Info.plist Ayarları
Uygulamanın kimlik kartıdır. Ana dizinde `Info.plist` oluşturun.
*   **Şifreleme Sorusu:** Her yüklemede sorulmaması için şunu ekleyin:
    ```xml
    <key>ITSAppUsesNonExemptEncryption</key>
    <false/>
    ```
*   **Kategori:** Uygulamanın kategorisini (Utility vb.) burada belirtin.

---

## BÖLÜM 6: Derleme ve Arşivleme (Build & Archive)

Uygulamayı paketleme zamanı.

1.  **Temiz Başlangıç:**
    ```bash
    xcodegen generate
    open VacuumApp.xcodeproj
    ```
2.  **Xcode İçinde:**
    *   Üstteki cihaz seçim menüsünden **"Any Mac (Apple Silicon, Intel)"** veya **"My Mac"** seçin.
    *   Menüden **Product > Clean Build Folder** yapın.
3.  **Arşivleme:**
    *   Menüden **Product > Archive** seçin.
    *   İşlem bitince **Organizer** penceresi açılır.
4.  **Kontrol:**
    *   Oluşan arşivin Type kısmında **"macOS App Archive"** yazmalıdır.
    *   Eğer "Generic Xcode Archive" yazıyorsa bir şeyler yanlıştır (genelde dosya yolları veya proje ayarları).

---

## BÖLÜM 7: App Store Connect ve Dijital Vitrin

Uygulamanızı dünyaya sunacağınız yer.

1.  [appstoreconnect.apple.com](https://appstoreconnect.apple.com) adresine girin.
2.  **My Apps > (+)** butonu ile yeni uygulama oluşturun.
3.  **Bundle ID:** `project.yml`'da belirlediğiniz ID'yi (Örn: `com.sirketiniz.VacuumApp`) seçin.
4.  **Metadata:**
    *   **Privacy Policy URL:** Bir web siteniz yoksa, GitHub Gist veya Notion sayfası linki verebilirsiniz.
    *   **Support URL:** İletişim formunuzun linki.
5.  **Ekran Görüntüleri (Screenshots):**
    *   En az 1 adet zorunludur.
    *   Çözünürlük: **1280x800** (13 inç MacBook) veya **2880x1800** (15 inç MacBook) olmalıdır.
    *   İpucu: Uygulamanın ekran görüntüsünü alıp güzel bir arka plan üzerine yerleştirin.

---

## BÖLÜM 8: Yükleme ve İncelemeye Gönderme

### 8.1. Xcode'dan Yükleme
1.  Organizer penceresinde arşivinizi seçin.
2.  Sağdaki mavi **"Distribute App"** butonuna basın.
3.  **App Store Connect > Upload > Automatically manage signing** seçenekleriyle ilerleyin.
4.  Yeşil tik ✅ görüp "Upload Successful" diyene kadar bekleyin.

### 8.2. Web'den Gönderme
1.  App Store Connect sayfasına dönün.
2.  Uygulamanızın sayfasında **"Add Build"** kısmına gelin.
3.  Az önce yüklediğiniz versiyonu seçin (Görünmesi 5-10 dk sürebilir).
4.  Sağ üstten **"Save"** ve sonra **"Submit for Review"** deyin.

---

## BÖLÜM 9: Güncelleme Döngüsü (Update Cycle)

Uygulamanızı geliştirdiniz ve yeni versiyon atacaksınız.

1.  **Versiyon Yükseltme:**
    `project.yml` dosyasını açın:
    *   `MARKETING_VERSION`: `1.0.0` -> `1.0.1` yapın.
    *   `CURRENT_PROJECT_VERSION`: `1` -> `2` yapın.
2.  **Yeniden Oluşturma:**
    ```bash
    xcodegen generate
    ```
3.  **Tekrar Arşivle ve Yükle:** Bölüm 6 ve 8'i tekrarlayın.
4.  **Web'de:**
    *   Sol menüden **(+) Version** diyerek `1.0.1` oluşturun.
    *   "What's New" kısmına yenilikleri yazın.
    *   Yeni build'i seçip gönderin.

---

## BÖLÜM 10: TestFlight ile Beta Testing

App Store'a göndermeden önce uygulamanızı gerçek kullanıcılarla test edin.

### 10.1. TestFlight Nedir?
Apple'ın resmi beta test platformudur. Uygulamanızı 10.000'e kadar harici test kullanıcı ile paylaşabilirsiniz.

### 10.2. Beta Testi Hazırlama
1. Archive'ı Xcode'dan upload edin (normal süreç).
2. App Store Connect'te **TestFlight** sekmesine gidin.
3. Upload sonrası processing başlar (5-60 dakika arası).
4. Processing bitince "**Missing Compliance**" uyarısı çıkar. "**Manage**" diyerek şifreleme sorusunu cevaplayın (genelde "No encryption" seçersiniz).

### 10.3. Test Kullanıcı Ekleme
1. TestFlight sekmesinde **External Testing** kısmına gelin.
2. **+ Add Group** diyerek bir grup oluşturun (Örn: "Beta Testers").
3. **+ Add Testers** ile e-posta adresleri ekleyin.
4. Test kullanıcıları bir davet e-postası alır ve TestFlight uygulamasından uygulamanızı indirir.

---

## BÖLÜM 11: Privacy Policy (Gizlilik Politikası)

App Store, **her uygulama için gizlilik politikası URL'si zorunlu kılar**.

### 11.1. Basit Gizlilik Politikası Şablonu
Eğer uygulamanız kullanıcı verisi toplamıyorsa:

```markdown
# Privacy Policy for VacuumApp

Last updated: [Tarih]

VacuumApp does not collect, store, or share any personal information. 
All data processed by the app remains on your device.

For questions, contact: your.email@example.com
```

### 11.2. Nerede Host Edilir?
- **GitHub Gist:** Ücretsiz, hızlı. [gist.github.com](https://gist.github.com) adresinde oluşturup linki alın.
- **Notion:** Public sayfa olarak yayınlayıp linki paylaşın.
- **Kendi Siteniz:** Varsa ideal.

### 11.3. App Store Connect'e Ekleme
App Store Connect'teki uygulamanızın **Privacy Policy URL** kısmına bu linki yapıştırın.

---

## BÖLÜM 12: Fiyatlandırma ve Bölge Ayarları

### 12.1. Fiyat Belirleme
App Store Connect'te **Pricing and Availability** sekmesine gelin.
- **Free (Ücretsiz):** Çoğu ilk uygulama için önerilir.
- **Paid (Ücretli):** Fiyat seçin (Örn: $0.99, $4.99).
- **Freemium:** Ücretsiz yapıp içinde In-App Purchase ekleyin (ileri seviye).

### 12.2. Bölge Seçimi (Availability)
Hangi ülkelerde satılacağını seçin.
- **All Countries:** Varsayılan, en fazla erişim.
- **Belirli Ülkeler:** Vergi veya yasal nedenlerle bazı ülkeleri hariç tutabilirsiniz.

---

## BÖLÜM 13: App Review Süreci

Uygulamanızı gönderdikten sonra ne olur?

### 13.1. İnceleme Süre Tahmini
- **Normal:** 24-48 saat.
- **İlk Gönderim:** 2-5 gün sürebilir.
- **Tatil Dönemleri:** 1 haftaya kadar uzayabilir.

### 13.2. Durum Takibi
App Store Connect'te durumu görebilirsiniz:
1. **Waiting for Review:** Sırada bekliyor.
2. **In Review:** Aktif olarak inceleniyor (genelde 4-8 saat sürer).
3. **Pending Developer Release:** Onaylandı, siz yayınlayacaksınız.
4. **Ready for Sale:** Yayında! 🎉

### 13.3. Otomatik vs Manuel Yayın
- **Automatic Release:** Onay alır almaz otomatik yayınlanır.
- **Manual Release:** Onaylandıktan sonra siz **Release This Version** butonuna basarsınız. (Pazarlama kampanyası planlıyorsanız bu seçenek idealdir.)

---

## BÖLÜM 14: Red (Rejection) Senaryoları

Apple uygulamanızı reddederse panik yapmayın. En yaygın sebepler ve çözümleri:

### 14.1. En Sık Red Sebepleri

| Red Sebebi | Açıklama | Çözüm |
| :--- | :--- | :--- |
| **Guideline 2.1 - App Completeness** | Uygulama çöküyor veya eksik özellik var. | TestFlight ile test edin, stabil hale getirin. |
| **Guideline 2.3.1 - Metadata Rejection** | Ekran görüntüleri yanıltıcı. | Gerçek uygulama ekranlarıyla değiştirin. |
| **Guideline 4.0 - Design** | Arayüz macOS kılavuzlarına uymuyor. | SwiftUI veya AppKit ile native tasarım yapın. |
| **Guideline 5.1.1 - Privacy** | Gizlilik politikası eksik/hatalı. | Doğru URL ekleyin ve active olduğunu kontrol edin. |

### 14.2. Red Aldıysanız Yapılacaklar
1. **Resolution Center**'a gidin (App Store Connect içinde).
2. Apple'ın mesajını okuyun, hangi kılavuzu ihlal ettiğinizi anlayın.
3. Sorunu düzeltin.
4. **Yeni build upload etmeyin** (aynı versiyon numarasıyla düzeltme yapabiliyorsanız).
5. **Resubmit for Review** butonuna basın ve düzeltmeleri açıklayan bir not yazın.

---

## BÖLÜM 15: Yayın Sonrası Yönetim

Uygulamanız yayındayken takip etmeniz gerekenler.

### 15.1. Crash Raporları
1. Xcode'da **Window > Organizer > Crashes** sekmesine gidin.
2. Gerçek kullanıcıların crash raporlarını burada görürsünüz.
3. En sık olan crash'leri öncelikle düzeltin.

### 15.2. Kullanıcı Yorumları
App Store Connect'teki **Ratings and Reviews** kısmından yorumları okuyun. Kullanıcı geri bildirimlerine göre özellik ekleyin veya bug düzeltmeleri yapın.

### 15.3. Analytics
App Store Connect'te **Trends** ve **Metrics** kısmından:
- Günlük indirme sayısı
- Kullanıcı tutma oranı (Retention)
- Crash oranı
gibi verileri izleyin.

---

## BÖLÜM 16: Çoklu Dil Desteği (Localization)

Uygulamanızı birden fazla dilde sunmak.

### 16.1. Xcode'da Localization Ekleme
1. Xcode'da proje ayarlarına gidin.
2. **Info** sekmesinde **Localizations** kısmına gelin.
3. **+ Add Localization** diyerek diller ekleyin (Ör: Turkish, German).

### 16.2. Metin Çevirileri
1. AI'ya deyin: "`Localizable.strings` dosyası oluştur ve tüm metinleri buradan çek."
2. Her dil için ayrı `Localizable.strings (Turkish)` dosyası oluşturulur.
3. Çevirileri bu dosyalara yazın.

### 16.3. App Store Connect'te Dil Ekleme
**App Store Information** kısmında **+ Add Language** diyerek ek diller ekleyin. Her dil için açıklama ve ekran görüntüsü eklemeniz gerekir.

---

## BÖLÜM 17: DMG Oluşturma (Doğrudan Dağıtım)

App Store dışında (kendi sitenizden) satmak isterseniz DMG (Disk Image) oluşturmanız gerekir.

### 17.1. DMG Nedir?
macOS'te yazılım dağıtımının standart yoludur. Kullanıcı DMG'yi açar, uygulamanızı Applications klasörüne sürükler.

### 17.2. DMG Oluşturma
1. Uygulamanızı **Archive** edin.
2. Organizer'dan **Distribute App > Copy App** seçin.
3. `.app` dosyasını bir klasöre kaydedin.
4. Terminal'de şu komutu çalıştırın:
   ```bash
   hdiutil create -volname "VacuumApp" -srcfolder /path/to/VacuumApp.app -ov -format UDZO VacuumApp.dmg
   ```
5. Oluşan `VacuumApp.dmg` dosyasını sitenizden sunun.

### 17.3. Notarization (Onaylama)
macOS Catalina ve sonrası için DMG'lerin Apple tarafından onaylanması şarttır. Aksi takdirde kullanıcılar "zararlı yazılım" uyarısı alır.
```bash
xcrun notarytool submit VacuumApp.dmg --apple-id "your@email.com" --team-id "TEAM_ID" --password "app-specific-password" --wait
```

---

## EK: Sorun Giderme Sözlüğü

| Hata Mesajı | Anlamı | Çözüm |
| :--- | :--- | :--- |
| **"No Team Found"** | Xcode geliştirici hesabınızı bulamıyor. | `project.yml`'a doğru `developmentTeam` ID'sini ekleyin. |
| **"App sandbox not enabled"** | Güvenlik ayarı kapalı. | `VacuumApp.entitlements` dosyasını oluşturup `project.yml`'a bağlayın. |
| **"Generic Xcode Archive"** | Arşiv bozuk veya eksik dosya var. | `xcodegen generate` yapın, `Sources` klasörünü kontrol edin. |
| **"Invalid Image Path"** | Icon dosyası bulunamadı. | `Assets.xcassets` yapısını ve `Contents.json` dosyasını kontrol edin. |
| **"Asset validation failed"** | Icon formatı yanlış. | ImageMagick ile dosyaları gerçek PNG'ye dönüştürün. |

---

**🚀 Tebrikler!** Artık profesyonel bir macOS geliştirme sürecine hakimsiniz. Bu rehberdeki adımları takip ettiğiniz sürece teknik sorunlarla boğuşmak yerine fikrinize odaklanabilirsiniz.
