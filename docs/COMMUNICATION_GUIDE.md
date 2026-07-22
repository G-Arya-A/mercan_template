# İletişim Kanalı Kılavuzu (COMMUNICATION_GUIDE.md)

Bu doküman, görev/doküman süreçlerinde kullanılan iletişim kanallarının
(chat grubu, toplantı, e-posta vb.) issue ile ilişkilendirilmesini açıklar.

## 1. Temel Kural

**Chat grubu (Teams, Slack, WhatsApp vb.), issue kaydının yerine geçmez.**

Chat üzerinden alınan her önemli karar, revizyon talebi, onay veya tarih
değişikliği **mutlaka ilgili issue içine de yazılmalıdır**. Aksi hâlde:

- Karar izlenebilir olmaktan çıkar.
- Chat geçmişi silinir/kaybolursa karar kaydı da kaybolur.
- Yeni katılan ekip üyeleri karar geçmişini takip edemez.

## 2. Issue Formundaki İletişim Alanları

Issue formunda bulunan iletişim alanları:

| Alan | Açıklama |
| --- | --- |
| İletişim Platformu | Teams / Slack / WhatsApp / E-posta / Yüz yüze / Diğer |
| Chat Grubu Adı | Görev için kullanılan grup/kanal adı |
| Chat Grubu Bağlantısı | Gruba erişim bağlantısı (varsa) |
| İlgili Kişi | İletişimden sorumlu/temas kurulacak kişi |
| Son İletişim Tarihi | En son ne zaman iletişim kurulduğu |
| Toplantı Notu Bağlantısı | İlgili toplantı tutanağı/notu bağlantısı |
| Karar Kaydı | Chat/toplantıda alınan kararın issue'ya yazılmış özeti |
| Tartışma Bağlantısı | Uzun tartışmaların yapıldığı thread/konu bağlantısı |
| İletişim Notları | Serbest metin ek notlar |

## 3. Karar Kaydı Nasıl Yazılır?

Karar kaydı için önerilen format (issue yorumu veya "Karar Kaydı" alanı
içinde):

```
[TARİH] - [PLATFORM] üzerinden [KİŞİ/GRUP] ile yapılan görüşmede:
Karar: <kararın özeti>
Etkisi: <duruma / tarihe / kapsama etkisi>
```

Örnek:

```
16.07.2026 - Teams üzerinden Takım Lideri ile yapılan görüşmede:
Karar: Revizyon son tarihi 20.07.2026 olarak güncellendi.
Etkisi: Issue'daki "Revizyon Son Tarihi" alanı güncellendi.
```

## 4. Uygulama Önerileri

- Her görev için tek bir chat grubu/kanal kullanılması, karışıklığı azaltır.
- Chat grubu bağlantısı, grup değiştiğinde issue içinde güncellenmelidir.
- Kritik kararlar için chat mesajının ekran görüntüsü, gerekirse "Ek Dosyalar"
  alanına eklenebilir.
- Toplantı notları varsa, tam metin yerine bağlantı (Toplantı Notu Bağlantısı)
  paylaşılması, issue'nun okunabilirliğini korur.
