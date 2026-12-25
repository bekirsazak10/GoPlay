# Firebase Authentication kurulumu

Bu depo şu anda Firebase kullanmaz. Giriş, kayıt ve şifre sıfırlama ekranları yalnızca istemci tarafında form doğrulaması yapar.

## 1. Android uygulama kimliğini belirle

Depoda `android/` klasörü henüz bulunmuyor. Proje kökünde bir kez çalıştır:

```bash
flutter create --platforms=android .
```

Ardından `android/app/build.gradle.kts` (veya `android/app/build.gradle`) içindeki `applicationId` değerini kontrol et. Firebase Console'a Android uygulaması eklerken bu değeri aynen kullan.

## 2. Firebase projesini oluştur

1. https://console.firebase.google.com/ adresinde bir proje oluştur veya mevcut projeyi seç.
2. Projeye, önceki adımda bulduğun Android `applicationId` ile Android uygulaması ekle.
3. Firebase Console > Authentication > Sign-in method bölümünde **E-posta/Şifre** sağlayıcısını etkinleştir.
4. Gerekirse e-posta doğrulama ve şifre politikası ayarlarını belirle.

## 3. FlutterFire yapılandırması

FlutterFire CLI kurulu ve Firebase hesabında oturum açıkken proje kökünde çalıştır:

```bash
dart pub global activate flutterfire_cli
flutter pub add firebase_core firebase_auth
flutterfire configure
```

Komutun oluşturduğu `lib/firebase_options.dart` dosyasını ve Android için gereken Google Services yapılandırmasını projeye ekle. Bu dosyalardaki proje kimlikleri gerçek Firebase projesinden gelmelidir; örnek veya uydurma değer kullanma.

## 4. Uygulama entegrasyonu öncesi kontrol

- [ ] Android `applicationId` Firebase Console'daki uygulamayla eşleşiyor.
- [ ] E-posta/Şifre sağlayıcısı etkin.
- [ ] `firebase_options.dart` gerçek proje için üretildi.
- [ ] Android Google Services yapılandırması tamamlandı.
- [ ] `flutter pub get`, `flutter analyze` ve `flutter test` başarılı.

Bu kontroller tamamlandıktan sonra AuthScreen, Firebase Authentication servisine bağlanabilir. Firebase yapılandırması olmadan gerçek kayıt/giriş veya şifre sıfırlama başarılıymış gibi gösterilmemelidir.

## Güvenlik notu

Firebase istemci yapılandırması tek başına yetkilendirme sağlamaz. Firestore/Storage kullanılmaya başlandığında güvenli Security Rules yazılmalı; yönetici ayrıcalıkları veya servis hesabı anahtarları mobil uygulamaya kesinlikle eklenmemelidir.
