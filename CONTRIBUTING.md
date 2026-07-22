# Katkı Rehberi (CONTRIBUTING.md)

Bu rehber, bu repository üzerinde çalışırken izlenmesi gereken Git iş akışı,
commit standardı ve Pull Request sürecini tanımlar.

## 1. Genel İlkeler

- Her görev bir **issue** ile başlar (bkz. [README.md](README.md#kullanım-kılavuzu)).
- Kod/doküman değişiklikleri, ilgili issue'ya bağlı bir branch üzerinde
  yapılır ve Pull Request (PR) ile birleştirilir.
- Doğrudan `main` veya `develop` branch'ine push yapılmaz.

## 2. Branch Adlandırma

| Branch Öneki | Kullanım Amacı | Örnek |
| --- | --- | --- |
| `feature/` | Yeni özellik geliştirme | `feature/can-mesaj-filtreleme` |
| `bugfix/` | Hata düzeltme | `bugfix/sensor-okuma-tasma` |
| `hotfix/` | Acil/kritik üretim düzeltmesi | `hotfix/guc-yonetimi-kilitlenme` |
| `test/` | Test planı/çalışması | `test/bootloader-crc-testi` |
| `document/` | Doküman hazırlama/güncelleme | `document/arayuz-kontrol-dokumani` |
| `revision/` | Revizyon çalışması | `revision/arayuz-dokumani-rev02` |

Branch adı, mümkün olduğunca ilgili issue numarasını da içerebilir:
`feature/123-can-mesaj-filtreleme`.

## 3. Commit Mesaj Standardı

| Tür | Açıklama |
| --- | --- |
| `feat:` | Yeni özellik |
| `fix:` | Hata düzeltme |
| `docs:` | Dokümantasyon değişikliği |
| `test:` | Test ekleme/güncelleme |
| `refactor:` | Davranış değiştirmeyen iyileştirme |
| `chore:` | Bakım, yapılandırma, araç güncellemesi |
| `review:` | Kod gözden geçirme sonrası düzeltme |
| `revision:` | Revizyon talebi sonrası değişiklik |

**Format:** `<tür>: <kısa açıklama (Türkçe, emir kipi)>`

**Örnekler:**

```
feat: CAN mesaj filtreleme fonksiyonu eklendi
fix: Sensör okuma taşma hatası düzeltildi
docs: Arayüz kontrol dokümanı Rev-02 güncellendi
test: Bootloader CRC testi eklendi
refactor: Durum makinesi fonksiyonları sadeleştirildi
chore: GitHub Actions workflow izinleri güncellendi
review: Kod gözden geçirme sonrası değişken isimleri düzeltildi
revision: Takım lideri talebi üzerine tablo 4.2 güncellendi
```

## 4. Pull Request Süreci

1. İlgili issue'ya bağlı bir branch oluşturun.
2. Değişikliklerinizi yapın ve yukarıdaki commit standardına uygun commit'ler
   atın.
3. PR açarken [.github/PULL_REQUEST_TEMPLATE.md](.github/PULL_REQUEST_TEMPLATE.md)
   şablonunu eksiksiz doldurun:
   - Değişiklik özeti ve ilgili issue
   - Değişiklik türü ve etkilenen modül
   - Test bilgisi ve sonuçları
   - Doküman değişikliği (varsa)
   - Riskler
   - Kod gözden geçirme / takım lideri / birim lideri checklist'leri
   - Kabul kriterleri
   - Revizyon bilgisi (varsa)
4. PR, en az bir kod gözden geçirme onayı almadan birleştirilmez.
5. PR birleştirildiğinde, ilgili issue'daki durum ve ilerleme işaretleri
   güncellenir (ör. "Kod gözden geçirme tamamlandı").

## 5. Kod Gözden Geçirme Beklentileri

- Gözden geçiren kişi, [.github/PULL_REQUEST_TEMPLATE.md](.github/PULL_REQUEST_TEMPLATE.md)
  içindeki "Kod Gözden Geçirme Checklist" bölümünü kullanır.
- Değişiklik isteği (change request) verilirse, PR sahibi düzeltmeleri aynı
  branch üzerinde yeni commit'ler ile yapar (force-push ile geçmişi
  değiştirmek yerine).
- Kod gözden geçirme tamamlandığında ilgili issue'da "Kod gözden geçirme
  tamamlandı" checkbox'ı işaretlenir ve durum "Takım Lideri Kontrolü"ne
  geçirilir.

## 6. Doküman Değişiklikleri İçin Ek Kurallar

- Doküman değişiklikleri de PR üzerinden yapılır (doküman dosyası
  repository'de tutuluyorsa) veya harici sistemde güncellenip issue'daki
  ilgili alana (Çalışma/Revize/Final Doküman) bağlantı olarak eklenir.
- Doküman kontrol checklist'i ([docs/DOCUMENT_CONTROL_GUIDE.md](docs/DOCUMENT_CONTROL_GUIDE.md))
  PR açıklamasında veya issue yorumunda referans alınmalıdır.

## 7. Revizyon Durumunda Katkı

Bir revizyon talebi açıldığında:

1. `revision/*` branch'i kullanılır.
2. Commit mesajları `revision:` öneki ile başlar.
3. PR açıklamasında "Revizyon Bilgisi" bölümü doldurulur (revizyon numarası,
   ilgili revizyon talebi issue'su, gerekçe özeti).
4. Detaylar için [docs/REVISION_PROCESS.md](docs/REVISION_PROCESS.md).

## 8. Sorular

Süreçle ilgili sorularınız için ilgili issue'ya yorum yazın veya takım
liderinizle iletişime geçin (bkz. [docs/COMMUNICATION_GUIDE.md](docs/COMMUNICATION_GUIDE.md)).
