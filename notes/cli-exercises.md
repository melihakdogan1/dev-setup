# Ödev 1.2: Linux CLI ile Büyük Veri Manipülasyonu

- **Kullanılan Veri Seti:** [Amazon Products Dataset (Kaggle)](https://www.kaggle.com/datasets/joyshil0599/a-comprehensive-dataset-of-100k-amazon-products)
- **Dosya Yolu:** `data/amazon_mobile.csv`

---

## Görev 1. Satır Sayısını Bulma

```bash
# Toplam satır sayısı
wc -l data/amazon_mobile.csv
# Çıktı: 6975 data/amazon_mobile.csv

# Başlık hariç gerçek kayıt sayısı
tail -n +2 data/amazon_mobile.csv | wc -l
# Çıktı: 6974
```

## Görev 2. Üçüncü Kolonun Tekil Değerlerini Frekansa Göre Sıralama

```bash
# Üçüncü kolondaki kategorilerin frekans dağılımı:
tail -n +2 data/amazon_mobile.csv | cut -d',' -f3 | sort | uniq -c | sort -nr | head -n 5
# Çıktı: 601 "1
#        427 1
#        410 2
#        247  Marvel - Enamel Captain America Shield"
#        150 3
```

## Görev 3. Koşullu Filtreleme(awk)

```bash
# Başlığı yeni dosyaya aktar
head -n 1 data/amazon_mobile.csv > data/filtered_mobiles.csv

# 4. kolon puanı > 4.0 olan satırları ekle
awk -F',' 'NR > 1 && $4 > 4.0 {print $0}' data/amazon_mobile.csv >> data/filtered_mobiles.csv

# Filtrelenen satır sayısı doğrulaması
wc -l data/filtered_mobiles.csv
# Çıktı: 4828 data/filtered_mobiles.csv
```
## Görev 4. İki Dosyayı ID Üzerinden Birleştirme(join)

```bash
# 1. Dosya: ID ve Urun Adi
tail -n +2 data/amazon_mobile.csv | cut -d',' -f1,2 | sort -t',' -k1,1 | head -n 50 > data/file1.csv

# 2. Dosya: ID ve Rating
tail -n +2 data/amazon_mobile.csv | cut -d',' -f1,4 | sort -t',' -k1,1 | head -n 50 > data/file2.csv

# Ortak ID üzerinden birleştirme
join -t',' -1 1 -2 1 data/file1.csv data/file2.csv > data/joined.csv

# Doğrulama
head -n 3 data/joined.csv
# Çıktı: "1 Pack Compatible with Samsung Watch Charger,Galaxy Watch 5/4 Charger Cable Dock USB Replacement for Samsung Galaxy Watch 5/5 Pro/4/4 Classic/3/Active 2/Active",637
#"10 PCS USB 2.0 A Male to A Female Extension 28 OR 24AWG Cable (Gold Plated) White 1.5-Feet, CNE607535","1
#"10 PCS USB 2.0 A Male to A Female Extension 28 OR 24AWG Cable 1.5 Feet, CNE607795",1
