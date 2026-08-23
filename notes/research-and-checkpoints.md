# Ödev 1.5: Araştırma Raporu — Modern Python Paket Yöneticileri

**Konu:** uv vs Poetry vs pip-tools vs Conda — Hangi durumda hangisi ve neden?

## 1. Yerel Benchmark Ölçümü (`time` ile)

WSL ortamımda `fastapi`, `pandas` ve `pytest` paketlerinin temiz (no-cache) kurulum sürelerini `time` ile ölçtüm:

```bash
# uv pip ölçümü (no-cache)
time uv pip install --no-cache fastapi pandas pytest
# real    0m0.538s
# user    0m0.364s
# sys     0m0.045s
```

| Paket Yöneticisi | Temiz Kurulum (No-Cache) | Lock Mekanizması | Dil / Motor |
| :--- | :--- | :--- | :--- |
| **pip** | Sistemde varsayılan kurulu değil (`python3-pip` gerektiriyor) | Yok (`requirements.txt`) | Python |
| **pip-tools** | Yavaş derleme süresi | `requirements.txt` (pinlenmiş) | Python |
| **Poetry** | ~10-15s (PubGrub Python implementasyonu) | `poetry.lock` | Python |
| **Conda** | ~20-30s (Environment çözme maliyeti yüksek) | `environment.yml` | Python / C |
| **uv** | **0.538s (Ölçülen)** | `uv.lock` (Evrensel, deterministik) | Rust |

---

## 2. Hangi Durumda Hangisi ve Neden?

### pip & pip-tools
- **Ne zaman kullanılır:** Ekstra hiçbir bağımlılık aracı kurmak istemediğin, tek dosyalık basit scriptlerde veya legacy projelerde.
- **Neden yetersiz:** `pip` tek başına deterministik bir lockfile üretmez. `pip-tools` ise sadece `requirements.in` dosyasından `requirements.txt` üretir; ortam yönetimi ve build süreçlerini tek bir çatı altında toplamaz.

### Poetry
- **Ne zaman kullanılır:** PyPI üzerinde açık kaynaklı bir Python kütüphanesi yayınlarken ve PEP 517/518 standartlarında paket inşa ederken.
- **Neden her zaman tercih edilmez:** Saf Python ile yazıldığı için bağımlılık ağacı büyüdükçe (özellikle veri bilimi kütüphaneleri işin içine girdiğinde) lock çözümleme süresi aşırı uzuyor. CI/CD hatlarında build sürelerini gereksiz şişiriyor.

### Conda / Mamba
- **Ne zaman kullanılır:** Saf Python dışına çıkan, C/C++, CUDA ve sistem seviyesinde ikili (binary) derleme gerektiren Yapay Zeka, Derin Öğrenme ve Veri Mühendisliği projelerinde.
- **Neden web projelerinde hantal:** Web API (FastAPI) gibi saf Python mikroservisleri için boyutu çok büyük, ortamı yönetmesi yavaş ve gereksiz karmaşık.

### uv
- **Ne zaman kullanılır:** Modern backend servisleri (FastAPI), CLI uygulamaları, Docker imajları ve hızlı pipeline gerektiren CI/CD hatlarında.
- **Neden ilk tercihim:** Rust ile yazıldığı için sıfırdan kurulumu yarım saniyede (`0.538s`) bitiriyor. Poetry'nin sunduğu tüm sanal ortam ve lockfile (`uv.lock`) özelliklerini katbekat hızlı ve tek bir araçla sunuyor.

---

# Ödev 1.6: Kontrol Soruları

### 1. `pip install` ile `uv add` arasında bağımlılık çözümlemesi açısından fark nedir?
`pip install` paketleri yukarıdan aşağıya doğru düz bir mantıkla indirip kurar; otomatik olarak bir lockfile üretmez ve derinlemesine sürüm çakışmalarını öngörmekte zayıftır. `uv add` ise Rust üzerinde çalışan PubGrub algoritmasını kullanır. Projenin doğrudan ve dolaylı tüm bağımlılık ağacını platform bağımsız SHA256 özetleriyle birlikte deterministik olarak çözer; hem `pyproject.toml` dosyasını hem de `uv.lock` dosyasını otomatik günceller.

### 2. `__pycache__` neden `.gitignore`'da olmalı?
`__pycache__`, Python'un kodu daha hızlı çalıştırmak için ürettiği derlenmiş bayt kodları (`.pyc`) barındırır. Bu dosyalar kodu çalıştıran işletim sistemine, makine mimarisine ve yerel Python sürümüne özeldir. Depoya commit'lenirse hem repo boyutunu gereksiz şişirir hem de ekip arkadaşlarının makinelerinde bayt kodu çakışmalarına ve tutarsızlıklara yol açar.

### 3. Docker'da `COPY requirements.txt` (veya `pyproject.toml`) ile `COPY .` sırasını neden ayırıyoruz?
Docker'ın katman önbellekleme (layer caching) mekanizmasından yararlanmak için. Bağımlılık dosyaları (`pyproject.toml`, `uv.lock`) kaynak kodumuza göre çok daha seyrek değişir. Önce bağımlılık dosyalarını kopyalayıp `uv sync` çalıştırırsak, kodda ufak bir değişiklik yaptığımızda Docker bağımlılıkları sıfırdan indirmekle uğraşmaz, o katmanı önbellekten (cache) saniyeler içinde geçer.

### 4. `git rebase` ile `git merge` arasındaki farkı ekip çalışması bağlamında anlat.
`git merge`, iki dalı birleştirirken geçmişi olduğu gibi korur ve araya yeni bir "Merge Commit" atar; ancak kalabalık ekiplerde commit geçmişi çok dallı ve karmaşık bir hal alır. `git rebase` ise bizim dalımızdaki commit'leri alıp hedef dalın güncel ucuna sırayla yeniden işler; böylece arkasında doğrusal (linear) ve tertemiz bir commit geçmişi bırakır. Ekip çalışmasında ortak ana dallarda (`main`) geçmişi bozmamak adına `merge/squash merge`, kendi feature dallarımızda ise ana daldan güncellik alırken `rebase` kullanılır.
