# Ek Dosya Kılavuzu (ATTACHMENT_GUIDE.md)

Bu doküman, issue'lara doküman ve dosya eklerken izlenmesi gereken yöntemi
açıklar.

## 1. Neden Doğrudan Dosya Yükleme Alanı Yok?

Bu repository'de kullanılan klasik Markdown issue template'leri (`.md`),
doğrudan bir "dosya yükleme" bileşeni **desteklemez**. Bu teknik bir GitHub
kısıtlamasıdır (bkz. [LIMITATIONS.md](LIMITATIONS.md)). Bu nedenle bu
repository'de dosya ekleme iki yöntemden biriyle yapılır.

## 2. Dosya Ekleme Yöntemleri

### Yöntem 1 — Sürükle-Bırak (Issue Yorumu/Açıklaması)

1. Issue'yu açın veya bir yorum kutusuna tıklayın.
2. Dosyayı (PDF, görsel, log vb.) doğrudan yorum kutusuna sürükleyip bırakın
   veya yapıştırın.
3. GitHub, dosyayı otomatik olarak yükleyip bir Markdown bağlantısı
   oluşturur (`https://github.com/user-attachments/...`).
4. Oluşan bağlantıyı, ilgili issue form alanına (ör. "Final Doküman")
   kopyalayın.

> **Not:** Bu yöntemle yüklenen dosyalar GitHub'ın kendi depolama alanında
> tutulur ve repository'nin git geçmişinin bir parçası olmaz.

### Yöntem 2 — Harici Bağlantı

Doküman, şirketin resmi doküman yönetim sistemi (SharePoint, Confluence,
Google Drive, dahili dosya sunucusu vb.) içinde tutuluyorsa:

1. Dokümanı ilgili sisteme yükleyin.
2. Erişim izinlerinin issue'ya erişimi olan kişilerle uyumlu olduğunu
   doğrulayın.
3. Bağlantıyı ilgili issue form alanına girin.

## 3. Hangi Alan Ne Zaman Kullanılır?

| Alan | Ne Zaman Kullanılır |
| --- | --- |
| **Gelen Doküman** | Görev başlamadan önce dışarıdan/başka birimden alınan doküman. |
| **Girdi Dokümanı** | Görev için referans/girdi olarak kullanılan doküman (gereksinim, şartname vb.). |
| **Çalışma Dokümanı** | Üzerinde hâlâ çalışılan taslak/ara sürüm. |
| **Revize Doküman** | Bir revizyon talebi sonrası güncellenen sürüm. |
| **Final Doküman** | Takım lideri ve birim lideri onayından geçmiş, gönderime hazır nihai sürüm. |
| **Gönderilen Doküman** | Fiilen karşı tarafa/müşteriye/ilgili birime gönderilmiş sürüm. |
| **Ek Dosyalar** | Yukarıdaki kategorilere girmeyen diğer tüm ekler (test kanıtı, ölçüm sonucu, ekran görüntüsü). |

Bu alanlar **birbirinin yerine kullanılmamalıdır** — her biri sürecin farklı
bir aşamasını temsil eder ve izlenebilirlik için ayrı tutulur.

## 4. Zorunlu Ek Dosyalar

Klasik Markdown issue template'lerinde alanlar serbest metin olduğu için
GitHub, bir alanın "en az bir dosya/bağlantı içermeli" şeklinde teknik
olarak zorunlu kılınmasını **desteklemez** (bkz. [LIMITATIONS.md](LIMITATIONS.md)).
Bu nedenle:

- Kritik alanlar (ör. Final Doküman, Gönderilen Doküman) şablonlarda
  "*(zorunlu)*" notuyla işaretlenmiştir; ancak bu yalnızca bir kullanım
  talimatıdır, GitHub bunun doldurulmasını issue açılırken engelleyemez.
- `issue_validation.yml` workflow'u, "Tamamlandı" durumuna geçen issue'larda
  bu alanların boş bırakılıp bırakılmadığını **advisory (uyarı amaçlı)**
  olarak kontrol eder ve eksikse yorum yazar.
- Nihai doğrulama sorumluluğu takım lideri ve birim liderine aittir.

## 5. Önceki Sürümlerin Korunması

Bir doküman revize edildiğinde önceki sürüm **silinmemeli**, yeni sürüm ayrı
bir alana/bağlantıya eklenmelidir. Bkz. [REVISION_PROCESS.md](REVISION_PROCESS.md).
