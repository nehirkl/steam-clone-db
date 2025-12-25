# 🎮 Steam Clone Database Project

Bu proje, bir oyun platformunun temel veritabanı yapısını simüle etmek amacıyla PostgreSQL kullanılarak geliştirilmiştir.

## 📊 Veritabanı Şeması
Proje kapsamında aşağıdaki temel tablolar oluşturulmuştur:
* **Kullanıcılar:** Kullanıcı bilgileri.
* **Oyunlar:** Mağazadaki oyunların listesi.
* **Kütüphane:** Kullanıcı-Oyun eşleşmesi.
* **Sepet:** Kullanıcıların mevcut sepeti.
* **Kategoriler**: Oyunların ait olduğu kategoriler.
* **Yayıncılar**: Oyunları yayınlayan şirketler ve bilgileri.
* **Ülkeler**: Kullanıcıların ve oyunların ilgili olduğu ülkeler.
* **Oyun_yorumları**: Oyunlara gelen kullanıcı yorumları.
* **Arkadaşlıklar**: Kullanıcılar arasındaki bağlantılar ve ilişkiler.
* **Başarımlar**: Oyun görevlerinin tamamlanma durumuna göre sistemin atadığı başarım ilerlemesi kayıtları.


## 🛠️ Kurulum
1. PostgreSQL'de `steamclone_db` adında bir veritabanı oluşturun.
2. Klasördeki SQL dosyasını Query Tool ile çalıştırın.
