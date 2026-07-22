# Gömülü Yazılım ve Teknik Doküman Süreç Yönetimi — Repository Template

Bu repository, **gömülü yazılım geliştirme görevlerinin** ve **teknik doküman
hazırlama / kontrol / onay / gönderim** süreçlerinin GitHub üzerinden uçtan
uca izlenmesi için hazırlanmış bir **süreç yönetimi template'idir**.

> ⚠️ **Kapsam Notu:** Bu template, gömülü yazılım veya uygulama **kaynak
> kodu içermez**. Yalnızca repository yönetimi, issue takibi, dokümantasyon,
> kontrol listeleri, onay süreci, revizyon takibi ve GitHub Actions
> otomasyonlarını içerir.

## İçindekiler

- [Amaç ve Hedef Kullanıcılar](#amaç-ve-hedef-kullanıcılar)
- [Süreçler](#süreçler)
- [Durumlar](#durumlar)
- [Normal İş Akışı](#normal-i̇ş-akışı)
- [Kullanım Kılavuzu](#kullanım-kılavuzu)
- [Doküman Kontrol Checklist](#doküman-kontrol-checklist)
- [Şirket Doküman Kontrol Kılavuzu](#şirket-doküman-kontrol-kılavuzu)
- [İletişim Kanalı ve Chat Grubu](#i̇letişim-kanalı-ve-chat-grubu)
- [Otomatik / Manuel İşlemler](#otomatik--manuel-i̇şlemler)
- [GitHub Kısıtlamaları](#github-kısıtlamaları)
- [Repository İlk Kurulumu](#repository-i̇lk-kurulumu)
- [Label Sistemi](#label-sistemi)
- [GitHub Actions Yetkileri](#github-actions-yetkileri)
- [Branch Koruma Kuralları](#branch-koruma-kuralları)
- [Definition of Done](#definition-of-done)
- [Sürümleme](#sürümleme)
- [Hazırlayan ve Sorumlu Bilgileri](#hazırlayan-ve-sorumlu-bilgileri)
- [Varsayımlar](#varsayımlar)

## Amaç ve Hedef Kullanıcılar

Bu template şu amaçlarla kullanılmak üzere tasarlanmıştır:

- Gömülü yazılım geliştirme görevlerinin takibi (kod bu repository'de
  tutulmaz; iş takibi bu repository'de yapılır).
- Teknik doküman hazırlama, kontrol, onay ve gönderim sürecinin izlenmesi.
- Gelen/girdi/çalışma/revize/final/gönderilen doküman ayrımının net
  tutulması.
- Takım lideri ve birim lideri onay süreçlerinin kayıt altına alınması.
- Revizyon taleplerinin ve revizyon geçmişinin izlenebilir olması.
- İletişim kanalı ve chat grubu bilgilerinin issue ile ilişkilendirilmesi.

**Hedef kullanıcılar:** Gömülü yazılım geliştiricileri, teknik doküman
yazarları, test mühendisleri, takım liderleri, birim liderleri ve kalite/doküman
kontrol sorumluları.

## Süreçler

Bu template aşağıdaki süreçleri yönetir:

- Gömülü yazılım geliştirme görevleri
- Teknik doküman hazırlama
- Gelen dokümanların kaydedilmesi
- Çalışma dokümanlarının takibi
- Revize edilen dokümanların takibi
- Gönderilen dokümanların kaydedilmesi
- Test planı hazırlama
- Kod gözden geçirme
- Takım lideri onayı
- Birim lideri kontrolü
- Doküman gönderimi
- Revizyon talebi
- Tamamlanan işin yeniden açılması
- Kabul kriterleri
- Ek dosya kontrolü
- Doküman kontrol checklist süreci
- İletişim kanalı ve chat grubu takibi

## Durumlar

| # | Durum |
| - | --- |
| 1 | Başlanmadı |
| 2 | Geliştirme |
| 3 | Test Planı |
| 4 | Kod Gözden Geçirme |
| 5 | Takım Lideri Kontrolü |
| 6 | Birim Lideri Kontrolü |
| 7 | Gönderime Hazır |
| 8 | Gönderildi |
| 9 | Tamamlandı |
| 10 | Beklemede |
| 11 | Revize Gerekli |

Durumların tam anlamı için [docs/STATUS_GUIDE.md](docs/STATUS_GUIDE.md)
dosyasına bakın.

## Normal İş Akışı

```
Başlanmadı → Geliştirme → Test Planı → Kod Gözden Geçirme
→ Takım Lideri Kontrolü → Birim Lideri Kontrolü
→ Gönderime Hazır → Gönderildi → Tamamlandı
```

"Beklemede" durumu her aşamada geçici olarak kullanılabilir. Her görev için
tüm aşamalar zorunlu olmayabilir (issue formunda "Bu Göreve Uygulanacak
Aşamalar" alanından seçilir). Ancak **Takım Lideri Kontrolü → Birim Lideri
Kontrolü → Gönderildi → Tamamlandı** sırası hiçbir görev türünde bozulamaz.

Detaylı durum geçiş tablosu için [docs/WORKFLOW.md](docs/WORKFLOW.md).

<details>
<summary><strong>Bir issue ne zaman "Tamamlandı" sayılır? (özet — tam liste için Definition of Done bölümüne bakın)</strong></summary>

Bir issue, **yalnızca geliştirme tamamlandığı için** Tamamlandı durumuna
geçmez. Geliştirme + test + kod gözden geçirme + doküman kontrolü + takım
lideri onayı + birim lideri onayı + final doküman + gönderim + kabul
kriterleri + zorunlu ekler — uygulanabilir olanların hepsi tamamlanmalıdır.

</details>

## Kullanım Kılavuzu

### Issue Nasıl Oluşturulur?

1. Repository'de "Issues" sekmesine gidin → "New Issue".
2. Göreve uygun formu seçin:
   - **🔧 Gömülü Yazılım / Teknik Doküman Görevi** — kod içeren görevler için.
   - **📄 Teknik Doküman Görevi** — yalnızca doküman süreçleri için.
   - **🔁 Revizyon Talebi** — mevcut bir işin revizyonu için.
   - **🐞 Hata Bildirimi** — tespit edilen hatalar için.
3. Formu doldurun ve "Bu Göreve Uygulanacak Aşamalar" alanından geçerli
   aşamaları seçin.
4. İlgili `status:*` ve `type:*` etiketlerini ekleyin (label listesi
   otomatik önerilmiyorsa manuel ekleyin).

### Görev Nasıl Başlatılır?

- Issue'daki "Mevcut Durum" alanını **Geliştirme** olarak güncelleyin.
- `status:not-started` etiketini kaldırıp `status:in-development` ekleyin.
- İlerleme takibinde "İş başlatıldı" checkbox'ını işaretleyin.

### İş Devam Ediyor Olarak Nasıl İşaretlenir?

- İlerleme takibinde "İş devam ediyor" checkbox'ını işaretleyin ve
  "İş henüz başlamadı" işaretini kaldırın (çelişkiyi önlemek için).

### Beklemede Durumu Nasıl Kullanılır?

- `status:waiting` etiketini ekleyin.
- Hangi aşamada ve neden beklemeye alındığını issue yorumuna yazın.
- Bekleme nedeni ortadan kalktığında önceki aktif duruma dönün.
- Detaylar: [docs/STATUS_GUIDE.md](docs/STATUS_GUIDE.md#3-beklemede-durumunun-kullanımı)

### Doküman Alanları Nasıl Doldurulur?

| Alan | Ne Zaman Doldurulur |
| --- | --- |
| Gelen Doküman | Görev başlamadan önce dışarıdan alınan doküman varsa |
| Girdi Dokümanı | Görev için referans/girdi kullanılan doküman varsa |
| Çalışma Dokümanı | Taslak/ara sürüm üzerinde çalışılırken |
| Revize Doküman | Bir revizyon sonrası güncellenen sürüm |
| Final Doküman | Onaylardan geçmiş, gönderime hazır nihai sürüm |
| Gönderilen Doküman | Fiilen gönderilmiş sürüm |
| Ek Dosyalar | Diğer tüm destekleyici dosyalar |

Dosya yükleme desteklenmediği için dosyayı issue yorumuna **sürükleyip
bırakın** veya bir **bağlantı** girin. Detaylar:
[docs/ATTACHMENT_GUIDE.md](docs/ATTACHMENT_GUIDE.md)

### Takım Lideri Kontrolü Nasıl Yapılır?

Takım lideri, [docs/APPROVAL_PROCESS.md](docs/APPROVAL_PROCESS.md)
içindeki checklist'i uygular, onayını issue'ya yorum olarak yazar ve
`approval:team-leader` etiketini ekler.

### Birim Lideri Kontrolü Nasıl Yapılır?

Birim lideri, takım lideri onayının mevcut olduğunu doğruladıktan sonra
kendi checklist'ini uygular, onayını issue'ya yazar ve
`approval:unit-leader` etiketini ekler. Detaylar:
[docs/APPROVAL_PROCESS.md](docs/APPROVAL_PROCESS.md)

### Doküman Gönderimi Nasıl Kaydedilir?

Birim lideri onayından sonra doküman gönderilir; "Gönderilen Doküman"
alanı doldurulur ve `status:sent` etiketi eklenir.

### Revizyon Talebi Nasıl Oluşturulur?

"🔁 Revizyon Talebi" formu kullanılarak yeni bir issue açılır ve orijinal
issue numarasına bağlanır, veya orijinal issue üzerinden revizyon bilgileri
girilerek `status:revision-required` etiketi eklenir. Detaylar:
[docs/REVISION_PROCESS.md](docs/REVISION_PROCESS.md)

### Tamamlanan Issue Nasıl Yeniden Açılır?

- Revizyon talebi açıldığında issue otomatik olarak yeniden açılır
  (`revision_workflow.yml`).
- Gerekli onaylar/gönderim olmadan kapatılan issue'lar otomatik olarak
  yeniden açılır (`issue_validation.yml`).
- Manuel olarak da "Reopen issue" butonu kullanılabilir.

### Doküman Kontrol Checklist Nasıl Kullanılır?

[docs/DOCUMENT_CONTROL_GUIDE.md](docs/DOCUMENT_CONTROL_GUIDE.md) içindeki
listeyi issue yorumuna kopyalayıp Markdown checkbox (`- [ ] Madde`) olarak
işaretleyin.

### Şirket Doküman Kontrol Kılavuzu Nereye Eklenecek?

[docs/company-document-control-guide/](docs/company-document-control-guide/README.md)
klasörüne. Bu klasör şu anda bir **yer tutucudur**; gerçek şirket kılavuzu
buraya eklenmelidir.

### Chat Grubu ve İletişim Kanalı Nasıl Kaydedilir?

Issue formundaki "İletişim Platformu", "Chat Grubu Adı/Bağlantısı" ve
"Karar Kaydı" alanları kullanılır. **Chat grubu, issue kaydının yerine
geçmez** — önemli kararlar issue'ya da yazılmalıdır. Detaylar:
[docs/COMMUNICATION_GUIDE.md](docs/COMMUNICATION_GUIDE.md)

## Doküman Kontrol Checklist

Ayrıntılı liste için [docs/DOCUMENT_CONTROL_GUIDE.md](docs/DOCUMENT_CONTROL_GUIDE.md).

<details>
<summary>Özet checklist (tıklayarak genişletin)</summary>

- Dosya isimlendirme standardı
- Şirket doküman şablonu kontrolü
- Doküman başlığı / kodu
- Proje / modül / alt sistem adı
- Hazırlayan / kontrol eden / onaylayan kişi
- Revizyon numarası / tarihi / geçmişi
- Sayfa numarası, üst/alt bilgi, içindekiler
- Kısaltmalar, teknik terminoloji
- Şekiller, diyagramlar, tablolar
- Referanslar, gereksinim ve issue bağlantıları
- Test kanıtları, test sonuçları, gereksinim izlenebilirliği
- Gizlilik derecesi, ek dosyalar
- Final format, PDF kontrolü, gönderim kontrolü

</details>

## Şirket Doküman Kontrol Kılavuzu

Gerçek şirket kılavuzu şu anda mevcut değildir. Kılavuz eklendiğinde
[docs/company-document-control-guide/](docs/company-document-control-guide/README.md)
klasöründe bulunacaktır. Bağlantı: **[DOLDURULACAK]**

## İletişim Kanalı ve Chat Grubu

Bkz. [docs/COMMUNICATION_GUIDE.md](docs/COMMUNICATION_GUIDE.md). Özet
kural: chat grubu bir iletişim aracıdır, karar kaydı değildir; kararlar
issue'ya yazılmalıdır.

## Otomatik / Manuel İşlemler

| İşlem | Tür |
| --- | --- |
| Eksik alan/onay uyarısı yazma | Otomatik (advisory) |
| Çelişkili status etiketi uyarısı | Otomatik (advisory) |
| Gerekli onaylar olmadan kapatılan issue'yu yeniden açma | Otomatik |
| Revize Gerekli etiketinde issue'yu yeniden açma | Otomatik |
| Etiket ekleme/kaldırma | Manuel |
| Doküman içeriğinin doğruluğunun değerlendirilmesi | Manuel (Takım/Birim Lideri) |
| Dosya/doküman ekleme | Manuel (sürükle-bırak veya bağlantı) |

## GitHub Kısıtlamaları

Bu repository, klasik Markdown issue template'leri (`.md`, front-matter'lı)
kullanır — GitHub'ın yeni Issue Forms (`.yml`, gerçek dropdown/zorunlu alan
destekli) özelliği bilinçli olarak tercih edilmemiştir. Bunun getirdiği
sınırlar ve GitHub Actions'ın gerçek sınırları
[docs/LIMITATIONS.md](docs/LIMITATIONS.md) dosyasında detaylı şekilde
açıklanmıştır. Özetle:

- Klasik `.md` issue template'lerinde gerçek dropdown ve gerçek "zorunlu
  alan" **yoktur**; bunlar Markdown checkbox listesi ve kullanım
  talimatlarıyla (advisory) taklit edilir.
- Markdown/issue template'leri gerçek popup/modal pencere **desteklemez**;
  en yakın alternatif `<details>` etiketidir.
- Dosya yükleme bileşeni **yoktur**; sürükle-bırak veya bağlantı kullanılır.
- GitHub Actions, etiket eklenmesini/issue kapatılmasını **engelleyemez**,
  yalnızca uyarabilir veya (issue açma/kapama gibi) API üzerinden izin
  verilen aksiyonları alabilir.

## Repository İlk Kurulumu

Adım adım kurulum için [docs/REPOSITORY_SETUP.md](docs/REPOSITORY_SETUP.md)
dosyasına bakın. Özet adımlar:

1. Boş repository oluşturma
2. Dosyaları GitHub'a gönderme
3. Label scriptini çalıştırma
4. CODEOWNERS yer tutucularını değiştirme
5. Takım lideri / birim lideri bilgilerini doldurma
6. Branch protection ayarları
7. GitHub Actions izinlerini kontrol etme
8. Issue şablonlarının doğru göründüğünü kontrol etme
9. Şirket doküman kontrol kılavuzunu ekleme
10. Chat ve iletişim bağlantılarını ayarlama
11-14. Test issue / revizyon / onay / hatalı kapatma senaryolarını test etme

## Label Sistemi

| Label | Açıklama |
| --- | --- |
| `status:not-started` | Durum: Başlanmadı |
| `status:in-development` | Durum: Geliştirme |
| `status:test-plan` | Durum: Test Planı |
| `status:code-review` | Durum: Kod Gözden Geçirme |
| `status:team-leader-review` | Durum: Takım Lideri Kontrolü |
| `status:unit-leader-review` | Durum: Birim Lideri Kontrolü |
| `status:ready-for-delivery` | Durum: Gönderime Hazır |
| `status:sent` | Durum: Gönderildi |
| `status:completed` | Durum: Tamamlandı |
| `status:waiting` | Durum: Beklemede |
| `status:revision-required` | Durum: Revize Gerekli |
| `priority:low` / `medium` / `high` / `critical` | Öncelik seviyesi |
| `type:embedded-software` | Tür: Gömülü yazılım geliştirme |
| `type:document` | Tür: Teknik doküman |
| `type:test` | Tür: Test planı / çalışması |
| `type:bug` | Tür: Hata |
| `type:feature` | Tür: Yeni özellik |
| `type:revision` | Tür: Revizyon |
| `approval:team-leader` | Takım lideri onayı verildi |
| `approval:unit-leader` | Birim lideri onayı verildi |
| `blocked` | Görev bir engel nedeniyle ilerleyemiyor |
| `needs-attachment` | Zorunlu ek dosya eksik |

Label'ları oluşturmak için: `scripts/setup-labels.ps1` (Windows) veya
`scripts/setup-labels.sh` (Linux/macOS).

## GitHub Actions Yetkileri

Tüm workflow dosyaları **minimum yetki** ile çalışır:

```yaml
permissions:
  issues: write
  contents: read
```

Herhangi bir workflow, secrets, token, kullanıcı adı veya harici URL
içermez; yalnızca varsayılan `GITHUB_TOKEN` kullanılır.

## Branch Koruma Kuralları

Önerilen branch koruma ayarları (bkz. [docs/REPOSITORY_SETUP.md](docs/REPOSITORY_SETUP.md)):

- `main` ve `develop` branch'lerine doğrudan push kapalı, yalnızca PR ile.
- En az 1 onay zorunlu.
- CODEOWNERS onayı zorunlu (ayarlandıysa).
- Force push ve branch silme kısıtlı.

### Git Branch Kuralları

| Branch | Amaç |
| --- | --- |
| `main` | Kararlı, onaylanmış durum |
| `develop` | Aktif geliştirme entegrasyonu |
| `feature/*` | Yeni özellik geliştirme |
| `bugfix/*` | Hata düzeltmeleri |
| `hotfix/*` | Acil/kritik düzeltmeler |
| `test/*` | Test planı/çalışması ile ilgili değişiklikler |
| `document/*` | Doküman hazırlama/güncelleme |
| `revision/*` | Revizyon çalışmaları |

### Commit Mesaj Standardı

| Tür | Ne Zaman Kullanılır |
| --- | --- |
| `feat:` | Yeni özellik eklendiğinde |
| `fix:` | Hata düzeltildiğinde |
| `docs:` | Dokümantasyon değişikliğinde |
| `test:` | Test ekleme/güncellemede |
| `refactor:` | Davranış değişmeden yapılan iyileştirmede |
| `chore:` | Bakım, yapılandırma, araç güncellemesi |
| `review:` | Kod gözden geçirme sonrası düzeltmede |
| `revision:` | Revizyon talebi sonrası yapılan değişiklikte |

**Türkçe örnekler:**

```
feat: CAN mesaj filtreleme fonksiyonu eklendi
fix: Sensör okuma taşma hatası düzeltildi
docs: Arayüz kontrol dokümanı Rev-02 güncellendi
test: Bootloader CRC testi eklendi
review: Kod gözden geçirme sonrası değişken isimleri düzeltildi
revision: Takım lideri talebi üzerine tablo 4.2 güncellendi
```

Detaylı PR süreci için [.github/PULL_REQUEST_TEMPLATE.md](.github/PULL_REQUEST_TEMPLATE.md)
ve [CONTRIBUTING.md](CONTRIBUTING.md).

## Definition of Done

Bir görevin **tamamlanmış** sayılabilmesi için (uygulanabilir olduğu ölçüde):

- [ ] Görev kapsamı tamamlanmış olmalı.
- [ ] Kod veya doküman hazırlanmış olmalı.
- [ ] Gerekli testler tamamlanmış olmalı.
- [ ] Kod gözden geçirme tamamlanmış olmalı.
- [ ] Kabul kriterleri karşılanmış olmalı.
- [ ] Ek dosyalar eklenmiş olmalı.
- [ ] Takım lideri onayı alınmış olmalı.
- [ ] Birim lideri onayı alınmış olmalı.
- [ ] Final doküman eklenmiş olmalı.
- [ ] Doküman gönderilmiş olmalı.
- [ ] Gönderilen doküman eklenmiş olmalı.
- [ ] Açık revizyon talebi bulunmamalı.
- [ ] Issue içindeki ilgili checklist tamamlanmış olmalı.

## Sürümleme

Bu template, [Semantic Versioning](https://semver.org/lang/tr/) kullanır:

- **Major:** İş akışında büyük değişiklik (ör. durum modelinin değişmesi).
- **Minor:** Yeni form, checklist veya özellik eklenmesi.
- **Patch:** Yazım düzeltmesi veya küçük iyileştirme.

Değişiklik geçmişi için [CHANGELOG.md](CHANGELOG.md) ([Keep a
Changelog](https://keepachangelog.com/tr/) formatında).

## Hazırlayan ve Sorumlu Bilgileri

> Bu alanlara gerçek bilgi henüz girilmemiştir. Repository kurulumunu
> tamamlayan kişi bu bölümü doldurmalıdır.

| Alan | Değer |
| --- | --- |
| Hazırlayan | `[DOLDURULACAK]` |
| Departman | `[DOLDURULACAK]` |
| Birim | `[DOLDURULACAK]` |
| Takım | `[TAKIM ADI]` |
| Repository Sahibi | `[DOLDURULACAK]` |
| Takım Lideri | `[TAKIM LİDERİ]` |
| Birim Lideri | `[BİRİM LİDERİ]` |
| Template Sürümü | `1.0.0` |
| Oluşturulma Tarihi | `16.07.2026` |
| Son Güncelleme Tarihi | `[DOLDURULACAK]` |
| İletişim Bilgisi | `[DOLDURULACAK]` |
| Repository Bağlantısı | `[DOLDURULACAK]` |
| Doküman Kontrol Kılavuzu Bağlantısı | `[DOLDURULACAK]` |

## Varsayımlar

Bu template hazırlanırken aşağıdaki makul varsayımlar yapılmıştır:

1. GitHub CLI (`gh`) kullanılabilir olduğu varsayılmıştır (label scriptleri
   için).
2. Repository'nin private/internal bir GitHub organizasyonunda barındırılacağı
   varsayılmıştır (görünürlük ayarı kullanıcıya bırakılmıştır).
3. Onay/gönderim/durum takibinin GitHub label'ları ve issue form alanları
   üzerinden yürütüleceği, ayrı bir proje yönetim aracı (Jira, Azure DevOps
   vb.) kullanılmayacağı varsayılmıştır.
4. Şirkete özel doküman şablonu ve kontrol kılavuzunun bu template dışında,
   ayrıca sağlanacağı varsayılmıştır (bkz. company-document-control-guide).
5. Tarih formatı olarak `GG.AA.YYYY` (gün.ay.yıl) varsayılmıştır.
6. `main` ve `develop` branch modeli (Git Flow'un basitleştirilmiş hâli)
   kullanılacağı varsayılmıştır; farklı bir branch stratejisi kullanılıyorsa
   bu doküman güncellenmelidir.

---

Bu README, template'in genel kullanım kılavuzudur. Detaylı süreç dokümanları
için `docs/` klasörüne bakın.
