# EkoGökhan - Gelişmiş Şehir İçi Ulaşım Rehberi

EkoGökhan, Türkiye genelindeki birçok şehir için gerçek zamanli toplu taşıma hat sorgulama, güzergah planlama, canlı araç takibi ve toplu taşıma kartı (Kentkart) bakiye sorgulama işlemlerini tek bir çatıda birleştiren gelişmiş ve modüler bir Progressive Web Application (PWA) ulaşım rehberidir.

## Temel Özellikler

1. **Çoklu Şehir ve Bölge Desteği**: Kocaeli, Muğla, Adana, Antalya, Çanakkale, Burdur, Edirne, Safranbolu, Sivas, Yozgat ve daha birçok ilin toplu taşıma durak ve güzergah verilerini barındırır.
2. **Gerçek Zamanlı Araç Takibi**: Seçilen hatta hizmet veren otobüs, tramvay, metro, vapur ve teleferik gibi farklı ulaşım araçlarının harita üzerindeki anlık konumlarını ve hareket yönlerini canlı olarak gösterir.
3. **Akıllı Rota Bulucu ve Aktarma Planlayıcı**: Kullanıcıların harita üzerinde seçtiği başlangıç ve bitiş noktaları arasında en hızlı doğrudan veya aktarmalı ulaşım rotalarını hesaplar. Alternatif güzergahları ve tahmini yürüme mesafelerini listeler.
4. **Etkileşimli Durak Monitörü**: Durak bazlı sorgulamalarda, durağa yaklaşmakta olan aktif araçları kalan durak sayısı ve metre cinsinden mesafe bilgisi ile birlikte akici animasyonlar eşliğinde sunar.
5. **Kentkart Entegrasyonu**: Kullanıcıların toplu taşıma kart numaralarını kaydederek anlık bakiye sorgulama ve geçmiş kullanım detaylarını inceleme imkanı tanır.
6. **Çevre Durak ve Bayi Haritası**: Leaflet.js altyapısıyla, kullanıcının mevcut konumu çevresindeki durakları, kart dolum bayilerini (kiosk) ve önemli noktaları harita katmanları üzerinde listeler.
7. **PWA (Progressive Web Application) Altyapısı**: Service Worker yardımıyla yüklenebilir uygulama desteği sunar, mobil cihazlarda yerel bir uygulama gibi tam ekran ve yüksek performansla çalışır.

## Proje Yapısı

Proje, her biri belirli bir işlevi yerine getiren bağımsız ve modüler web sayfalarından ve merkezi bir veri katmanından oluşur:

* **ekoarama/**: Uygulamanın ana giriş ekranıdır. Şehir seçimi, hat arama, Kentkart bakiye sorgulama ve yakındaki durakların listelenmesi bu sayfadan yapılır.
* **ekobul/**: Kullanıcıların harita üzerinden seçtiği iki nokta arasında otomatik rota bulma ve aktarma planlaması yapan arama motorudur.
* **ekodata/**: Tüm sistemin veri merkezidir. Şehirlerin durak (`stops/`) ve güzergah (`routes/`) JSON verilerini, veri yükleyici yardımcı scriptleri ve araç modellerini barındırır.
* **ekodata/index.html**: Veri yapılarını incelemek, durak/rota dosyalarını canlı olarak okumak ve indirmek için tasarlanmış gelişmiş ve modern bir dosya gezgini panelidir.
* **ekogokhan/**: Uygulama kök dizininden ana arama ekranına (`ekoarama/`) yönlendirme yapan geçiş sayfasıdır.
* **ekoharita/**: Kullanıcının anlık konumunu merkez alarak yakındaki durakları, kart dolum noktalarını ve önemli yerleri harita üzerinde canlı olarak gösteren modülüdür.
* **ekorota/**: Belirli bir hattın güzergah çizgisini harita üzerinde çizen ve o hatta hareket eden araçları anlık konum güncellemeleriyle animasyonlu olarak takip eden modülüdür.
* **ekostop/**: Belirli bir durağa ait canlı yaklaşan otobüs panosudur. Harita desteği ve hat detaylarına geçiş bağlantıları içerir.

## Kullanılan Teknolojiler

* **Arayüz ve Tasarım**: HTML5, Vanilla CSS3 (modern cam morfizasyonu, değişken karanlık mod ve duyarlı responsive tasarımlar), Google Fonts (Rubik, Outfit, JetBrains Mono) ve Font Awesome 6.
* **Harita ve Konum Servisleri**: Leaflet.js altyapısı, Google Maps ve OpenStreetMap harita katmanları (Yol, Uydu, Arazi görselleştirmeleri), HTML5 Geolocation API.
* **Veri ve Ağ İletişimi**: Axios (Kentkart API sorguları için), anlık durum takibi için anlık Kentkart JSON servisleri ve yerel olarak depolanan statik JSON-lines veri setleri.
* **Mobil Entegrasyon**: Progressive Web App (PWA) Manifest dosyası, Service Worker ve iOS/Apple PWA meta etiketleri.

## Kurulum ve Yerel Çalıştırma

Proje tamamen statik dosyalardan (HTML, CSS ve JavaScript) oluştuğu için herhangi bir derleme adımı gerektirmez. Yerel makinenizde çalıştırmak için aşağıdaki yöntemlerden birini kullanabilirsiniz:

### Python HTTP Sunucusu ile
Proje kök dizininde bir terminal açıp aşağıdaki komutu çalıştırın:
```bash
python -m http.server 8000
```
Ardından tarayıcınızdan `http://localhost:8000/ekogokhan/` adresine gidin.

### Node.js http-server ile
Node.js yüklü ise terminalde şu komutu çalıştırın:
```bash
npx http-server -p 8000
```

### VS Code Live Server ile
VS Code kullanıyorsanız, projenin kök dizinini açıp sağ tıklayarak "Open with Live Server" seçeneğini kullanabilirsiniz.

## Lisans

Bu proje Gökhan Özen tarafından geliştirilmiştir. Tüm hakları saklıdır.
