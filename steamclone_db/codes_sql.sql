SELECT ulke_id, SUM(cuzdan_bakiyesi) FROM kullanicilar GROUP BY ulke_id;

SELECT kategori_id, COUNT(oyun_id) FROM oyunlar GROUP BY kategori_id;

SELECT kategori_id, COUNT(kategori_id) FROM oyunlar group by kategori_id;

SELECT ulke_id, AVG(cuzdan_bakiyesi) FROM kullanicilar WHERE cuzdan_bakiyesi > 500 GROUP BY ulke_id;

SELECT ulke_id, SUM(cuzdan_bakiyesi) FROM kullanicilar GROUP BY ulke_id HAVING SUM(cuzdan_bakiyesi)  > 50;

SELECT kullanicilar.kullanici_adi, ulkeler.ulke_adi FROM kullanicilar INNER JOIN ulkeler ON kullanicilar.ulke_id = ulkeler.ulke_id;

SELECT oyunlar.oyun_adi, kategoriler.kategori_adi FROM oyunlar JOIN kategoriler ON oyunlar.kategori_id = kategoriler.kategori_id;

SELECT k.kullanici_adi, kt.oyun_id FROM kullanicilar k JOIN kutuphane kt ON k.kullanici_id = kt.kullanici_id;

SELECT o.oyun_adi, y.yayinci_adi FROM oyunlar o JOIN yayincilar y ON o.yayinci_id=y.yayinci_id;

SELECT o.oyun_adi, y.yayinci_adi, o.fiyat FROM oyunlar o JOIN yayincilar y ON o.yayinci_id=y.yayinci_id WHERE o.fiyat > 100;

SELECT y.yayinci_adi, o.oyun_adi FROM yayincilar y LEFT JOIN oyunlar o ON y.yayinci_id=o.yayinci_id;

SELECT y.yayinci_adi, COUNT(o.oyun_id) FROM yayincilar y LEFT JOIN oyunlar o ON y.yayinci_id=o.yayinci_id GROUP BY y.yayinci_adi;

SELECT k.kullanici_adi, kt.oyun_id FROM kullanicilar k LEFT JOIN kutuphane kt ON k.kullanici_id = kt.kullanici_id;

SELECT o.oyun_adi, k.kategori_adi FROM oyunlar o LEFT JOIN kategoriler k ON o.kategori_id = k.kategori_id ORDER BY o.oyun_adi ASC;

--ALTER TABLE kutuphane ADD CONSTRAINT fk_oyun_id FOREIGN KEY (oyun_id) REFERENCES oyunlar(oyun_id) ON DELETE CASCADE;

--ALTER TABLE kutuphane ADD CONSTRAINT fk_oyun_id_guncelle FOREIGN KEY (oyun_id) REFERENCES oyunlar(oyun_id) ON UPDATE CASCADE;

CREATE OR REPLACE FUNCTION karar(p_fiyat NUMERIC) RETURNS text 
AS $$ 
BEGIN IF p_fiyat > 100 THEN RETURN 'Pahalı'; 
ELSE RETURN 'Ucuz';
END IF;
END 
$$ LANGUAGE plpgsql; 

SELECT karar(150);

CREATE OR REPLACE FUNCTION kdv_ekle(p_fiyat NUMERIC)
RETURNS NUMERIC
AS $$ 
DECLARE son_fiyat NUMERIC;
BEGIN
	son_fiyat :=  p_fiyat * 1.20;
	RETURN son_fiyat;
END;
$$ 	LANGUAGE plpgsql;

SELECT kdv_ekle(100);

SELECT kdv_ekle(500);








