# Asset Tracking System (Demirbaş Takip)

🇬🇧 **English** · 🇹🇷 [Türkçe](README.tr.md)

A C# WinForms desktop application for tracking an organization's fixed assets (devices, equipment, etc.) from registration through repair. It manages which employee each item is assigned to, warranty periods, and service records and history from a single panel.

![C#](https://img.shields.io/badge/C%23-239120?logo=csharp&logoColor=white)
![.NET Framework](https://img.shields.io/badge/.NET%20Framework-4.5.1-512BD4)
![MSSQL](https://img.shields.io/badge/MSSQL-CC2927?logo=microsoftsqlserver&logoColor=white)
![LINQ to SQL](https://img.shields.io/badge/ORM-LINQ%20to%20SQL-blue)

> The user interface and database are in Turkish.

## Features

- **Asset management:** Barcode-based item registration, category / subcategory assignment, entry date, and warranty start and end dates
- **Assignment tracking:** Assign an item to an employee, return it, and list available and assigned items separately
- **Service workflow:** Send an item for repair and record service duration, cost, and warranty coverage, with full service history
- **History and reporting:** Per-employee item history, a search panel, and export of lists to a Word document
- **Soft delete:** Records are never physically deleted and can be restored from the "Deleted items" screen
- **User login:** Sign in with national ID number and password; new user registration

## Screenshots

<!-- Add screenshots to the docs/ folder and uncomment the lines below -->
<!-- ![Login screen](docs/giris.png) -->
<!-- ![Main panel](docs/ana-panel.png) -->
<!-- ![Assignment screen](docs/zimmet.png) -->

## Architecture

```
WinForms (MDI main panel + child forms)
        │
        ▼
LINQ to SQL DataContext (DemirbasDB.dbml)
        │
        ▼
Microsoft SQL Server (DemirbasTakip database)
```

| Folder / File | Contents |
|---|---|
| `DemirbasTakip/` | Application source code |
| `DemirbasTakip/Eklemeler/` | Forms for adding items, categories, employees and users; assignment and service forms |
| `DemirbasTakip/DemirbasDB.dbml` | LINQ to SQL data model |
| `DemirbasTakip/WordeDonustur.cs` | Exports DataGridView data to a Word table |
| `database/schema.sql` | SQL script that creates the database from scratch |
| `database/DemirbasTakip_MSSQL_Yedek.rar` | Database backup (.bak) with sample data |

## Data Model

| Table | Meaning |
|---|---|
| `tbl_Urunler` | Assets (items) |
| `tbl_UrunKategori` / `tbl_AltUrunKategori` | Categories / subcategories |
| `tbl_Calisanlar` | Employees |
| `tbl_Zimmetliler` | Asset assignments |
| `tbl_Servisler` | Service (repair) records |
| `tbl_Kullanicilar` | Application users |

```mermaid
erDiagram
    tbl_UrunKategori ||--o{ tbl_Urunler : "category"
    tbl_AltUrunKategori ||--o{ tbl_Urunler : "subcategory"
    tbl_Urunler ||--o{ tbl_Zimmetliler : "is assigned"
    tbl_Calisanlar ||--o{ tbl_Zimmetliler : "receives"
    tbl_Urunler ||--o{ tbl_Servisler : "sent to service"
    tbl_Calisanlar |o--o{ tbl_Servisler : "sent by"
    tbl_AltUrunKategori ||--o{ tbl_Servisler : "category"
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

## Setup

**Requirements:** Windows, Visual Studio 2017+, .NET Framework 4.5.1, SQL Server (Express is enough), Microsoft Office for Word export

1. Clone the repository: `git clone https://github.com/MertAkg/Csharp-LinqToSql_DemirbasTakip.git`
2. Create the database (either option):
   - **Empty database:** Run `database/schema.sql` in SSMS.
   - **With sample data:** Extract `database/DemirbasTakip_MSSQL_Yedek.rar` and restore the `DemirbasTakip` backup in SSMS via *Restore Database*.
3. The connection string in `DemirbasTakip/App.config` connects to the local server (`Data Source=.`) with Windows authentication by default. Update it if you use a different server.
4. Open `DemirbasTakip.sln` in Visual Studio and run it.
5. Test user: ID `44444444444`, password `1234`

## Known Limitations

This project was built in 2021 as a learning project. If it were rewritten today:

- Passwords are stored in plain text; they should be hashed (e.g. PBKDF2/bcrypt).
- Business logic lives inside the form code; a separate service / repository layer would improve testability.
- Entity Framework Core instead of LINQ to SQL, and a more current UI technology instead of WinForms, would be better choices.
- Word export depends on Office Interop and doesn't work on machines without Office (OpenXML would solve this).

## Developer

**Mert Akgündüz** · [LinkedIn](https://www.linkedin.com/in/mert-akg%C3%BCnd%C3%BCz-350b02149/) · [GitHub](https://github.com/MertAkg)
