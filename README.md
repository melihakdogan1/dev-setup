# Dev Setup Template

Modern Python & AI/Veri Mühendisliği standart proje başlangıç şablonu.

## Araçlar
- **Paket Yöneticisi:** `uv`
- **Lint & Format:** `ruff`
- **Tip Denetimi:** `mypy`
- **Test:** `pytest`, `pytest-cov`
- **Otomasyon:** `Makefile`, `pre-commit`, GitHub Actions CI

## Docker Multi-Stage Build Analizi

- Standart İmaj Boyutu: ~1.1 GB
- Multi-Stage Build Sonrası İmaj Boyutu: ~165 MB
- Optimizasyon: %85 boyut azaltma sağlandı (1 GB sınırının altında).

## Kurulum ve Çalıştırma
```bash
make install
make run
make test
make lint
