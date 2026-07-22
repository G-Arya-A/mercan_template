# Sınırlamalar (LIMITATIONS.md)

Bu doküman, bu repository template'inin dayandığı GitHub özelliklerinin
gerçek yeteneklerini ve sınırlarını açıkça belirtir. Amaç, "gerçekte
desteklenmeyen bir şeyi destekleniyormuş gibi göstermemek"tir.

> **Not:** Bu repository, `.github/ISSUE_TEMPLATE/` altında GitHub'ın yeni
> **Issue Forms** (`.yml`, yapılandırılmış dropdown/checkbox/required alan
> destekli) biçimi yerine, bilinçli olarak **klasik Markdown issue
> template'lerini** (`.md`, YAML front-matter + serbest Markdown gövde)
> kullanır. Bu tercihin getirdiği ek sınırlamalar aşağıda ayrıca belirtilmiştir.

## 1. Klasik Markdown Issue Template'lerinin Gerçek Yetenekleri

Bir `.md` issue template'i şu iki bölümden oluşur:

1. **YAML front-matter** (`---` ile sınırlı bölüm) — yalnızca `name`,
   `about`, `title`, `labels`, `assignees` gibi **sabit** alanları destekler.
   Bunlar dışında yapılandırılmış bir alan tanımlanamaz.
2. **Markdown gövde** — issue açıldığında olduğu gibi issue açıklamasına
   kopyalanan **düz metindir**. Kullanıcı bu metni elle doldurur/düzenler.

Bunun sonucunda:

- **Gerçek dropdown yoktur.** "Yalnızca birini işaretleyin" talimatıyla bir
  Markdown checkbox listesi (`- [ ] Seçenek`) sunulur; kullanıcı birden
  fazlasını işaretlemekten teknik olarak **engellenemez**.
- **Gerçek "required" (zorunlu) alan yoktur.** Issue Forms'taki
  `validations: required: true` özelliği klasik `.md` template'lerinde
  **mevcut değildir**. Bir alanın boş bırakılıp bırakılmadığı yalnızca
  GitHub Actions ile issue metni üzerinden **advisory (uyarı amaçlı)**
  olarak kontrol edilebilir (bkz. `issue_validation.yml`).
- **Checkbox, gerçek bir form bileşeni değil, düz Markdown söz dizimidir**
  (`- [ ] Madde`). GitHub bunu tıklanabilir hâle getirir, ancak
  birbirleriyle çelişen checkbox'ların aynı anda işaretlenmesini
  **engellemez**.

## 2. Neden Issue Forms Değil de Klasik `.md` Template?

Bu repository, GitHub'ın yeni Issue Forms (`.yml`) özelliği yerine bilinçli
olarak klasik `.md` template'lerini kullanır. Bu tercihin bilinen
dezavantajı, yukarıdaki maddelerde açıklanan teknik doğrulama eksikliğidir
(gerçek dropdown, gerçek zorunlu alan yoktur). Bu repository'de bu eksiklik
şu şekilde telafi edilmeye çalışılır:

- Şablonlarda net "yalnızca birini işaretleyin" gibi kullanım talimatları.
- `issue_validation.yml`, `revision_workflow.yml`, `approval_validation.yml`
  workflow'ları ile metin bazlı **advisory** kontroller.
- Takım lideri / birim lideri kontrolü sırasında manuel doğrulama
  (bkz. docs/APPROVAL_PROCESS.md).

## 3. Popup / Modal Pencere Desteği

- **Klasik Markdown issue template'leri gerçek popup destekler mi?** Hayır.
  Bir alana "tıklandığında" ayrı bir popup/modal pencere **açılmaz**;
  tüm form tek bir statik Markdown metnidir.
- **Markdown genel olarak gerçek popup destekler mi?** Hayır. GitHub
  Markdown, JavaScript çalıştırmaz; popup, modal, dinamik pencere gibi
  bileşenler oluşturulamaz.
- **En yakın desteklenen alternatif:** `<details><summary>...</summary>...</details>`
  HTML etiketi, GitHub Markdown'da render edilir ve tıklanınca açılıp
  kapanan bir bölüm oluşturur. Bu, popup'a en yakın deneyimdir ve bu
  repository'de dokümantasyon dosyalarında kullanılabilir.

## 4. Dropdown Kullanımı

Gerçek dropdown bileşeni **yalnızca** GitHub Issue Forms'ta (`.yml`
şablonları) mevcuttur. Bu repository klasik `.md` template kullandığı için
hiçbir yerde gerçek dropdown yoktur; onun yerine "yalnızca birini
işaretleyin" notuyla Markdown checkbox listesi kullanılır.

## 5. Details (Açılır/Kapanır Bölüm) Kullanımı

`<details>` etiketi tüm Markdown dosyalarında (README, PR şablonu, issue
template'leri, docs/*) kullanılabilir. Bu repository'de uzun kontrol
listelerini kısaltmak için kullanılmıştır.

## 6. Dosya Yükleme

Klasik Markdown issue template'leri doğrudan bir dosya yükleme (file
upload) form bileşeni **içermez**. Dosya ekleme şu şekilde yapılır:

1. Dosyayı issue açıklamasına veya bir yoruma sürükleyip bırakmak (GitHub
   otomatik olarak bir `user-attachments` bağlantısı oluşturur).
2. Harici bir sisteme (SharePoint, Drive, dahili sunucu) yükleyip bağlantı
   paylaşmak.

Detaylar için [ATTACHMENT_GUIDE.md](ATTACHMENT_GUIDE.md).

## 7. Gerçek Modal Pencere İçin Neler Gerekir?

- **GitHub App gerekir mi?** Gerçek bir modal/popup deneyimi (ör. issue
  açıldığında özel bir arayüz penceresi) için GitHub'ın kendi arayüzüne
  gömülü bir **GitHub App** (Actions veya Probot tabanlı) ya da bir
  **GitHub Issue/Custom Properties entegrasyonu** gerekir.
- **Harici web paneli gerekebilir mi?** Evet. Gelişmiş, formların ötesinde
  bir kullanıcı deneyimi (ör. sürükle-bırak Kanban, gerçek zamanlı onay
  paneli, gerçek dropdown/zorunlu alan doğrulaması) isteniyorsa GitHub API
  üzerine kurulu ayrı bir web uygulaması gerekir (bu repository'nin
  kapsamı dışındadır).
- **Browser extension gerekebilir mi?** GitHub sayfalarına DOM enjeksiyonu
  yaparak popup benzeri deneyim sağlamak teorik olarak mümkündür, ancak bu
  yaklaşım kullanıcı bazlıdır, merkezi olarak dağıtılamaz ve bu repository
  template'inin kapsamında değildir.
- **Özel uygulama geliştirilmesi gerekir mi?** Yukarıdaki ihtiyaçların
  ötesinde (ör. otomatik e-posta bildirimleri, gerçek zamanlı onay
  akışları, gerçek zorunlu alan doğrulaması) için özel bir backend/frontend
  uygulaması geliştirilmesi gerekebilir.

## 8. GitHub Actions'ın Yapabileceği ve Yapamadığı

### Yapabildikleri (bu repository'de uygulanmıştır)

- Issue açıldığında/düzenlendiğinde/etiketlendiğinde otomatik yorum yazma.
- Belirli bir etiket eklendiğinde issue'yu yeniden açma.
- Birden fazla `status:*` etiketi varsa uyarı yazma.
- Onay etiketleri (`approval:team-leader`, `approval:unit-leader`) eksikse
  uyarı yazma.
- Gerekli onaylar/gönderim olmadan kapatılan issue'yu yeniden açma.
- Issue metni içinde belirli anahtar kelimelerin (ör. "Kabul Kriterleri")
  bulunup bulunmadığını metin bazlı olarak kontrol etme.

### Yapamadıkları (Advisory/Uyarı Amaçlı Kalanlar)

- Bir kullanıcının bir etiketi **eklemesini/kaldırmasını engellemek**
  (GitHub, issue etiketleri için "branch protection" benzeri bir zorunlu
  kural mekanizması sunmaz).
- Bir issue formundaki bir alanın **içeriğinin doğruluğunu** (ör. girilen
  bağlantının gerçekten geçerli bir doküman olup olmadığını) doğrulamak.
- Bir alanın **doldurulmasını issue açılırken teknik olarak zorunlu
  kılmak** (klasik `.md` template'lerinde `required` mekanizması yoktur;
  yalnızca issue açıldıktan **sonra** metin bazlı advisory kontrol
  yapılabilir).
- Checkbox'ların **birbiriyle çelişmesini** teknik olarak engellemek
  (ör. "İş henüz başlamadı" ve "Geliştirme tamamlandı" aynı anda
  işaretlenebilir; bu yalnızca dokümantasyonla caydırılabilir).

Bu nedenle bu repository'deki tüm bu tür kontroller **advisory (uyarı
amaçlı)** olarak tasarlanmış ve ilgili workflow dosyalarında açıkça
belirtilmiştir.

## 9. Özet Tablo

| Özellik | Durum |
| --- | --- |
| Gerçek dropdown (klasik `.md` template'lerde) | ❌ Desteklenmiyor — Markdown checkbox listesi kullanılır |
| Gerçek zorunlu (required) alan (klasik `.md` template'lerde) | ❌ Desteklenmiyor — yalnızca advisory (issue açıldıktan sonra) kontrol edilebilir |
| Checkbox (Markdown söz dizimi olarak) | ✅ Var, ancak yalnızca görsel — çelişki engellenemez |
| Front-matter sabit alanlar (`name`, `about`, `title`, `labels`, `assignees`) | ✅ Destekleniyor |
| Dosya yükleme (issue template içinde) | ❌ Desteklenmiyor — sürükle-bırak/bağlantı kullanılır |
| Gerçek popup/modal pencere | ❌ Desteklenmiyor — `<details>` en yakın alternatif |
| Etiket ekleme/kaldırmayı engelleme | ❌ Desteklenmiyor — yalnızca advisory uyarı yazılabilir |
| Checkbox çelişkisini engelleme | ❌ Desteklenmiyor — yalnızca dokümantasyonla caydırılır |
| Kapatılan issue'yu otomatik yeniden açma | ✅ Destekleniyor (GitHub Actions ile) |
