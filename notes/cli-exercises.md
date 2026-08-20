# CLI Veri İşleme Egzersizi (Ödev 1.2)

## 1. Satır Sayısı
`wc -l data/amazon_mobile.csv`

## 2. 3. Kolon Tekil Değerler ve Frekans
`tail -n +2 data/amazon_mobile.csv | cut -d',' -f3 | sort | uniq -c | sort -nr | head -n 10`

## 3. Koşullu Filtreleme (Puan > 4.0)
`awk -F',' '$4 > 4.0' data/amazon_mobile.csv > data/filtered_mobiles.csv`

## 4. İki Dosyayı Join ile Birleştirme
`join -t',' -1 1 -2 1 data/file1.csv data/file2.csv > data/joined.csv`
