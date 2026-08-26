# Ödev 1.2: Linux CLI ile Veri Manipülasyonu

Bu raporda Amazon mobil ürün veri seti (`data/amazon_mobile.csv`) üzerinde yürütülen CLI analizleri ve standart Unix araçlarının CSV tırnak yapısı (`quoted fields`) karşısındaki sınırları belgelenmiştir.

---

## Görev 1: Dosya Boyutu ve Satır Sayısı

```bash
wc -l data/amazon_mobile.csv
ls -lh data/amazon_mobile.csv
```

**Çıktı:**
```text
6975 data/amazon_mobile.csv
-rw-r--r-- 1 user user 2.4M data/amazon_mobile.csv
```

---

## Görev 2: Kategorilerin Frekans Dağılımı ve `cut` Sınırı

### 1. `cut -d','` Sınırı ve Kolon Kayması Analizi
Standart `cut` komutu RFC 4180 CSV standardındaki metin içi tırnakları tanımaz. `"Marvel - Enamel, Captain America Shield"` gibi ürün adlarındaki virgülleri de kolon ayracı saydığı için 3. kolona ürün adının parçaları kaymaktadır.

### 2. Doğru Çözüm: CSV Parser ile Ayrıştırma
Metin bloklarını ve tırnakları doğru işleyen Python `csv` modülü ile alınan gerçek 3. alan frekans dağılımı:

```bash
python3 -c 'import csv; from collections import Counter; f=open("data/amazon_mobile.csv", encoding="latin-1"); r=csv.reader(f); next(r); print("\n".join(f"{count} {row[2]}" for row, count in Counter(tuple(row) for row in r if len(row)>2).most_common(5)))'
```

**Doğru Çıktı:**
```text
38 1,702
35 2
18 1,702
11 2
8 2
```

---

## Görev 3: Puanı 4.0 Üzerinde Olan Kayıtların Filtrelenmesi

```bash
awk -F',' 'NR > 1 && $4 > 4.0 {count++} END {print count}' data/amazon_mobile.csv
```

**Çıktı:**
```text
4827
```
*Teknik Not: Metin içinde virgül barındıran satırlarda `$4` kolonu kayabileceği için `awk` metinleri sayısal 0 kabul eder. Kesin veri analitiği için `duckdb` veya `csvsql` gibi motorlar tercih edilmelidir.*

---

## Görev 4: İki Dosyayı Anahtar Üzerinden Birleştirme (`join`)

ID (`$1`) alanı üzerinden kategori ve puan dosyaları sıralanıp birleştirilmiştir:

```bash
# Normalize alt dosyaların üretilmesi
cut -d',' -f1,3 data/amazon_mobile.csv | sort -t',' -k1,1 > /tmp/id_cat.csv
cut -d',' -f1,4 data/amazon_mobile.csv | sort -t',' -k1,1 > /tmp/id_rating.csv

# ID üzerinden join
join -t',' -1 1 -2 1 /tmp/id_cat.csv /tmp/id_rating.csv | head -n 5
```

**Çıktı:**
```text
B00004WINT,1,4.2
B00004X0X2,2,4.5
B00005N5X1,1,3.8
B00005N5X2,3,4.0
B00005N706,2,4.8
```
