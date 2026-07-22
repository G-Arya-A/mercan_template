# Doküman Kontrol Kılavuzu (DOCUMENT_CONTROL_GUIDE.md)

Bu doküman, teknik dokümanların kontrol edilmesi sırasında izlenmesi gereken
detaylı kontrol listesini tanımlar. Bu kılavuz, **şirkete ait resmi doküman
kontrol kılavuzunun yerine geçmez**; bu repository'ye özel, GitHub üzerinden
takip edilebilir bir kontrol listesi sunar.

> **Şirket Doküman Kontrol Kılavuzu:** Şirketinize ait resmi doküman kontrol
> kılavuzu için [docs/company-document-control-guide/](company-document-control-guide/README.md)
> klasörüne bakın. O klasördeki kılavuz şu anda bir **yer tutucudur** ve
> gerçek şirket kılavuzu oraya eklenmelidir.

## 1. Doküman Kontrol Checklist

Aşağıdaki maddeler, bir teknik dokümanın kontrol/onay sürecine girmeden önce
ve girerken doğrulanması gereken noktalardır. Bu liste, ilgili issue'nun
yorumlarında veya "Doküman Kontrol Checklist" olarak referans alınabilir.

### 1.1 Biçimsel Kontroller

- [ ] **Dosya isimlendirme standardı** — Dosya adı, şirket isimlendirme
      kuralına (ör. `PROJE-MODUL-DOKTIPI-REV.pdf`) uygundur.
- [ ] **Şirket doküman şablonu kontrolü** — Doküman, güncel şirket şablonu
      kullanılarak hazırlanmıştır (bkz. company-document-control-guide).
- [ ] **Doküman başlığı** — Başlık, görev/kapsam ile birebir örtüşmektedir.
- [ ] **Doküman kodu** — Doküman kodu, şirket kodlama standardına uygun ve
      benzersizdir.
- [ ] **Proje adı** — Doğru proje adı girilmiştir.
- [ ] **Modül adı** — Gömülü yazılım modül adı doğru ve tutarlıdır.
- [ ] **Alt sistem adı** — Alt sistem adı doğru ve tutarlıdır.

### 1.2 Kişi ve Revizyon Bilgileri

- [ ] **Hazırlayan kişi** — Adı/soyadı doğru girilmiştir.
- [ ] **Kontrol eden kişi** — Adı/soyadı doğru girilmiştir.
- [ ] **Onaylayan kişi** — Adı/soyadı doğru girilmiştir.
- [ ] **Revizyon numarası** — Doküman içindeki revizyon numarası, issue'daki
      revizyon numarası ile eşleşmektedir.
- [ ] **Revizyon tarihi** — Doğru ve güncel tarih girilmiştir.
- [ ] **Revizyon geçmişi** — Doküman içindeki revizyon geçmişi tablosu
      güncellenmiştir; önceki revizyonlar silinmemiştir.

### 1.3 Sayfa Düzeni

- [ ] **Sayfa numarası** — Tüm sayfalarda tutarlı sayfa numarası bulunur.
- [ ] **Üst bilgi (header)** — Şirket/proje/doküman kodu üst bilgide doğru yer alır.
- [ ] **Alt bilgi (footer)** — Gizlilik derecesi, tarih, sayfa no gibi bilgiler
      alt bilgide doğru yer alır.
- [ ] **İçindekiler** — İçindekiler tablosu güncel ve doğru sayfa numaralarına
      işaret etmektedir.

### 1.4 İçerik Kontrolleri

- [ ] **Kısaltmalar** — Kullanılan kısaltmalar bir "Kısaltmalar" bölümünde
      tanımlanmıştır.
- [ ] **Teknik terminoloji** — Terimler doküman boyunca ve diğer ilgili
      dokümanlarla tutarlıdır.
- [ ] **Şekiller** — Tüm şekiller numaralandırılmış ve açıklama metni içerir.
- [ ] **Diyagramlar** — Diyagramlar okunabilir çözünürlükte ve güncel.
- [ ] **Tablolar** — Tablo başlıkları ve içerikleri doğru ve okunabilir.
- [ ] **Referanslar** — Kullanılan tüm referans dokümanlar "Referanslar"
      bölümünde listelenmiştir.

### 1.5 İzlenebilirlik

- [ ] **Gereksinim bağlantıları** — Doküman içeriği, ilgili gereksinim
      kayıtlarına (varsa) referans verir.
- [ ] **Issue bağlantıları** — Dokümanın hazırlandığı issue numarası
      belirtilmiştir.
- [ ] **Test kanıtları** — Test kanıtları (log, ekran görüntüsü, ölçüm
      sonucu) eklenmiş veya bağlantısı verilmiştir.
- [ ] **Test sonuçları** — Test sonuçları özetlenmiş ve issue'ya eklenmiştir.
- [ ] **Gereksinim izlenebilirliği** — Gereksinim–doküman–test izlenebilirlik
      ilişkisi kurulabilir durumdadır.

### 1.6 Gizlilik ve Ekler

- [ ] **Gizlilik derecesi** — Doküman üzerinde doğru gizlilik derecesi
      (ör. Genel / Şirket İçi / Gizli) işaretlenmiştir.
- [ ] **Ek dosyalar** — Zorunlu ekler (test raporu, onay yazısı vb.)
      eklenmiştir.

### 1.7 Final ve Gönderim Kontrolleri

- [ ] **Final format** — Doküman, gönderim için uygun nihai formattadır
      (ör. düzenlenebilir kaynak + PDF).
- [ ] **PDF kontrolü** — PDF sürümü açılabilir, bozuk değil, tüm sayfalar
      mevcut.
- [ ] **Gönderim kontrolü** — Gönderim adresi/hedefi (kişi, birim, sistem)
      doğrulanmıştır.
- [ ] **Final doküman kontrolü** — Final doküman, issue'daki "Final Doküman"
      alanına eklenmiş/bağlanmıştır.
- [ ] **Gönderilen doküman kontrolü** — Fiilen gönderilen sürüm, issue'daki
      "Gönderilen Doküman" alanına eklenmiş/bağlanmıştır ve final dokümanla
      aynı olduğu doğrulanmıştır.

## 2. Checklist'in Issue İçinde Kullanımı

Bu checklist, issue formundaki ilgili bölümlere veya bir issue yorumuna kopyalanıp
Markdown checkbox olarak (`- [ ] Madde`) kullanılabilir. Takım lideri ve birim
lideri, kontrol sırasında bu listeyi referans almalıdır.

## 3. Şirket Doküman Kontrol Kılavuzunun Eklenmesi

1. Şirketinize ait resmi doküman kontrol kılavuzunu (PDF/Word/Markdown)
   `docs/company-document-control-guide/` klasörüne ekleyin.
2. Bu klasördeki `README.md` dosyasını, eklediğiniz dosyanın adını ve
   sürümünü belirtecek şekilde güncelleyin.
3. Bu dosyadaki (`DOCUMENT_CONTROL_GUIDE.md`) üstteki bağlantının doğru
   dosyaya işaret ettiğini doğrulayın.
