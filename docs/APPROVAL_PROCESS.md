# Onay Süreci (APPROVAL_PROCESS.md)

Bu doküman, Takım Lideri ve Birim Lideri onay süreçlerinin nasıl işlediğini
tanımlar.

## 1. Genel Kural

- Takım lideri onayı olmadan issue, **Birim Lideri Kontrolü** durumuna geçmemelidir.
- Birim lideri onayı olmadan issue, **Gönderime Hazır** durumuna geçmemelidir.
- Doküman, birim lideri kontrolünden önce **Gönderildi** durumuna geçmemelidir.
- Issue, doküman gönderilmeden **Tamamlandı** durumuna geçmemelidir.

## 2. Takım Lideri Kontrolü

Takım lideri, kontrolü sırasında aşağıdaki maddeleri değerlendirir:

- [ ] Görev kapsamı issue'da doğru tanımlanmış mı?
- [ ] Geliştirme çalışması tamamlanmış ve kapsamı karşılıyor mu?
- [ ] Kod değişiklikleri (varsa) ilgili Pull Request'te mevcut mu?
- [ ] Kod gözden geçirme sonucu olumlu mu, açık madde kalmamış mı?
- [ ] Test planı hazırlanmış mı?
- [ ] Test sonuçları eklenmiş ve olumlu mu?
- [ ] Teknik doküman (varsa) hazırlanmış mı?
- [ ] Kabul kriterlerinin tamamı karşılanmış mı?
- [ ] Zorunlu ek dosyalar eklenmiş mi?
- [ ] Doküman kontrol checklist adımları tamamlanmış mı? (bkz. DOCUMENT_CONTROL_GUIDE.md)
- [ ] Açık bir revizyon talebi var mı? Varsa kontrol durdurulur.
- [ ] İlgili issue/PR/branch/commit bağlantıları doğru girilmiş mi?

### Onay Kaydı

Takım lideri, kontrolü tamamladığında:

1. Issue'ya onay yorumunu yazar (ör. "Takım lideri onayı verildi — [isim],
   [tarih]").
2. `approval:team-leader` etiketini issue'ya ekler.
3. Durumu **Takım Lideri Kontrolü** → **Birim Lideri Kontrolü** olarak
   günceller (`status:team-leader-review` etiketini kaldırıp
   `status:unit-leader-review` etiketini ekler).
4. İlerleme takibinde "Takım lideri onayladı" checkbox'ını işaretler.

## 3. Birim Lideri Kontrolü

Birim lideri, kontrolü sırasında aşağıdaki maddeleri değerlendirir:

- [ ] Takım lideri onayı mevcut mu? (`approval:team-leader` etiketi kontrol edilir)
- [ ] Teknik içerik tamamlandı mı?
- [ ] Doküman şirket formatına uygun mu? (bkz. DOCUMENT_CONTROL_GUIDE.md)
- [ ] Revizyon bilgileri doğru mu (varsa geçmiş revizyonlar tutarlı mı)?
- [ ] Zorunlu ek dosyalar mevcut mu?
- [ ] Açık bir revizyon talebi var mı? Varsa kontrol durdurulur.
- [ ] Doküman gönderime hazır mı (final format, PDF kontrolü tamam mı)?
- [ ] Final doküman eklenmiş mi?
- [ ] Gönderim bilgileri (alıcı, kanal, tarih planı) eksiksiz mi?

### Onay Kaydı

Birim lideri, kontrolü tamamladığında:

1. Issue'ya onay yorumunu yazar (ör. "Birim lideri onayı verildi — [isim],
   [tarih]").
2. `approval:unit-leader` etiketini issue'ya ekler.
3. Durumu **Birim Lideri Kontrolü** → **Gönderime Hazır** olarak günceller.
4. İlerleme takibinde "Birim lideri onayladı" checkbox'ını işaretler.

## 4. Gönderim

Birim lideri onayından sonra:

1. Doküman ilgili tarafa gönderilir.
2. "Gönderilen Doküman" alanına fiili gönderilen dosya/bağlantı eklenir.
3. Durum **Gönderime Hazır** → **Gönderildi** olarak güncellenir
   (`status:sent` etiketi eklenir).
4. İlerleme takibinde "Doküman gönderildi" checkbox'ı işaretlenir.

## 5. Tamamlanma

Issue, yalnızca aşağıdaki koşulların **uygulanabilir olanları** sağlandığında
**Tamamlandı** durumuna geçebilir (ayrıntılı liste için ana
[README.md](../README.md) içindeki "Definition of Done" bölümüne bakın):

- Geliştirme tamamlanmış olmalı.
- Test planı ve gerekli testler tamamlanmış olmalı.
- Kod gözden geçirme tamamlanmış olmalı.
- Doküman kontrol checklist adımları tamamlanmış olmalı.
- Takım lideri onayı (`approval:team-leader`) alınmış olmalı.
- Birim lideri onayı (`approval:unit-leader`) alınmış olmalı.
- Final doküman eklenmiş olmalı.
- Doküman gönderilmiş olmalı (`status:sent`).
- Gönderilen doküman eklenmiş olmalı.
- Kabul kriterleri karşılanmış olmalı.
- Zorunlu ek dosyalar eklenmiş olmalı.
- Açık bir revizyon talebi bulunmamalı.

Bir issue, **yalnızca geliştirme tamamlandığı için** Tamamlandı durumuna
geçirilmemelidir.

## 6. Otomatik Kontroller ve Sınırlamalar

`approval_validation.yml` ve `issue_validation.yml` workflow'ları, onay
sırasının bozulup bozulmadığını ve gerekli etiketlerin bulunup
bulunmadığını **advisory (uyarı amaçlı)** olarak kontrol eder. GitHub
Actions, bir etiketin manuel olarak eklenmesini teknik olarak engelleyemez;
bu nedenle nihai sorumluluk takım lideri ve birim liderindedir. Detaylar için
[LIMITATIONS.md](LIMITATIONS.md).
