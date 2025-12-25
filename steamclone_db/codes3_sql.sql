--oyunlar tablosundan bir oyun silindiğinde log tutan fonksiyon.
CREATE OR REPLACE FUNCTION silme_logu_tut()
RETURNS TRIGGER 
AS $$
BEGIN
INSERT INTO silinenler_tablosu(oyun_adi)
VALUES (OLD.oyun_adi); 
RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_silme_kontrol
AFTER DELETE 
ON oyunlar
FOR EACH ROW 
EXECUTE FUNCTION silme_logu_tut();

----------------------------------------------------------------------------

CREATE VIEW ucuz_oyunlar AS
SELECT oyun_adi, fiyat
FROM oyunlar 
WHERE fiyat < 100;

SELECT * FROM ucuz_oyunlar;

----------------------------------------------------------------------------

CREATE OR REPLACE VIEW aksiyon_listesi AS
SELECT o.oyun_adi, k.kategori_adi
FROM oyunlar o
JOIN kategoriler k ON o.kategori_id = k.kategori_id
WHERE k.kategori_adi = 'Aksiyon';

SELECT * FROM aksiyon_listesi;
----------------------------------------------------------------------------
DROP VIEW ozet; 

CREATE OR REPLACE VIEW ozet AS
SELECT o.oyun_adi, k.kategori_adi, y.yayinci_adi 
FROM oyunlar o 
JOIN kategoriler k ON o.kategori_id = k.kategori_id
JOIN yayincilar y ON o.yayinci_id = y.yayinci_id;

SELECT * FROM ozet;

----------------------------------------------------------------------------

CREATE OR REPLACE VIEW yayinci_karne AS 
SELECT y.yayinci_adi, COUNT(o.oyun_id) AS oyun_sayisi, SUM(o.fiyat) AS toplam_deger
FROM oyunlar o 
JOIN yayincilar y ON o.yayinci_id = y.yayinci_id
GROUP BY y.yayinci_adi;

SELECT * FROM yayinci_karne;

----------------------------------------------------------------------------

CREATE OR REPLACE VIEW oyun_yayin_ozet AS 
SELECT o.oyun_adi, y.yayinci_adi FROM oyunlar o JOIN yayincilar y ON WHERE fiyat > 200;













