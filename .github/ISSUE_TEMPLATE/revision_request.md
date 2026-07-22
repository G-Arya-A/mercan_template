---
name: "🔁 Revizyon Talebi"
about: "Tamamlanmış veya devam eden bir görev/doküman için revizyon talebi oluşturmak amacıyla kullanılır."
title: "[REVİZYON]: "
labels: "status:revision-required, type:revision"
assignees: ''
---

<!--
  Bu şablon, tamamlanmış (Tamamlandı durumundaki) veya sürecin herhangi bir
  aşamasındaki bir görev/doküman için revizyon talep etmek amacıyla kullanılır.
  Detaylar için docs/REVISION_PROCESS.md dosyasına bakın.

  ÖNEMLİ: Bu şablon yeni bir issue açar. Revizyonun uygulanacağı orijinal
  issue'yu aşağıdaki "İlgili Orijinal Issue" alanında mutlaka belirtin.
  Orijinal issue, revizyon talebi üzerine "Revize Gerekli" durumuna geçmeli
  ve kapalıysa yeniden açılmalıdır.
-->

## İlgili Orijinal Issue

<!-- Revizyonu talep edilen görev/doküman issue numarası. Örn: #123 -->

## Revizyon Numarası

<!-- Örn: Rev-02 -->

## Revizyon Talep Eden Rol

- [ ] Takım Lideri
- [ ] Birim Lideri
- [ ] Müşteri / Harici Taraf
- [ ] Diğer: ____

## Revizyon Talep Eden Kişi

## Revizyon Nedeni

<!-- Revizyonun neden gerekli olduğunu detaylı açıklayın. Örn: Arayüz tanım tablosunda eksik parametre bulundu... -->

---

### Tarihler

| Alan | Tarih (GG.AA.YYYY) |
| --- | --- |
| Revizyon Talep Tarihi | |
| Revizyon İçin Son Tarih | |
| Revizyon Tamamlanma Tarihi | |

## İşin Döneceği Aşama

<!--
  Revizyon sonrası işin hangi aşamadan yeniden başlayacağını seçin. Revize
  Gerekli durumundan doğrudan Tamamlandı durumuna geçilemez; iş uygun önceki
  aşamaya dönmeli ve yeni bir Takım Lideri / Birim Lideri kontrol süreci
  başlatılmalıdır. Yalnızca birini işaretleyin.
-->

- [ ] Geliştirme
- [ ] Test Planı
- [ ] Kod Gözden Geçirme
- [ ] Takım Lideri Kontrolü

## Revize Edilen Doküman

<!--
  Revize edilen dokümanın bağlantısı/dosya adı. Önceki dokümanlar
  silinmemeli; önceki sürüm ile bu sürüm arasındaki fark izlenebilir olmalıdır.
-->

## Önceki Onay Kayıtları

<!-- Önceki takım lideri / birim lideri onaylarına referans (izlenebilirlik için silinmez, sadece not düşülür). Örn: Rev-01, Takım Lideri onayı 12.05.2026 tarihli yorumda. -->

---

## Revizyon İlerleme Takibi

- [ ] Revizyon talep edildi
- [ ] Orijinal issue yeniden açıldı (gerekliyse)
- [ ] Orijinal issue 'Revize Gerekli' durumuna alındı
- [ ] Revizyon çalışması başlatıldı
- [ ] Revizyon tamamlandı
- [ ] Yeni takım lideri kontrolü talep edildi
- [ ] Yeni birim lideri kontrolü talep edildi
- [ ] Revize doküman eklendi

## Notlar

---

## Onay

- [ ] docs/REVISION_PROCESS.md dosyasını okudum.
