# Durum Rehberi (STATUS_GUIDE.md)

Bu doküman, her durumun ne anlama geldiğini ve issue içindeki ilerleme
işaretlerinin (checkbox) nasıl kullanılması gerektiğini açıklar.

## 1. Durumların Anlamı

| Durum | Anlamı |
| --- | --- |
| **Başlanmadı** | Görev issue olarak açıldı ancak henüz hiçbir çalışma başlamadı. |
| **Geliştirme** | Gömülü yazılım geliştirme ve/veya doküman hazırlama çalışması aktif olarak sürüyor. |
| **Test Planı** | Test planı hazırlanıyor veya planlanan testler yürütülüyor. |
| **Kod Gözden Geçirme** | Kod değişiklikleri bir Pull Request üzerinden gözden geçiriliyor. |
| **Takım Lideri Kontrolü** | İş, takım lideri onayı bekliyor. |
| **Birim Lideri Kontrolü** | İş, takım lideri onayından geçti; birim lideri kontrolü bekliyor. |
| **Gönderime Hazır** | Tüm iç onaylar tamamlandı; doküman/iş gönderilmeyi bekliyor. |
| **Gönderildi** | Doküman ilgili tarafa (müşteri, başka birim, resmi kayıt) gönderildi. |
| **Tamamlandı** | Tüm koşullar sağlandı; görev tamamen kapatıldı. |
| **Beklemede** | Görev, dış bir bağımlılık veya karar nedeniyle geçici olarak durduruldu. |
| **Revize Gerekli** | Takım lideri, birim lideri veya karşı taraf revizyon talep etti. |

Durum, issue üzerindeki ilgili `status:*` etiketi ile ve issue şablonundaki
"Mevcut Durum" checkbox listesi ile birlikte takip edilir. İkisinin senkron
tutulması sorumluluğu görev sahibine aittir (bkz. [LIMITATIONS.md](LIMITATIONS.md)).

## 2. İlerleme İşaretleri (Checkbox) Kullanımı

Issue formundaki "İlerleme Takibi" checkbox listesi, durumu tamamlayıcı, daha
ince taneli bir takip mekanizmasıdır. Aşağıdaki kurallara dikkat edin:

- Checkbox'lar **birbirini tamamlayıcı** şekilde işaretlenmelidir; örneğin
  "Geliştirme tamamlandı" işaretliyken "İş henüz başlamadı" işaretli
  **olmamalıdır**.
- Markdown checkbox'lar (`- [ ] Madde`) yalnızca görsel bir işarettir;
  GitHub, çelişen checkbox'ların aynı anda işaretlenmesini teknik olarak
  **engelleyemez**. Bu nedenle bu kural advisory'dir (uyarı amaçlı) — ekip
  üyelerinin manuel olarak dikkat etmesi gerekir.
- Önerilen kullanım şekli: bir checkbox işaretlendiğinde, onunla çelişen
  önceki aşama checkbox'ları elle işaretinden çıkarılmalıdır.

### Çelişki Örnekleri (İşaretlenmemesi Gerekenler)

| Çelişen Çift |
| --- |
| "İş henüz başlamadı" + "İş devam ediyor" |
| "İş henüz başlamadı" + "Geliştirme tamamlandı" |
| "Takım lideri kontrolü talep edildi" + "Birim lideri onayladı" (takım lideri onayı olmadan) |
| "Doküman gönderildi" + "İş henüz başlamadı" |

## 3. Beklemede Durumunun Kullanımı

"Beklemede" durumu, herhangi bir aşamada geçici olarak kullanılabilir:

1. Görev beklemeye alınırken, hangi aşamada beklemeye alındığı issue
   yorumlarına not düşülmelidir (ör. "Kod Gözden Geçirme aşamasında,
   donanım teslim alımı bekleniyor").
2. `status:waiting` etiketi eklenir; önceki `status:*` etiketi **kaldırılmaz**,
   yalnızca ek olarak `status:waiting` eklenebilir ya da issue yorumunda
   önceki durum not edilir (repository tercihine göre; bkz. README).
3. Bekleme nedeni ortadan kalktığında görev, issue yorumunda belirtilen
   önceki aktif duruma geri döner.

## 4. Durum ile Etiket İlişkisi

Her durum, aşağıdaki GitHub label'ı ile eşleşir:

| Durum | Label |
| --- | --- |
| Başlanmadı | `status:not-started` |
| Geliştirme | `status:in-development` |
| Test Planı | `status:test-plan` |
| Kod Gözden Geçirme | `status:code-review` |
| Takım Lideri Kontrolü | `status:team-leader-review` |
| Birim Lideri Kontrolü | `status:unit-leader-review` |
| Gönderime Hazır | `status:ready-for-delivery` |
| Gönderildi | `status:sent` |
| Tamamlandı | `status:completed` |
| Beklemede | `status:waiting` |
| Revize Gerekli | `status:revision-required` |
