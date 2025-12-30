# Tech Context

## Technology Stack
- **Language**: Java 17
- **Framework**: Spring Boot 3.4.12
- **Build Tool**: Maven
- **Database**: MySQL 8.0+
- **Frontend**: JSP, JSTL 3.0, Bootstrap 5 (via Webjars/CDN), SiteMesh 3.2.1
- **Security**: Spring Security 6, JWT (0.11.5)
- **Utilities**: Lombok, MapStruct (1.6.3), Commons IO, Commons Lang3.

## External Services
- **Email**: SMTP (Gmail) - `spring-boot-starter-mail`
- **Payment**: VNPAY Gateway (Sandbox)
- **API Documentation**: SpringDoc OpenAPI (Swagger UI)

## Development Environment
- **IDE**: Trae / IntelliJ IDEA / Eclipse
- **OS**: Windows (Development), Linux (Production target)
- **Local Server**: Tomcat Embed (Spring Boot default)
- **Scripts**: `run.ps1` (Windows PowerShell wrapper), `run.py` (Python automation logic).

## Configuration
- `application.properties`: Chứa cấu hình DB, Mail, VNPAY, File Upload.
- **Security**: `SecurityConfig.java` cấu hình phân quyền theo URL và Role.

## Dependencies Key
- `spring-boot-starter-data-jpa`
- `spring-boot-starter-web`
- `spring-boot-starter-security`
- `spring-boot-starter-mail`
- `mysql-connector-j`
- `sitemesh`
