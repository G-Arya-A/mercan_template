# Revizyon Süreci (REVISION_PROCESS.md)

Bu doküman, takım lideri, birim lideri veya karşı tarafın revizyon talep
ettiği durumlarda izlenecek süreci tanımlar.

## 1. Revizyon Ne Zaman Başlar?

Aşağıdaki durumlardan biri gerçekleştiğinde revizyon süreci başlar:

- Takım lideri, kontrolü sırasında eksik/hatalı bir nokta tespit eder.
- Birim lideri, kontrolü sırasında eksik/hatalı bir nokta tespit eder.
- Gönderim sonrası karşı taraf (müşteri, başka birim) düzeltme talep eder.
- Tamamlanmış (Tamamlandı durumundaki) bir issue için sonradan düzeltme
  ihtiyacı doğar.

## 2. Revizyon Talebi Nasıl Açılır?

İki yöntem kullanılabilir:

1. **Ayrı issue:** [revision_request.md](../.github/ISSUE_TEMPLATE/revision_request.md)
   şablonu kullanılarak yeni bir "Revizyon Talebi" issue'su açılır ve orijinal
   issue numarasına bağlanır.
2. **Aynı issue üzerinden:** Orijinal issue'ya revizyon bilgileri (revizyon
   numarası, nedeni, talep eden kişi, tarih) yorum olarak eklenir ve durum
   güncellenir.

Repository, tutarlılık için ayrı issue formunu (yöntem 1) önerir; ancak
küçük/basit revizyonlarda yöntem 2 de kullanılabilir.

## 3. Revizyon Talebi Açıldığında Yapılması Gerekenler

- [ ] Issue, **Revize Gerekli** durumuna geçirilir (`status:revision-required`
      etiketi eklenir, varsa diğer `status:*` etiketleri kaldırılır).
- [ ] Issue kapalıysa **yeniden açılır**. (`revision_workflow.yml` bunu
      otomatik yapar; bkz. LIMITATIONS.md.)
- [ ] **Revizyon isteyen kişi** kaydedilir.
- [ ] **Revizyon gerekçesi** kaydedilir.
- [ ] **Revizyon numarası** kaydedilir (bir önceki numaranın bir artırılmış
      hâli, ör. Rev-01 → Rev-02).
- [ ] **Revizyon talep tarihi** kaydedilir.
- [ ] **Revizyon için son tarih** (varsa) girilir.
- [ ] **Revizyon tamamlanma tarihi** alanı boş bırakılır; revizyon
      tamamlandığında doldurulur.

## 4. Önceki Dokümanların ve Onayların Korunması

- Önceki dokümanlar (girdi dokümanı, çalışma dokümanı, önceki final
  doküman) **silinmez**. Yeni sürüm, "Revize Doküman" alanına ayrı bir
  bağlantı/dosya olarak eklenir.
- Önceki takım lideri / birim lideri onay kayıtları (yorumlar, etiketler)
  **korunur**; yeni onay, bu kayıtların üzerine yazılmaz, yeni bir kayıt
  olarak eklenir. Böylece kim, ne zaman, hangi sürümü onayladı izlenebilir
  kalır.

## 5. İşin Önceki Aşamaya Dönmesi

Issue, **Revize Gerekli** durumundan **doğrudan Tamamlandı** durumuna
dönemez. İş, revizyonun kapsamına göre aşağıdaki aşamalardan uygun olanına
döner:

- **Geliştirme** — Kod/içerikte köklü bir değişiklik gerekiyorsa.
- **Test Planı** — Test kapsamının veya sonuçlarının yeniden gözden
  geçirilmesi gerekiyorsa.
- **Kod Gözden Geçirme** — Kod değişikliği yapıldıysa ve yeniden gözden
  geçirme gerekiyorsa.
- **Takım Lideri Kontrolü** — Yalnızca küçük içerik/doküman düzeltmesi
  yeterliyse ve geliştirme/test/kod gözden geçirme aşamalarının tekrarına
  gerek yoksa.

İş hangi aşamaya dönerse dönsün, bu aşamadan itibaren süreç normal akışını
(bkz. [WORKFLOW.md](WORKFLOW.md)) yeniden izler ve **yeni bir Takım Lideri
Kontrolü ve Birim Lideri Kontrolü süreci** başlatılmalıdır — önceki
onaylar yeni sürüm için geçerli sayılmaz.

## 6. Revizyon Tamamlandığında

- [ ] Revize edilen doküman "Revize Doküman" alanına eklenir.
- [ ] Revizyon tamamlanma tarihi girilir.
- [ ] `status:revision-required` etiketi kaldırılır.
- [ ] Yeni Takım Lideri Kontrolü talep edilir (`status:team-leader-review`
      etiketi eklenir).
- [ ] Süreç, normal akışa göre Birim Lideri Kontrolü, Gönderime Hazır,
      Gönderildi ve Tamamlandı aşamalarını yeniden izler.

## 7. Otomasyon ve Sınırlamalar

`revision_workflow.yml` workflow'u:

- `status:revision-required` etiketi eklendiğinde issue kapalıysa otomatik
  olarak yeniden açar.
- Çelişen `status:*` etiketlerini tespit ederse advisory (uyarı amaçlı)
  bir yorum yazar.
- Revizyon adımlarını hatırlatan bir kontrol listesi yorumu ekler.

GitHub Actions, revizyon sürecinin fiilen doğru sırayla yürütüldüğünü teknik
olarak garanti edemez; bu nedenle takım lideri ve birim liderinin süreç
disiplinine uyması esastır. Detaylar için [LIMITATIONS.md](LIMITATIONS.md).
