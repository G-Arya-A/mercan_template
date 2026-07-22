<#
.SYNOPSIS
    Bu repository icin gerekli GitHub label'larini olusturur / gunceller.

.DESCRIPTION
    GitHub CLI (gh) kullanarak status, priority, type, approval ve diger
    yardimci label'lari olusturur. Zaten mevcut olan label'lar guncellenir
    (renk/aciklama). Turkce karakterler PowerShell ciktisinda sorun
    yaratabildigi icin bu dosyadaki mesajlar ASCII uyumlu tutulmustur;
    label aciklamalari (description) UTF-8 olarak gh CLI'ye gonderilir.

.NOTES
    On kosul: GitHub CLI (https://cli.github.com/) kurulu olmali ve
    'gh auth login' ile oturum acilmis olmalidir.
#>

$ErrorActionPreference = "Stop"

function Test-GhCli {
    try {
        $null = Get-Command gh -ErrorAction Stop
    }
    catch {
        Write-Host "HATA: GitHub CLI (gh) bulunamadi. https://cli.github.com/ adresinden kurun." -ForegroundColor Red
        exit 1
    }
}

Test-GhCli

# name | color (hex, # olmadan) | description (Turkce)
$labels = @(
    @{ Name = "status:not-started";          Color = "ededed"; Description = "Durum: Baslanmadi - Gorev henuz baslamadi" }
    @{ Name = "status:in-development";       Color = "1d76db"; Description = "Durum: Gelistirme - Aktif gelistirme calismasi suruyor" }
    @{ Name = "status:test-plan";            Color = "fbca04"; Description = "Durum: Test Plani - Test plani hazirlaniyor / testler yurutuluyor" }
    @{ Name = "status:code-review";          Color = "d93f0b"; Description = "Durum: Kod Gozden Gecirme - Kod degisiklikleri incelemede" }
    @{ Name = "status:team-leader-review";   Color = "5319e7"; Description = "Durum: Takim Lideri Kontrolu - Takim lideri onayi bekleniyor" }
    @{ Name = "status:unit-leader-review";   Color = "5319e7"; Description = "Durum: Birim Lideri Kontrolu - Birim lideri onayi bekleniyor" }
    @{ Name = "status:ready-for-delivery";   Color = "0e8a16"; Description = "Durum: Gonderime Hazir - Onaylar tamamlandi, gonderim bekleniyor" }
    @{ Name = "status:sent";                 Color = "0052cc"; Description = "Durum: Gonderildi - Dokuman ilgili tarafa gonderildi" }
    @{ Name = "status:completed";            Color = "0e8a16"; Description = "Durum: Tamamlandi - Tum kosullar saglandi, gorev kapandi" }
    @{ Name = "status:waiting";              Color = "cccccc"; Description = "Durum: Beklemede - Gorev gecici olarak durduruldu" }
    @{ Name = "status:revision-required";    Color = "b60205"; Description = "Durum: Revize Gerekli - Revizyon talep edildi" }

    @{ Name = "priority:low";                Color = "c2e0c6"; Description = "Oncelik: Dusuk" }
    @{ Name = "priority:medium";             Color = "fbca04"; Description = "Oncelik: Orta" }
    @{ Name = "priority:high";               Color = "d93f0b"; Description = "Oncelik: Yuksek" }
    @{ Name = "priority:critical";           Color = "b60205"; Description = "Oncelik: Kritik" }

    @{ Name = "type:embedded-software";      Color = "1d76db"; Description = "Tur: Gomulu yazilim gelistirme" }
    @{ Name = "type:document";               Color = "0075ca"; Description = "Tur: Teknik dokuman" }
    @{ Name = "type:test";                   Color = "bfd4f2"; Description = "Tur: Test plani / test calismasi" }
    @{ Name = "type:bug";                    Color = "d73a4a"; Description = "Tur: Hata / hata duzeltme" }
    @{ Name = "type:feature";                Color = "a2eeef"; Description = "Tur: Yeni ozellik" }
    @{ Name = "type:revision";               Color = "e99695"; Description = "Tur: Revizyon" }

    @{ Name = "approval:team-leader";        Color = "0e8a16"; Description = "Onay: Takim lideri onayi verildi" }
    @{ Name = "approval:unit-leader";        Color = "0e8a16"; Description = "Onay: Birim lideri onayi verildi" }

    @{ Name = "blocked";                     Color = "000000"; Description = "Gorev bir engel nedeniyle ilerleyemiyor" }
    @{ Name = "needs-attachment";            Color = "fbca04"; Description = "Zorunlu ek dosya / dokuman eksik" }
)

Write-Host "Repository icin $($labels.Count) label olusturuluyor / guncelleniyor..." -ForegroundColor Cyan

foreach ($label in $labels) {
    $name = $label.Name
    $color = $label.Color
    $description = $label.Description

    $existing = gh label list --search $name --json name --jq ".[] | select(.name == `"$name`") | .name" 2>$null

    if ($existing -eq $name) {
        Write-Host "Guncelleniyor: $name" -ForegroundColor Yellow
        gh label edit "$name" --color "$color" --description "$description" | Out-Null
    }
    else {
        Write-Host "Olusturuluyor: $name" -ForegroundColor Green
        gh label create "$name" --color "$color" --description "$description" --force | Out-Null
    }
}

Write-Host "Tamamlandi. Tum label'lar olusturuldu / guncellendi." -ForegroundColor Cyan
