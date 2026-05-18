# EkoGokhan - Gelismis Sehir Ici Ulasim Rehberi

EkoGokhan, Turkiye genelindeki bircok sehir icin gercek zamanli toplu tasima hat sorgulama, guzergah planlama, canli arac takibi ve toplu tasima karti (Kentkart) bakiye sorgulama islemlerini tek bir catida birlestiren gelismis ve moduler bir Progressive Web Application (PWA) ulasim rehberidir.

## Temel Ozellikler

1. **Coklu Sehir ve Bolge Destegi**: Kocaeli, Mugla, Adana, Antalya, Canakkale, Burdur, Edirne, Safranbolu, Sivas, Yozgat ve daha bircok ilin toplu tasima durak ve guzergah verilerini barindirir.
2. **Gercek Zamanli Arac Takibi**: Secilen hatta hizmet veren otobus, tramvay, metro, vapur ve teleferik gibi farkli ulasim araclarinin harita uzerindeki anlik konumlarini ve hareket yonlerini canli olarak gosterir.
3. **Akilli Rota Bulucu ve Aktarma Planlayici**: Kullanicilarin harita uzerinde sectigi baslangic ve bitis noktalari arasinda en hizli dogrudan veya aktarmali ulasim rotalarini hesaplar. Alternatif guzergahlari ve tahmini yürüme mesafelerini listeler.
4. **Etkilesimli Durak Monitoru**: Durak bazli sorgulamalarda, duraga yaklasmakta olan aktif araclari kalan durak sayisi ve metre cinsinden mesafe bilgisi ile birlikte akici animasyonlar esliginde sunar.
5. **Kentkart Entegrasyonu**: Kullanicilarin toplu tasima kart numaralarini kaydederek anlik bakiye sorgulama ve gecmis kullanim detaylarini inceleme imkani tanir.
6. **Cevre Durak ve Bayi Haritasi**: Leaflet.js altyapisiyla, kullanicinin mevcut konumu cevresindeki duraklari, kart dolum bayilerini (kiosk) ve onemli noktalari harita katmanlari uzerinde listeler.
7. **PWA (Progressive Web Application) Altyapisi**: Service Worker yardimiyla yuklenebilir uygulama destegi sunar, mobil cihazlarda yerel bir uygulama gibi tam ekran ve yuksek performansla calisir.

## Proje Yapisi

Proje, her biri belirli bir islevi yerine getiren bagimsiz ve moduler web sayfalarindan ve merkezi bir veri katmanindan olusur:

* **ekoarama/**: Uygulamanin ana giris ekranidir. Sehir secimi, hat arama, Kentkart bakiye sorgulama ve yakindaki duraklarin listelenmesi bu sayfadan yapilir.
* **ekobul/**: Kullanicilarin harita uzerinden sectigi iki nokta arasinda otomatik rota bulma ve aktarma planlamasi yapan arama motorudur.
* **ekodata/**: Tum sistemin veri merkezidir. Sehirlerin durak (`stops/`) ve guzergah (`routes/`) JSON verilerini, veri yukleyici yardimci scriptleri ve arac modellerini barindirir.
* **ekodata/index.html**: Veri yapilarini incelemek, durak/rota dosyalarini canli olarak okumak ve indirmek icin tasarlanmis gelismis ve modern bir dosya gezgini panelidir.
* **ekogokhan/**: Uygulama kok dizininden ana arama ekranina (`ekoarama/`) yonlendirme yapan gecis sayfasidir.
* **ekoharita/**: Kullanicinin anlik konumunu merkez alarak yakindaki duraklari, kart dolum noktalarini ve onemli yerleri harita uzerinde canli olarak gosteren moduludur.
* **ekorota/**: Belirli bir hattin guzergah cizgisini harita uzerinde cizen ve o hatta hareket eden araclari anlik konum guncellemeleriyle animasyonlu olarak takip eden moduludur.
* **ekostop/**: Belirli bir duraga ait canli yaklasan otobus panosudur. Harita destegi ve hat detaylarina gecis baglantilari icerir.

## Kullanilan Teknolojiler

* **Arayuz ve Tasarim**: HTML5, Vanilla CSS3 (modern cam morfizasyonu, degisken karanlik mod ve duy kararli responsive tasarimlar), Google Fonts (Rubik, Outfit, JetBrains Mono) ve Font Awesome 6.
* **Harita ve Konum Servisleri**: Leaflet.js altyapisi, Google Maps ve OpenStreetMap harita katmanlari (Yol, Uydu, Arazi gorselemeleri), HTML5 Geolocation API.
* **Veri ve Ag Iletisimi**: Axios (Kentkart API sorgulari icin), anlik durum takibi icin anlik Kentkart JSON servisleri ve yerel olarak depolanan statik JSON-lines veri setleri.
* **Mobil Entegrasyon**: Progressive Web App (PWA) Manifest dosyasi, Service Worker ve iOS/Apple PWA meta etiketleri.

## Kurulum ve Yerel Calistirma

Proje tamamen statik dosyalardan (HTML, CSS ve JavaScript) olustugu icin herhangi bir derleme adimi gerektirmez. Yerel makinenizde calistirmak icin asagidaki yontemlerden birini kullanabilirsiniz:

### Python HTTP Sunucusu ile
Proje kok dizininde bir terminal acip asagidaki komutu calistirin:
```bash
python -m http.server 8000
```
Ardindan tarayicinizdan `http://localhost:8000/ekogokhan/` adresine gidin.

### Node.js http-server ile
Node.js yuklu ise terminalde su komutu calistirin:
```bash
npx http-server -p 8000
```

### VS Code Live Server ile
VS Code kullaniyorsaniz, projenin kok dizinini acip sag tiklayarak "Open with Live Server" secenegini kullanabilirsiniz.

## Lisans

Bu proje Gokhan Ozen tarafindan gelistirilmistir. Tum haklari saklidir.
