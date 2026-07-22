# İlk Kurulum Kılavuzu (REPOSITORY_SETUP.md)

Bu doküman, bu template kullanılarak yeni bir repository oluşturulduktan
sonra izlenmesi gereken kurulum adımlarını açıklar.

## Adım 1 — Boş Repository Oluşturma

1. GitHub üzerinde yeni ve boş bir repository oluşturun (veya bu template'i
   "Use this template" ile yeni bir repository'ye dönüştürün).
2. Repository görünürlüğünü (private/internal/public) şirket politikanıza
   göre belirleyin.

## Adım 2 — Dosyaları GitHub'a Gönderme

```bash
git init
git add .
git commit -m "chore: repository template ilk kurulumu"
git branch -M main
git remote add origin <REPOSITORY_URL>
git push -u origin main
```

## Adım 3 — Label Scriptini Çalıştırma

Windows (PowerShell):

```powershell
./scripts/setup-labels.ps1
```

Linux/macOS (bash):

```bash
chmod +x scripts/setup-labels.sh
./scripts/setup-labels.sh
```

> Script, [GitHub CLI](https://cli.github.com/) (`gh`) kullanır. Çalıştırmadan
> önce `gh auth login` ile giriş yapmış olmanız gerekir.

## Adım 4 — CODEOWNERS Yer Tutucularını Değiştirme

[.github/CODEOWNERS](../.github/CODEOWNERS) dosyasındaki şu yer tutucuları
gerçek GitHub kullanıcı adları veya takımlarıyla değiştirin:

- `@team-leader-placeholder`
- `@unit-leader-placeholder`
- `@embedded-software-team-placeholder`

## Adım 5 — Takım Lideri ve Birim Lideri Bilgilerini Doldurma

Ana [README.md](../README.md) dosyasındaki "Hazırlayan ve Sorumlu Bilgileri"
bölümündeki `[DOLDURULACAK]` yer tutucularını gerçek bilgilerle doldurun.

## Adım 6 — Branch Protection Ayarlarını Yapma

`main` ve `develop` branch'leri için (GitHub repository Settings →
Branches):

- Pull request olmadan doğrudan push'u engelleyin.
- En az 1 onay (review) zorunluluğu ekleyin.
- CODEOWNERS onayını zorunlu kılın (varsa).
- Force push ve branch silmeyi kısıtlayın.

## Adım 7 — GitHub Actions İzinlerini Kontrol Etme

Repository Settings → Actions → General:

- "Workflow permissions" bölümünde en az **"Read and write permissions"**
  seçili olmalıdır (workflow'ların issue'ları yorumlayabilmesi ve
  açıp/kapatabilmesi için).
- "Allow GitHub Actions to create and approve pull requests" ihtiyacınıza
  göre ayarlanabilir (bu template bunu gerektirmez).

## Adım 8 — Issue Şablonlarının Göründüğünü Kontrol Etme

Repository Settings → General → Features altında "Issues" özelliğinin açık
olduğunu doğrulayın. `.github/ISSUE_TEMPLATE/` klasöründeki `.md`
şablonlarının "New issue" ekranında (şablon seçim listesinde) göründüğünü
kontrol edin.

## Adım 9 — Şirket Doküman Kontrol Kılavuzunu Ekleme

Şirketinize ait resmi doküman kontrol kılavuzunu
`docs/company-document-control-guide/` klasörüne ekleyin ve o klasördeki
`README.md` dosyasını güncelleyin. Detaylar için
[DOCUMENT_CONTROL_GUIDE.md](DOCUMENT_CONTROL_GUIDE.md).

## Adım 10 — Chat ve İletişim Bağlantılarını Ayarlama

Takımınızın kullandığı chat platformunu (Teams/Slack/WhatsApp) ve grup
bağlantılarını belirleyin; bu bilgiler issue bazında girileceği için
merkezi bir ayar gerekmez, ancak README'deki iletişim bölümünü ekibinize
göre güncelleyebilirsiniz. Detaylar için [COMMUNICATION_GUIDE.md](COMMUNICATION_GUIDE.md).

## Adım 11 — Test Issue Oluşturma

1. "New Issue" → "🔧 Gömülü Yazılım / Teknik Doküman Görevi" şablonunu seçin.
2. Örnek/test verilerle bir issue oluşturun.
3. Tüm bölümlerin ve checkbox listelerinin beklendiği gibi (front-matter'dan
   gelen başlık/etiket dahil) göründüğünü doğrulayın.
4. `issue_validation.yml` workflow'unun tetiklendiğini ve (varsa eksik
   alanlar için) uyarı yorumu yazdığını kontrol edin (Actions sekmesi).

## Adım 12 — Revizyon Akışını Test Etme

1. Test issue'sına `status:revision-required` etiketini ekleyin.
2. Issue kapalıysa otomatik olarak yeniden açıldığını doğrulayın.
3. `revision_workflow.yml` workflow'unun çalıştığını ve hatırlatma
   yorumunu yazdığını kontrol edin.

## Adım 13 — Onay Akışını Test Etme

1. Test issue'sına sırasıyla `status:unit-leader-review` ve
   `status:ready-for-delivery` etiketlerini, önce gerekli onay
   etiketlerini (`approval:team-leader`, `approval:unit-leader`) **eklemeden**
   uygulayın.
2. `approval_validation.yml` workflow'unun eksik onay uyarısı yazdığını
   doğrulayın.
3. Onay etiketlerini ekleyip aynı senaryoyu tekrarlayarak uyarının
   oluşmadığını doğrulayın.

## Adım 14 — Hatalı Issue Kapatma Senaryosunu Test Etme

1. Test issue'sını, gerekli onay etiketleri ve `status:sent` etiketi
   olmadan kapatın.
2. `issue_validation.yml` workflow'unun issue'yu otomatik olarak yeniden
   açtığını ve gerekçeyi açıklayan bir yorum yazdığını doğrulayın.
3. Test tamamlandıktan sonra test issue'sunu temizleyin/kapatın.

---

Kurulum tamamlandıktan sonra bu dosyadaki adımları bir kez daha gözden
geçirerek hiçbir adımın atlanmadığından emin olun.
