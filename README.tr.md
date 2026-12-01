# Demirbaş Takip Sistemi

🇬🇧 [English](README.md) · 🇹🇷 **Türkçe**

Bir kurumun demirbaşlarını (cihaz, ekipman vb.) kayıttan servise kadar takip eden C# WinForms masaüstü uygulaması. Ürünlerin hangi çalışana zimmetli olduğu, garanti süreleri, servis kayıtları ve geçmişi tek bir panelden yönetilir.

![C#](https://img.shields.io/badge/C%23-239120?logo=csharp&logoColor=white)
![.NET Framework](https://img.shields.io/badge/.NET%20Framework-4.5.1-512BD4)
![MSSQL](https://img.shields.io/badge/MSSQL-CC2927?logo=microsoftsqlserver&logoColor=white)
![LINQ to SQL](https://img.shields.io/badge/ORM-LINQ%20to%20SQL-blue)

## Özellikler

- **Ürün yönetimi:** Barkodlu ürün kaydı, kategori / alt kategori ataması, giriş tarihi ve garanti başlangıç–bitiş bilgisi
- **Zimmet takibi:** Ürünü bir çalışana zimmetleme, zimmetten geri alma, boştaki ve zimmetli ürünleri ayrı listeleme
- **Servis süreci:** Ürünü servise gönderme, servis süresi ve tutarı, garanti kapsamında olup olmadığı, servis geçmişi
- **Geçmiş ve raporlama:** Çalışan bazında ürün geçmişi, arama paneli, listeleri Word belgesine aktarma
- **Silinenler (soft delete):** Kayıtlar fiziksel olarak silinmez, "Silinenler" ekranından geri alınabilir
- **Kullanıcı girişi:** TC kimlik no ve şifre ile giriş, yeni kullanıcı kaydı

## Ekran Görüntüleri

<!-- Ekran görüntülerini docs/ klasörüne ekleyip aşağıdaki satırları açın -->
<!-- ![Giriş ekranı](docs/giris.png) -->
<!-- ![Ana panel](docs/ana-panel.png) -->
<!-- ![Zimmet ekranı](docs/zimmet.png) -->

## Mimari

```
WinForms (MDI ana panel + alt formlar)
        │
        ▼
LINQ to SQL DataContext (DemirbasDB.dbml)
        │
        ▼
Microsoft SQL Server (DemirbasTakip veritabanı)
```

| Klasör / Dosya | İçerik |
|---|---|
| `DemirbasTakip/` | Uygulama kaynak kodu |
| `DemirbasTakip/Eklemeler/` | Ürün, kategori, çalışan, kullanıcı ekleme; zimmet ve servis formları |
| `DemirbasTakip/DemirbasDB.dbml` | LINQ to SQL veri modeli |
| `DemirbasTakip/WordeDonustur.cs` | DataGridView verisini Word tablosuna aktarma |
| `database/schema.sql` | Veritabanını sıfırdan oluşturan SQL script'i |
| `database/DemirbasTakip_MSSQL_Yedek.rar` | Örnek verili veritabanı yedeği (.bak) |

## Veri Modeli

```mermaid
erDiagram
    tbl_UrunKategori ||--o{ tbl_Urunler : "kategori"
    tbl_AltUrunKategori ||--o{ tbl_Urunler : "alt kategori"
    tbl_Urunler ||--o{ tbl_Zimmetliler : "zimmetlenir"
    tbl_Calisanlar ||--o{ tbl_Zimmetliler : "zimmet alır"
    tbl_Urunler ||--o{ tbl_Servisler : "servise gider"
    tbl_Calisanlar |o--o{ tbl_Servisler : "gönderen"
    tbl_AltUrunKategori ||--o{ tbl_Servisler : "kategori"
    tbl_Urunler {
        int barkod PK
        nvarchar Ad
        datetime GarantiBas
        datetime GarantiSon
        bit Silindi
    }
    tbl_Zimmetliler {
        int id PK
        datetime Baslangic
        datetime Bitis
    }
    tbl_Servisler {
        int id PK
        datetime serviseGelisTarihi
        int servisTutari
        bit garantiliMi
    }
    tbl_Calisanlar {
        int cid PK
        nvarchar cAdSoyad
        nvarchar cTur
    }
```

## Kurulum

**Gereksinimler:** Windows, Visual Studio 2017+, .NET Framework 4.5.1, SQL Server (Express yeterli), Word aktarımı için Microsoft Office

1. Repoyu klonlayın: `git clone https://github.com/MertAkg/Csharp-LinqToSql_DemirbasTakip.git`
2. Veritabanını oluşturun (iki yoldan biri):
   - **Boş veritabanı:** `database/schema.sql` dosyasını SSMS'te çalıştırın.
   - **Örnek verili:** `database/DemirbasTakip_MSSQL_Yedek.rar` arşivini açın, içindeki `DemirbasTakip` yedeğini SSMS'te *Restore Database* ile geri yükleyin.
3. `DemirbasTakip/App.config` içindeki bağlantı cümlesi varsayılan olarak yerel sunucuya (`Data Source=.`) Windows kimlik doğrulamasıyla bağlanır. Farklı bir sunucu kullanıyorsanız burayı güncelleyin.
4. `DemirbasTakip.sln` dosyasını Visual Studio ile açıp çalıştırın.
5. Test kullanıcısı: TC `44444444444`, şifre `1234`

## Bilinen Kısıtlar

Bu proje 2021'de öğrenme amaçlı geliştirildi. Bugün yeniden yazılsaydı şunlar farklı yapılırdı:

- Şifreler veritabanında düz metin tutuluyor; hash'lenerek (ör. PBKDF2/bcrypt) saklanmalı.
- İş mantığı form kodlarının içinde; ayrı bir servis / repository katmanı test edilebilirliği artırır.
- LINQ to SQL yerine Entity Framework Core ve WinForms yerine daha güncel bir arayüz teknolojisi tercih edilebilir.
- Word aktarımı Office Interop'a bağımlı; Office kurulu olmayan makinede çalışmaz (OpenXML ile çözülebilir).

## Geliştirici

**Mert Akgündüz** · [LinkedIn](https://www.linkedin.com/in/mert-akg%C3%BCnd%C3%BCz-350b02149/) · [GitHub](https://github.com/MertAkg)
