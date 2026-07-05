# InternSphere — Internship & Online Examination Management System

An integrated Java EE (Jakarta EE) web application running on Tomcat 11.0.21, utilizing a MySQL database backend. InternSphere manages companies, internship opportunities, student applications, automatic exam assignments, proctored examinations (with tab-switch detection), manual evaluations, and audit logs.

## 🚀 Features

- **Authentication & Security:** Multi-role access control (Admin & Student) with session tracking to prevent duplicate sessions.
- **Admin Dashboard:** Real-time stats, registration statistics, cheating/tab-switch notifications, exam scores, and report generation.
- **Internship Management:** Add/edit companies, define eligibility criteria, list internships, and review applications.
- **Online Exams:** Create exams (MCQ and subjective questions), assign them dynamically to eligible applicants, and record scores.
- **Student Portal:** Browse eligible internships, apply with dynamic status updates, take online exams in a full-screen/proctored view, and check results.
- **Robust System Audits:** Auto-logged operations for system audit trails.

---

## 🛠️ Prerequisites

Make sure you have the following installed on your machine:
1. **Java Development Kit (JDK 17 or higher)**
2. **Apache Tomcat 11.x** (e.g., version `11.0.21`)
3. **MySQL Server 8.x** or higher

---

## ⚙️ Project Setup & Database Configuration

### 1. Database Setup
1. Open your MySQL client and run the database initialization script:
   ```sql
   SOURCE sql/schema.sql;
   ```
   *This creates the database `internsphere` and initializes the tables with schema and seed data.*

### 2. Configure Database Credentials
Open [`src/com/internsphere/util/DBUtil.java`](file:///Users/rishabhpatil/Desltop/PROJECT/ADV%20Java%20LCA%202%20project/src/com/internsphere/util/DBUtil.java) and modify the database URL, user, and password to match your local MySQL configuration:
```java
private static final String URL = "jdbc:mysql://localhost:3306/internsphere?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
private static final String USER = "root";
private static final String PASSWORD = "your_mysql_password";
```

---

## 📦 How to Build and Deploy

You can use the provided build script [`build.sh`](file:///Users/rishabhpatil/Desltop/PROJECT/ADV%20Java%20LCA%202%20project/build.sh) to compile, package, and deploy the application to Tomcat automatically.

### 1. Update the configuration paths in [`build.sh`](file:///Users/rishabhpatil/Desltop/PROJECT/ADV%20Java%20LCA%202%20project/build.sh):
```bash
TOMCAT_HOME="/path/to/your/apache-tomcat-11.x"
PROJECT_DIR="/path/to/this/project"
```

### 2. Make the script executable and run it:
```bash
chmod +x build.sh
./build.sh
```

Alternatively, to build manually:
1. Clean the build directory.
2. Compile Java source files into `build/WEB-INF/classes` using the Tomcat servlet-api and JDBC driver in the classpath.
3. Copy all contents of the `web/` directory into the `build/` directory.
4. Stop Tomcat, copy the packaged WAR or build directory to Tomcat's `webapps/` folder, and restart the Tomcat server.

---

## 🔑 Default Login Credentials

Use the following credentials to access the application after deployment:

### Administrator Access
- **Email:** `admin@internsphere.io`
- **Password:** `admin123`

### Student Access
- **Email:** `elena@university.edu`
- **Password:** `student123`
- **Email:** `david@university.edu`
- **Password:** `student123`

---

## 📂 Project Structure

```
├── sql/
│   ├── schema.sql           # Database schema & sample seed data
│   └── upgrade_v2.sql       # Schema enhancements (Audit logs, session tracking, etc.)
├── src/
│   └── com/internsphere/
│       ├── controller/      # Servlets handling request-response
│       ├── dao/             # Data Access Objects (JDBC logic)
│       ├── filter/          # Authentication & Authorization filters
│       ├── model/           # POJO Model classes
│       └── util/            # Utilities (DB connection, Lifecycle Listeners)
├── web/
│   ├── WEB-INF/             # Configuration & Library jars
│   ├── css/                 # CSS stylesheets (Bloodmoon theme & responsive grids)
│   ├── js/                  # JavaScript frontend validation/handling
│   ├── jsp/                 # JSP templates (Admin & Student directories)
│   └── index.jsp            # Homepage / Entry point redirect
└── build.sh                 # Auto-compilation & deployment script
```
