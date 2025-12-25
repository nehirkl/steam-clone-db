CREATE TABLE kategoriler(
	kategori_id serial primary key, 
	kategori_adi varchar(50) NOT NULL UNIQUE, 
	aciklama text);
	
CREATE TABLE yayincilar(
	yayinci_id serial primary key, 
	yayinci_adi varchar(100) NOT NULL,
	websitesi varchar(200),
	merkez_ofis varchar(100));

CREATE TABLE ulkeler(
	ulke_id serial primary key, 
	ulke_adi varchar(100) NOT NULL UNIQUE,
	para_birimi varchar(10) NOT NULL);

CREATE TABLE kullanicilar( 
	kullanici_id serial primary key,
	kullanici_adi varchar(50) NOT NULL UNIQUE,
	email varchar(100) NOT NULL UNIQUE,
	sifre varchar(250) NOT NULL,
	cuzdan_bakiyesi decimal(10,2) default(0.00),
	ulke_id integer REFERENCES ulkeler(ulke_id),
	kayit_tarihi date DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE oyunlar(
	oyun_id serial primary key, 
	oyun_adi varchar(100) NOT NULL,
	fiyat decimal(10,2) NOT NULL,
	cikis_tarihi date,
	kategori_id integer REFERENCES kategoriler(kategori_id),
	yayinci_id integer REFERENCES yayincilar(yayinci_id));

CREATE TABLE kutuphane(
	kutuphane_id serial primary key,
	kullanici_id integer REFERENCES kullanicilar(kullanici_id),
	oyun_id integer REFERENCES oyunlar(oyun_id),
	satin_alma_tarihi date DEFAULT CURRENT_TIMESTAMP,
	oynama_suresi decimal(10,2) DEFAULT(0.00));

CREATE TABLE oyun_yorumlari(
	yorum_id serial primary key,
	kullanici_id integer REFERENCES kullanicilar(kullanici_id),
	oyun_id integer REFERENCES oyunlar(oyun_id),
	yorum_metni text,
	puan integer,
	yayinlanma_tarihi date DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE sepet(
	sepet_id serial primary key,
	kullanici_id integer REFERENCES kullanicilar(kullanici_id),
	oyun_id integer REFERENCES oyunlar(oyun_id),
	ekleme_tarihi date DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE arkadasliklar(
	arkadaslik_id serial primary key,
	kullanici_id_1 integer REFERENCES kullanicilar(kullanici_id),
	kullanici_id_2 integer REFERENCES kullanicilar(kullanici_id),
	durum text,
	baslangic_tarihi date DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE basarimlar(
	basarim_id serial primary key,
	oyun_id integer REFERENCES oyunlar(oyun_id),
	basarim_adi text,
	zorluk_derecesi text);




