# ASP.NET Web Forms User Login & Directory

![.NET Framework](https://img.shields.io/badge/.NET%20Framework-4.7.2-512BD4?logo=dotnet&logoColor=white)
![ASP.NET Web Forms](https://img.shields.io/badge/ASP.NET-Web%20Forms-512BD4)
![C#](https://img.shields.io/badge/C%23-239120?logo=csharp&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-LocalDB-CC2927?logo=microsoftsqlserver&logoColor=white)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A small **ASP.NET Web Forms** site protected by **Forms authentication**. Users sign in on a `Login` control. The pages in the `Admin` folder are only open to signed-in users: a **user list** in a `GridView` that can be filtered with a `DropDownList`, and a **user details** page with a `DetailsView` showing the user's name and role.

> 🎓 Lab exam for **CIT-216: Web Authoring and Design 2**. The task was to fix the errors in an existing program and test it, without changing its idea.

---

## 📸 Screenshots

| Login | Failed login |
|:---:|:---:|
| <img src="docs/screenshots/01-login.png" width="400"> | <img src="docs/screenshots/02-login-failed.png" width="400"> |
| **User list** | **Filtered by user name** |
| <img src="docs/screenshots/03-user-list.png" width="400"> | <img src="docs/screenshots/04-filtered.png" width="400"> |
| **User details** | |
| <img src="docs/screenshots/05-user-details.png" width="400"> | |

---

## ✨ Features

- **Login** (`Login.aspx`): an ASP.NET `Login` control checks the user name and password against the database with a parameterized query
- **Protected Admin folder**: `Admin/Web.config` denies anonymous users, so they are sent to the login page and returned afterwards (`ReturnUrl`)
- **User list** (`Admin/UserList.aspx`)
  - A `GridView` with each user's ID and name
  - A `DropDownList` of user names filters the grid; **Please Select a User Name** shows everyone again
  - A **View Details** link on each row (`UserDetails.aspx?UserId=…`)
  - "Signed in as …" (`LoginName`) and **Logout** (`LoginStatus`)
- **User details** (`Admin/UserDetails.aspx`): a `DetailsView` with the user name and role, read from the `UserId` query string, with "User not found." for an unknown ID
- **No database setup**: the database file ships in `App_Data` and opens through SQL Server LocalDB

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| ASP.NET Web Forms (.NET Framework 4.7.2) | Pages, login controls and postbacks |
| Forms authentication | Sign-in cookie and the protected `Admin` folder |
| C# | Code-behind |
| `SqlDataSource` + `GridView` / `DetailsView` | Listing, filtering and showing users |
| SQL Server LocalDB | Database (`App_Data\UsersDB.mdf`) |
| IIS Express | Local web server |

---

## 📂 Project Structure

```
.
├── LabExamActivity2.sln
├── docs/screenshots/              # README images
└── LabExamActivity2/
    ├── Login.aspx(.cs)            # Login control and authentication
    ├── Admin/
    │   ├── Web.config             # <deny users="?" />: signed-in users only
    │   ├── UserList.aspx(.cs)     # GridView + DropDownList filter
    │   └── UserDetails.aspx(.cs)  # DetailsView (UserName, Role)
    ├── *.designer.cs              # Control declarations for the code-behind
    ├── App_Data/
    │   ├── UsersDB.mdf            # Database (Users table + 4 demo users)
    │   └── UsersDB_log.ldf
    ├── UsersDB.sql                # Script to rebuild the database by hand
    └── Web.config                 # Connection string and Forms authentication
```

---

## ⚙️ How It Works

### Database

```sql
CREATE TABLE Users (
    UserId       INT IDENTITY(1001, 1000) PRIMARY KEY,
    UserName     VARCHAR(100) NOT NULL,
    UserPassword VARCHAR(100) NOT NULL,
    Role         VARCHAR(100) NULL
);
```

> In the exam, the database file and the table were named after the student. In this public copy they were renamed to `UsersDB.mdf` and `Users`. The columns and data are the same.

### Forms authentication

```xml
<authentication mode="Forms">
  <forms defaultUrl="~/Admin/UserList.aspx" loginUrl="~/Login.aspx" timeout="30" ... />
</authentication>
```

`Admin/Web.config` adds `<deny users="?" />`, so only signed-in users can open the Admin pages.

### Filtering the grid

The grid's `SqlDataSource` reads the dropdown directly. An empty value (the **Please Select** item) returns every user:

```xml
<asp:SqlDataSource ID="SqlDataSource2" runat="server"
    SelectCommand="SELECT [UserId], [UserName] FROM [Users]
                   WHERE (@UserName = '' OR [UserName] = @UserName) ORDER BY [UserName]">
    <SelectParameters>
        <asp:ControlParameter Name="UserName" ControlID="DropDownList1" PropertyName="SelectedValue"
            ConvertEmptyStringToNull="False" DefaultValue="" />
    </SelectParameters>
</asp:SqlDataSource>
```

---

## 🚀 Getting Started

### Requirements

- Windows with **Visual Studio 2026** and the **ASP.NET and web development** workload
  (this includes IIS Express, .NET Framework 4.7.2 and SQL Server LocalDB)

### Run

1. Clone the repository:
   ```bash
   git clone https://github.com/Gakbo/ASPNET-WebForms-User-Login-Directory.git
   ```
2. Open `LabExamActivity2.sln` in Visual Studio.
3. Press **F5**. Visual Studio restores the NuGet packages, builds the site and opens the login page.

> **Older Visual Studio:** `UsersDB.mdf` was made with SQL Server 2025 LocalDB, which comes with Visual Studio 2026. Older LocalDB versions can't open it. In that case delete the two files in `App_Data`, create a new `UsersDB.mdf` there (**Add → New Item → SQL Server Database**) and run `UsersDB.sql` on it.

### Demo accounts

These come from the exam's sample data and are not real accounts:

| User name | Password | Role |
|---|---|---|
| `Ahmed` | `Dcc@12345` | Staff |
| `Mohammed` | `Moh$3456` | Staff |
| `Sameer` | `hgT#5678` | Student |
| `Turki` | `Kfupm@09877` | Instructor |

---

## 🔧 What Was Fixed

- **Login page setting**: `loginUrl` pointed at `~/ ` instead of `~/Login.aspx`, so signed-out users weren't sent to the login page
- **Session timeout** was 1 minute. It is now 30 minutes
- The site's root address now opens `Login.aspx`
- **Dropdown filter**: choosing a name changed the dropdown's own data source, so the dropdown was rebound and emptied and the grid never filtered. The grid now has its own `SqlDataSource` filtered by the dropdown
- The dropdown had no **Please Select** item, so its `RequiredFieldValidator` could never fail and the first user couldn't be chosen
- Added **Signed in as … | Logout**, a **Back to user list** link, and messages for an empty grid and an unknown user ID
- Removed an unused field from `Login.aspx.cs`
- Renamed the database file and table (see the note under [Database](#database))

---

## ✅ Testing

**10 test cases** were run in the browser with IIS Express and LocalDB. All of them passed:

| # | Test | Expected | Result |
|---|---|---|:---:|
| 1 | Open `/Admin/UserList.aspx` while signed out | Sent to `Login.aspx?ReturnUrl=…` | ✅ |
| 2 | Log in with a wrong password | "Your login attempt was not successful." | ✅ |
| 3 | Log in as `Ahmed` | User list with all 4 users and "Signed in as Ahmed" | ✅ |
| 4 | Pick **Sameer** in the dropdown | Only Sameer in the grid; the dropdown keeps every name | ✅ |
| 5 | Pick **Please Select a User Name** | All 4 users again | ✅ |
| 6 | Click **View Details** | User name and role in the DetailsView | ✅ |
| 7 | Open `UserDetails.aspx?UserId=999` | "User not found." | ✅ |
| 8 | Click **Back to user list** | Returns to the list | ✅ |
| 9 | Click **Logout**, then open an Admin page | Back on the login page | ✅ |
| 10 | Build with MSBuild, Debug | 0 errors and 0 warnings | ✅ |

---

## 🔮 Possible Improvements

- Store hashed passwords instead of plain text
- Use roles (`Role` column) to limit what Staff, Students and Instructors can see
- Add a role column and paging to the user list

---

## 📚 Course Information

| | |
|---|---|
| **Course** | CIT-216: Web Authoring and Design 2 |
| **Author** | [Gakbo](https://github.com/Gakbo) |

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
