#!/usr/bin/env bash
#
# Bu repository icin gerekli GitHub label'larini olusturur / gunceller.
# On kosul: GitHub CLI (gh) kurulu olmali ve 'gh auth login' ile oturum
# acilmis olmalidir.

set -euo pipefail

if ! command -v gh &> /dev/null; then
    echo "HATA: GitHub CLI (gh) bulunamadi. https://cli.github.com/ adresinden kurun." >&2
    exit 1
fi

# name|color|description
labels=(
  "status:not-started|ededed|Durum: Başlanmadı - Görev henüz başlamadı"
  "status:in-development|1d76db|Durum: Geliştirme - Aktif geliştirme çalışması sürüyor"
  "status:test-plan|fbca04|Durum: Test Planı - Test planı hazırlanıyor / testler yürütülüyor"
  "status:code-review|d93f0b|Durum: Kod Gözden Geçirme - Kod değişiklikleri incelemede"
  "status:team-leader-review|5319e7|Durum: Takım Lideri Kontrolü - Takım lideri onayı bekleniyor"
  "status:unit-leader-review|5319e7|Durum: Birim Lideri Kontrolü - Birim lideri onayı bekleniyor"
  "status:ready-for-delivery|0e8a16|Durum: Gönderime Hazır - Onaylar tamamlandı, gönderim bekleniyor"
  "status:sent|0052cc|Durum: Gönderildi - Doküman ilgili tarafa gönderildi"
  "status:completed|0e8a16|Durum: Tamamlandı - Tüm koşullar sağlandı, görev kapandı"
  "status:waiting|cccccc|Durum: Beklemede - Görev geçici olarak durduruldu"
  "status:revision-required|b60205|Durum: Revize Gerekli - Revizyon talep edildi"

  "priority:low|c2e0c6|Öncelik: Düşük"
  "priority:medium|fbca04|Öncelik: Orta"
  "priority:high|d93f0b|Öncelik: Yüksek"
  "priority:critical|b60205|Öncelik: Kritik"

  "type:embedded-software|1d76db|Tür: Gömülü yazılım geliştirme"
  "type:document|0075ca|Tür: Teknik doküman"
  "type:test|bfd4f2|Tür: Test planı / test çalışması"
  "type:bug|d73a4a|Tür: Hata / hata düzeltme"
  "type:feature|a2eeef|Tür: Yeni özellik"
  "type:revision|e99695|Tür: Revizyon"

  "approval:team-leader|0e8a16|Onay: Takım lideri onayı verildi"
  "approval:unit-leader|0e8a16|Onay: Birim lideri onayı verildi"

  "blocked|000000|Görev bir engel nedeniyle ilerleyemiyor"
  "needs-attachment|fbca04|Zorunlu ek dosya / doküman eksik"
)

echo "Repository için ${#labels[@]} label oluşturuluyor / güncelleniyor..."

for entry in "${labels[@]}"; do
  IFS='|' read -r name color description <<< "$entry"

  if gh label list --search "$name" --json name --jq ".[] | select(.name == \"$name\") | .name" | grep -qx "$name"; then
    echo "Güncelleniyor: $name"
    gh label edit "$name" --color "$color" --description "$description" > /dev/null
  else
    echo "Oluşturuluyor: $name"
    gh label create "$name" --color "$color" --description "$description" --force > /dev/null
  fi
done

echo "Tamamlandı. Tüm label'lar oluşturuldu / güncellendi."
