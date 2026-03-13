# 📚 UNTEC – Biblioteca Digital

Sistema de Gestión de Biblioteca Digital desarrollado con **Jakarta EE 10 / Java 17**, desplegable en **Apache Tomcat 11**.

---

## 🛠️ Stack Tecnológico

| Capa | Tecnología |
|---|---|
| Backend | Java 17, Jakarta EE (Servlets 6.0) |
| Frontend | JSP, JSTL 3.0, HTML5, CSS3 |
| Persistencia | JDBC puro, Patrón DAO |
| Base de datos | MariaDB |
| Servidor | Apache Tomcat 11.0.x |
| Construcción | Maven 3.9+ |

---

## 📂 Estructura del Proyecto

```
untec-biblioteca/
├── pom.xml
├── README.md
└── src/
    └── main/
        ├── java/cl/untec/biblioteca/
        │   ├── controller/          # Servlets (controladores)
        │   │   ├── IndexServlet.java
        │   │   ├── AuthServlet.java
        │   │   ├── RegisterServlet.java
        │   │   ├── LibroServlet.java
        │   │   ├── PrestamoServlet.java
        │   │   ├── CatalogoServlet.java
        │   │   └── MisPrestamosServlet.java
        │   ├── dao/                 # Capa de acceso a datos
        │   │   ├── LibroDAO.java
        │   │   ├── PrestamoDAO.java
        │   │   └── UsuarioDAO.java
        │   ├── model/               # Entidades / POJOs
        │   │   ├── Libro.java
        │   │   ├── Prestamo.java
        │   │   └── Usuario.java
        │   └── util/
        │       ├── AppContextListener.java
        │       └── DBConnection.java
        ├── resources/
        │   └── schema.sql           # Script DDL + datos de prueba
        └── webapp/
            ├── css/style.css
            ├── index.jsp            # Redireccionador raíz
            └── WEB-INF/
                ├── web.xml
                └── views/
                    ├── index.jsp    # Portal / Login
                    ├── register.jsp
                    ├── admin/
                    │   ├── catalogo.jsp
                    │   ├── prestar-form.jsp
                    │   └── prestamos.jsp
                    ├── user/
                    │   ├── catalogo.jsp
                    │   └── mis-prestamos.jsp
                    └── error/
                        ├── 403.jsp
                        ├── 404.jsp
                        └── 500.jsp
```

---

## ⚙️ Requisitos Previos

- Java JDK 17+
- Apache Maven 3.9+
- Apache Tomcat 11.0.x
- MariaDB 10.6+

---

## 🗄️ Configuración de Base de Datos

### 1. Crear la base de datos

```sql
-- Conéctate a MariaDB como root:
mysql -u root -p

-- Ejecuta el script:
SOURCE /ruta/al/proyecto/src/main/resources/schema.sql;
```

O directamente:

```bash
mysql -u root -p < src/main/resources/schema.sql
```

### 2. Credenciales de la BD

Edita el archivo `src/main/webapp/WEB-INF/web.xml` y ajusta los parámetros:

```xml
<context-param>
    <param-name>db.url</param-name>
    <param-value>jdbc:mariadb://localhost:3306/biblioteca_untec?useUnicode=true&characterEncoding=UTF-8</param-value>
</context-param>
<context-param>
    <param-name>db.user</param-name>
    <param-value>TU_USUARIO</param-value>
</context-param>
<context-param>
    <param-name>db.password</param-name>
    <param-value>TU_CONTRASEÑA</param-value>
</context-param>
```

---

## 🔨 Compilar y Generar el WAR

```bash
# Desde la raíz del proyecto (donde está pom.xml):
mvn clean package

# El archivo WAR se genera en:
# target/untec-biblioteca.war
```

---

## 🚀 Despliegue en Tomcat

### Opción A – Tomcat Manager (recomendado)

1. Inicia Tomcat
2. Abre: `http://localhost:8080/manager/html`
3. En la sección **"WAR file to deploy"**, selecciona `target/untec-biblioteca.war`
4. Haz clic en **Deploy**
5. Accede a: `http://localhost:8080/untec-biblioteca/`

### Opción B – Copia manual

```bash
# Copia el WAR a la carpeta webapps de Tomcat:
cp target/untec-biblioteca.war $CATALINA_HOME/webapps/

# Tomcat desplegará automáticamente al detectar el archivo.
```

### Configurar Tomcat Manager

Edita `$CATALINA_HOME/conf/tomcat-users.xml`:

```xml
<role rolename="manager-gui"/>
<role rolename="manager-script"/>
<user username="admin" password="admin123"
      roles="manager-gui,manager-script"/>
```

Reinicia Tomcat después de editar.

---

## 👤 Cuentas de Prueba

| Rol | Email | Contraseña |
|---|---|---|
| Administrador | admin@untec.cl | admin123 |
| Usuario | usuario@untec.cl | admin123 |

---

## 🖥️ Funcionalidades

### Vista Administrador
- ✅ Login con credenciales de admin
- ✅ Catálogo completo con búsqueda por título/autor/género
- ✅ Agregar nuevo libro (título, autor, género)
- ✅ Editar libro existente
- ✅ Eliminar libro del catálogo
- ✅ Prestar libro a un usuario registrado
- ✅ Ver todos los préstamos activos e histórico
- ✅ Registrar devolución (libro vuelve a estado DISPONIBLE)

### Vista Usuario
- ✅ Login con credenciales de usuario
- ✅ Ver catálogo con estado de cada libro
- ✅ Solicitar préstamo de libro disponible
- ✅ Ver historial personal de préstamos
- ✅ Estado por préstamo: "En posesión" o "Devuelto"
- ✅ Cerrar sesión

---

## 🔒 Seguridad

- Contraseñas almacenadas con hash BCrypt
- Sesiones invalidadas al cerrar sesión
- Timeout de sesión: 30 minutos
- Cookies con flag HttpOnly
- Validación de rol en cada Servlet

---

## 📋 Rutas de la Aplicación

| Ruta | Descripción |
|---|---|
| `/` | Portal de inicio / Login |
| `/register` | Registro de nuevo usuario |
| `/auth/login` (POST) | Autenticación |
| `/auth/logout` | Cerrar sesión |
| `/admin/libros` | Catálogo admin |
| `/admin/libros/prestar?id=X` | Form de préstamo |
| `/admin/prestamos` | Gestión de préstamos |
| `/usuario/catalogo` | Catálogo usuario |
| `/usuario/mis-prestamos` | Historial personal |
