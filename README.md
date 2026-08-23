# Dev Setup Template

## CI Durumu
![CI](https://github.com/melihakdogan1/dev-setup/actions/workflows/ci.yml/badge.svg)

## Araçlar
- **Paket Yöneticisi:** `uv`
- **Linter & Formatter:** `ruff`
- **Tip Denetimi:** `mypy`
- **Test & Kapsam:** `pytest`, `pytest-cov`
- **Otomasyon & Süreç:** `Makefile`, `pre-commit`, GitHub Actions CI

## Docker Multi-Stage Build Analizi

```text
REPOSITORY               IMAGE ID       SIZE      SHARED
prodromstaj-app:latest   cf7d6a3a041d   354MB     80.3MB
```

- **Runtime İmaj Boyutu:** 354 MB
- **Optimizasyon:** Python taban imajı ve çalışma zamanı paketleri izole edilerek imaj boyutu 1 GB sınırının altında tutulmuştur.

## Kurulum ve Çalıştırma

```bash
# Bağımlılıkları kur
make install

# Kod kalitesi ve tip kontrolleri
make lint

# Testleri çalıştır
make test

# Servisi yerelde çalıştır
make run

# Docker compose ortamında başlat
docker compose up -d --build
```

## Proje Notları ve Dokümantasyon
- [Ödev 1.2: Linux CLI Veri Manipülasyonu](notes/cli-exercises.md)
- [Ödev 1.3: Git İleri Seviye Senaryoları](notes/git-exercises.md)
- [Ödev 1.5 & 1.6: Paket Yöneticileri ve Kontrol Soruları](notes/research-and-checkpoints.md)
