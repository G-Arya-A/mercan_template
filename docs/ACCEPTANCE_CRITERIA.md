# Kabul Kriterleri (ACCEPTANCE_CRITERIA.md)

Bu doküman, görevlerin "Tamamlandı" durumuna geçebilmesi için karşılanması
beklenen standart kabul kriterlerini listeler. Bu kriterler, issue
formlarındaki "Kabul Kriterleri" checkbox listesiyle birebir örtüşür.

## 1. Standart Kabul Kriterleri

- [ ] Doküman şirket doküman şablonuna uygundur.
- [ ] Doküman başlığı doğrudur.
- [ ] Doküman kodu doğrudur.
- [ ] Hazırlayan kişi bilgisi girilmiştir.
- [ ] Kontrol eden kişi bilgisi girilmiştir.
- [ ] Onaylayan kişi bilgisi girilmiştir.
- [ ] Revizyon numarası doğrudur.
- [ ] Revizyon geçmişi güncellenmiştir.
- [ ] Doküman tarihi doğrudur.
- [ ] Teknik terimler tutarlıdır.
- [ ] Gömülü yazılım modül isimleri doğrudur.
- [ ] Girdi ve çıktı bilgileri eksiksizdir.
- [ ] Arayüz açıklamaları tamamlanmıştır.
- [ ] Test planı eklenmiştir.
- [ ] Test sonuçları eklenmiştir.
- [ ] İlgili gereksinimler belirtilmiştir.
- [ ] İlgili issue veya görev bağlantıları girilmiştir.
- [ ] Görseller okunabilir durumdadır.
- [ ] Diyagramlar okunabilir durumdadır.
- [ ] Tablolar okunabilir durumdadır.
- [ ] Referans dokümanlar belirtilmiştir.
- [ ] Gizlilik bilgileri doğru şekilde işaretlenmiştir.
- [ ] Final doküman eklenmiştir.
- [ ] Gönderilen doküman eklenmiştir.
- [ ] Zorunlu ek dosyalar eklenmiştir.
- [ ] İletişim kanalı kaydedilmiştir.
- [ ] Takım lideri onayı alınmıştır.
- [ ] Birim lideri onayı alınmıştır.
- [ ] Doküman gönderimi tamamlanmıştır.

## 2. Uygulanabilirlik

Tüm kriterler her görev türüne uygulanmayabilir (ör. bir "Araştırma"
görevinde "Test sonuçları eklenmiştir" kriteri uygulanabilir olmayabilir).
Bu durumda:

- Uygulanamaz kriter, issue formunda işaretlenmeden bırakılabilir.
- Takım lideri veya birim lideri, kontrol sırasında ilgili kriterin neden
  uygulanamaz olduğunu bir yorumla açıklamalıdır.

## 3. Göreve Özel Ek Kriterler

Her issue formunda, standart listeye ek olarak göreve özel kabul kriterleri
girilebilecek bir serbest metin alanı ("Göreve Özel Ek Kabul Kriterleri")
bulunur. Örnekler:

- "Bootloader modülü için CRC doğrulama testi geçilmiş olmalı."
- "Arayüz dokümanı, müşteri şablonu Rev-C ile birebir uyumlu olmalı."
- "Güç tüketimi ölçüm sonucu ≤ 150 mA olmalı."

## 4. Kabul Kriterleri ile Definition of Done İlişkisi

Kabul kriterleri, görev/doküman **içeriğinin** doğruluğunu değerlendirirken;
Definition of Done (bkz. ana [README.md](../README.md)) issue'nun **süreç
adımlarının** tamamlanıp tamamlanmadığını değerlendirir. Bir issue'nun
Tamamlandı sayılabilmesi için her iki kümenin de (uygulanabilir olduğu
ölçüde) sağlanmış olması gerekir.
