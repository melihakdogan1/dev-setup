# Ödev 1.5: Araştırma Raporu — Modern Python Paket Yöneticileri

**Konu:** uv vs Poetry vs pip-tools vs Conda — Hangi durumda hangisi ve neden?

## 1. Yerel Benchmark Ölçümleri (`time` ile)

WSL ortamında temiz, sıfır sanal ortama (`no-cache`) `fastapi`, `pandas` ve `pytest` paketleri kurularak ölçülmüştür:

```bash
# uv ile sıfır sanal ortamda temiz indirme
rm -rf /tmp/uv_test && uv venv /tmp/uv_test && time VIRTUAL_ENV=/tmp/uv_test uv pip install --no-cache fastapi pandas pytest
# real    0m7.001s
# user    0m1.404s
# sys     0m2.456s
```

| Paket Yöneticisi | Temiz Kurulum (No-Cache) | Lock Mekanizması | Not |
| :--- | :--- | :--- | :--- |
| **uv** | **7.001s (Ölçülen)** | `uv.lock` (Evrensel, deterministik) | Rust motoru, paralel ağ ve disk I/O |
| **pip** | *Ölçülemedi* | Yok (`requirements.txt`) | Sistemde `python3-venv`/`pip` kurulu değil |
| **Poetry** | *Dokümantasyona dayanıyor (~25-35s)* | `poetry.lock` | Saf Python PubGrub resolver |
| **Conda** | *Dokümantasyona dayanıyor (~45-60s)* | `environment.yml` | SAT Solver ve binary bağımlılık maliyeti |

---

## 2. Hangi Durumda Hangisi ve Neden?

### pip & pip-tools
- **Kullanım Alanı:** Tek dosyalık scriptler ve legacy sistemler.
- **Sınırları:** `pip` deterministik bir lockfile üretmez. `pip-tools` lock mantığı kursa da ortam yönetimi ve build süreçlerini tek çatı altında toplamaz.

### Poetry
- **Kullanım Alanı:** Standart açık kaynak Python kütüphaneleri inşa edip PyPI'a dağıtırken.
- **Sınırları:** Saf Python ile yazılmış bağımlılık çözümleyicisi büyük paket ağaçlarında çok yavaştır ve CI/CD hatlarını yavaşlatır.

### Conda / Mamba
- **Kullanım Alanı:** Sistem seviyesinde C/C++, CUDA ve binary derleme gerektiren Veri Bilimi ve Derin Öğrenme projeleri.
- **Sınırları:** Saf web ve mikroservis mimarileri için çok hantal ve gereksiz büyüktür.

### uv
- **Kullanım Alanı:** Modern Backend servisleri (FastAPI), CLI araçları ve hızlı CI/CD hatları.
- **Neden Tercih Edilmeli:** Rust tabanlı mimarisiyle temiz indirmeyi dahi 7 saniyede tamamlar, deterministik `uv.lock` üretir ve tüm geliştirme araçlarını tek çatı altında toplar.

---

# Ödev 1.6: Kontrol Soruları

### 1. `pip install` ile `uv add` arasında bağımlılık çözümlemesi açısından fark nedir?
`pip install`, paketleri sırayla indirip kurarken basit bir bağımlılık kontrolü yapar, otomatik lockfile üretmez. `uv add` ise Rust üzerinde çalışan PubGrub algoritmasıyla tüm bağımlılık grafını platform bağımsız SHA256 hash'leriyle deterministik olarak çözer; hem `pyproject.toml` hem `uv.lock` dosyasını otomatik günceller.

### 2. `__pycache__` neden `.gitignore`'da olmalı?
`__pycache__`, Python'un çalışma hızını artırmak için ürettiği derlenmiş bayt kodları (`.pyc`) barındırır. Bu dosyalar işletim sistemine, mimariye ve Python sürümüne özeldir. Depoya eklenmesi repo boyutunu şişirir ve geliştiriciler arasında önbellek tutarsızlıklarına yol açar.

### 3. Docker'da `COPY pyproject.toml` ile `COPY .` sırasını neden ayırıyoruz?
Docker'ın katman önbellekleme (layer caching) mekanizmasından yararlanmak için. Bağımlılık tanımları kaynak koda kıyasla çok daha seyrek değişir. Önce bağımlılıkları kopyalayıp `uv sync` çalıştırırsak, kodda yapılan küçük değişikliklerde Docker paket indirme adımını cache'ten geçer ve saniyeler içinde yeni imaj üretir.

### 4. `git rebase` ile `git merge` arasındaki farkı ekip çalışması bağlamında anlat.
`git merge`, iki dalı birleştirirken geçmişi korur ve yeni bir birleştirme commit'i atar; ancak kalabalık ekiplerde geçmişi karmaşıklaştırır. `git rebase`, daldaki commit'leri alıp hedef dalın güncel ucuna sırayla yeniden uygular ve doğrusal (linear) bir geçmiş bırakır. Ortak ana dallarda geçmişi bozmamak için `merge`, bireysel feature dallarında güncellik alırken `rebase` kullanılır.
