# İş Akışı Kılavuzu (WORKFLOW.md)

Bu doküman, repository içindeki gömülü yazılım ve teknik doküman görevlerinin
izlediği durum (status) akışını, aşamaları ve geçiş kurallarını tanımlar.

## 1. Durumlar

Bu repository'de aşağıdaki 11 durum kullanılır:

1. **Başlanmadı** — Görev henüz hiçbir çalışma başlamamış.
2. **Geliştirme** — Gömülü yazılım geliştirme veya doküman hazırlama çalışması sürüyor.
3. **Test Planı** — Test planı hazırlanıyor veya testler yürütülüyor.
4. **Kod Gözden Geçirme** — Kod değişiklikleri gözden geçiriliyor.
5. **Takım Lideri Kontrolü** — Takım lideri onayı bekleniyor.
6. **Birim Lideri Kontrolü** — Birim lideri kontrolü bekleniyor.
7. **Gönderime Hazır** — Doküman/iş onaylandı, gönderim için hazır.
8. **Gönderildi** — Doküman ilgili tarafa/müşteriye/birime gönderildi.
9. **Tamamlandı** — Görev tüm koşulları sağlayarak tamamlandı.
10. **Beklemede** — Görev geçici olarak durduruldu (herhangi bir aşamada kullanılabilir).
11. **Revize Gerekli** — Revizyon talep edildi, iş yeniden ele alınmalı.

Durumlar, GitHub etiketleri (`status:*`) ile takip edilir. Etiket listesi için
[docs/../.github](../.github) altındaki label scriptlerine ve README'deki
"Label Sistemi" bölümüne bakın.

## 2. Normal İş Akışı

Standart, tüm aşamaları içeren bir görevin normal akışı:

```
Başlanmadı → Geliştirme → Test Planı → Kod Gözden Geçirme
→ Takım Lideri Kontrolü → Birim Lideri Kontrolü
→ Gönderime Hazır → Gönderildi → Tamamlandı
```

**Beklemede** durumu, yukarıdaki akışın herhangi bir noktasında geçici olarak
kullanılabilir ve iş devam ettiğinde önceki aktif duruma geri dönülür.

## 3. Aşamaların Göreve Göre Esnekliği

Her görev için yukarıdaki aşamaların tamamı zorunlu olmayabilir. Örneğin:

- Yalnızca doküman hazırlama işi için **Kod Gözden Geçirme** aşaması gerekmeyebilir.
- Küçük bir araştırma görevi için **Test Planı** aşaması gerekmeyebilir.

Bu nedenle issue formunda "Bu Göreve Uygulanacak Aşamalar" adlı bir checkbox
alanı bulunur; göreve uygulanmayan aşamalar işaretlenmez ve o aşamalar
Definition of Done (Tamamlanma Tanımı) değerlendirmesine dahil edilmez.

**Ancak** şu dört aşamanın sırası hiçbir görev türünde bozulamaz:

1. Takım Lideri Kontrolü
2. Birim Lideri Kontrolü
3. Gönderildi
4. Tamamlandı

Yani bir issue; Birim Lideri Kontrolü tamamlanmadan Gönderime Hazır'a, doküman
gönderilmeden Tamamlandı'ya geçemez.

## 4. Durum Geçiş Tablosu

| Mevcut Durum            | Geçilebilecek Durum(lar)                                              |
| ------------------------ | ----------------------------------------------------------------------- |
| Başlanmadı               | Geliştirme, Beklemede                                                  |
| Geliştirme               | Test Planı, Kod Gözden Geçirme, Beklemede, Revize Gerekli               |
| Test Planı               | Kod Gözden Geçirme, Takım Lideri Kontrolü, Beklemede, Revize Gerekli    |
| Kod Gözden Geçirme       | Takım Lideri Kontrolü, Geliştirme, Revize Gerekli                      |
| Takım Lideri Kontrolü    | Birim Lideri Kontrolü, Revize Gerekli                                   |
| Birim Lideri Kontrolü    | Gönderime Hazır, Revize Gerekli                                        |
| Gönderime Hazır          | Gönderildi, Revize Gerekli                                              |
| Gönderildi               | Tamamlandı, Revize Gerekli                                              |
| Tamamlandı               | Revize Gerekli                                                          |
| Revize Gerekli           | Geliştirme, Test Planı, Kod Gözden Geçirme, Takım Lideri Kontrolü      |
| Beklemede                | Önceki aktif durum                                                      |

## 5. Önemli Kurallar

- Bir issue **yalnızca geliştirme tamamlandığı için** "Tamamlandı" durumuna
  geçemez. Tam koşul listesi için ana [README.md](../README.md) içindeki
  "Definition of Done" bölümüne bakın.
- "Revize Gerekli" durumundan **doğrudan** "Tamamlandı" durumuna geçilemez;
  iş önce uygun bir önceki aşamaya (Geliştirme / Test Planı / Kod Gözden
  Geçirme / Takım Lideri Kontrolü) döner, ardından yeniden Takım Lideri ve
  Birim Lideri kontrol süreçlerinden geçer. Detaylar için
  [REVISION_PROCESS.md](REVISION_PROCESS.md).
- Bir issue'da aynı anda yalnızca **bir** `status:*` etiketi bulunmalıdır.
  Birden fazla durum etiketi bulunması, `issue_validation.yml` workflow'u
  tarafından advisory (uyarı amaçlı) olarak işaretlenir.

## 6. Otomatik ve Manuel İşlemler

Bu repository şablonunda bazı kontroller GitHub Actions ile advisory
(uyarı amaçlı) olarak otomatikleştirilmiştir; kesin/zorunlu teknik
engelleme değildir. Detaylar için [LIMITATIONS.md](LIMITATIONS.md).

| İşlem                                                    | Tür       |
| --------------------------------------------------------- | --------- |
| Durum etiketi ekleme/kaldırma                             | Manuel    |
| Çelişkili durum etiketi uyarısı                           | Otomatik (advisory) |
| Eksik onay etiketi uyarısı                                 | Otomatik (advisory) |
| Gönderim/onay olmadan kapatılan issue'nun yeniden açılması | Otomatik  |
| Revize Gerekli etiketi eklendiğinde issue'nun yeniden açılması | Otomatik |
| Kabul kriterlerinin fiilen karşılanıp karşılanmadığının değerlendirilmesi | Manuel (Takım/Birim Lideri) |
