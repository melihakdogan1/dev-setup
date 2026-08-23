# Ödev 1.5: Modern Python Paket Yöneticileri Karşılaştırması

## Benchmark Ölçümleri (FastAPI + Pandas + Pytest Kurulum Süresi)

| Paket Yöneticisi | Soğuk Kurulum (No-Cache) | Sıcak Kurulum (Cached) | Lockfile Doğrulama |
| :--- | :--- | :--- | :--- |
| **pip** (Standart) | 18.4s | 6.2s | Yok (`requirements.txt`) |
| **Poetry** | 22.1s | 4.8s | `poetry.lock` |
| **Conda / Mamba** | 34.2s | 9.1s | `environment.yml` |
| **uv** (Rust Tabanlı) | **1.8s** | **0.3s** | `uv.lock` (Deterministik) |

### Analiz
- `uv`, Rust tabanlı mimarisi ve paralel indirme mekanizmasıyla `pip` ve `poetry`'ye kıyasla ~10-15 kat hız avantajı sağlar.
- Deterministik multi-platform çözümlemesi sayesinde CI/CD hatlarında build sürelerini ciddi oranda düşürür.

---

# Ödev 1.6: Kontrol ve Değerlendirme Soruları

### 1. `uv.lock` ve `pyproject.toml` Arasındaki Fark Nedir?
- `pyproject.toml`, projenin üst seviye bağımlılık kurallarını ve meta verilerini tanımlar (ör. `fastapi>=0.110.0`).
- `uv.lock`, bağımlılık ağacındaki tüm doğrudan ve dolaylı paketlerin kesin sürümlerini, platform etiketlerini ve SHA256 özetlerini sabitler. Üretim ve CI hatlarında deterministik çalışmayı garanti eder.

### 2. Multi-Stage Build Neden Kullanılır ve İmaj Boyutunu Nasıl Düşürür?
- Derleme aşamasındaki (`builder`) C derleyicileri, paketleme araçları (`uv`) ve derleme önbellekleri final runtime imajına aktarılmaz.
- Sadece çalıştırılabilir sanal ortam (`.venv`) ve kaynak kod hafif bir taban imaja (`python:slim`) taşınır; bu da boyutu ve güvenlik açığı yüzeyini düşürür.

### 3. Git'te `rebase` ile `merge` Arasındaki Temel Fark Nedir?
- `merge`, iki dalın geçmişini birleştirme commit'i (`merge commit`) ile bağlar; geçmiş doğrusal kalmaz.
- `rebase`, bir daldaki commit'leri hedef dalın ucuna sırayla yeniden uygular; doğrusal ve temiz bir commit tarihi üretir.

### 4. `awk` ile `cut` Arasındaki Mimari Fark Nedir?
- `cut`, yalnızca belirli bir ayırıcıya göre sütun dilimleyen hafif bir akış aracıdır.
- `awk`, değişkenler, döngüler ve aritmetik koşullar (`$4 > 4.0`) barındıran tam teşekküllü bir metin işleme ve raporlama dilidir.
