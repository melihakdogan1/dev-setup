# Ödev 1.3: Git İleri Seviye Senaryoları ve Sandbox Raporu

Bu dokümanda yerel sandbox ortamında simüle edilen 5 Git senaryosu, uygulanan komutlar ve sonuçları yer almaktadır.

---

## 1. Yanlış Dala Commit Atma ve Taşıma (cherry-pick & reset)

**Senaryo:** `main` dalında geliştirme yapılırken yanlışlıkla commit atıldı. Değişikliğin `feature/login` dalında olması gerekiyordu.

```bash
# main üzerinde simülasyon commit'i
echo "Login fonksiyonu" >> login.py
git add login.py
git commit -m "feat: login ozelligi (yanlis dalda)"

# Hash kontrolü ve doğru dala taşıma
git checkout -b feature/login
git cherry-pick <commit-hash>

# main dalındaki hatalı commit'in temizlenmesi
git checkout main
git reset --hard HEAD~1
```

---

## 2. Commit Birleştirme (Interactive Rebase / Squash)

**Senaryo:** Geliştirme sürecindeki 3 dağınık commit, PR öncesi tek bir anlamlı commit haline getirildi.

```bash
git rebase -i HEAD~3
```

**Rebase Yapılandırması:**
```text
pick 358e32f feat: login ozelligi
squash a1b2c3d fix: kucuk duzeltme
squash e4f5g6h style: format duzeltildi
```

---

## 3. Hassas Veri (.env) Temizleme (filter-branch)

**Senaryo:** Yanlışlıkla commit'lenen `.env` dosyası Git geçmişinden tamamen silindi.

```bash
git filter-branch --force --index-filter \
 'git rm --cached --ignore-unmatch .env' \
 --prune-empty --tag-name-filter cat -- --all

echo ".env" >> .gitignore
git add .gitignore
git commit -m "chore: ignore env files"
```

---

## 4. Merge Conflict (Çakışma) Çözümü

**Senaryo:** `main` ve `feature/port-dev` dallarında `config.txt` dosyasındaki port çakışması manuel olarak çözüldü.

```bash
git checkout main
git merge feature/port-dev
# CONFLICT (content): Merge conflict in config.txt
```

Çakışan işaretçiler temizlenip port `9000` olarak sabitlendi:
```bash
git add config.txt
git commit -m "fix: resolve port merge conflict"
```

---

## 5. `git bisect` ile Hata Tespiti

**Senaryo:** Kod tabanında hataya (`ZeroDivisionError`) yol açan commit ikili arama (binary search) ile bulundu.

```bash
git bisect start
git bisect bad
git bisect good c2110f8
```

**Terminal Çıktısı:**
```text
2af26afbaf6eac959b6ce0426b65956c2dca4468 is the first bad commit
```
