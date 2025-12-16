# Projet SimpleCash - Application bancaire

## ✅ Projet réparé et fonctionnel avec Java 21

### Prérequis
- ✅ Java 21 (OpenJDK) - **INSTALLÉ**
- Maven (via wrapper inclus)

### Compilation et démarrage

Pour compiler et démarrer l'application :

```bash
./compile-and-run.sh
```

Le script va :
1. Vérifier que Java 21 est installé
2. Compiler le projet
3. Démarrer l'application Spring Boot

### Accès à l'application

Une fois démarrée, l'application est accessible sur :

- **Application** : http://localhost:8080
- **Swagger UI** (Documentation API) : http://localhost:8080/swagger-ui/index.html
- **Console H2** (Base de données) : http://localhost:8080/h2-console
  - JDBC URL: `jdbc:h2:mem:testdb`
  - Username: `sa`
  - Password: *(laisser vide)*

### Endpoints API disponibles

#### Comptes (`/api/accounts`)
- `GET /api/accounts` - Lister tous les comptes
- `GET /api/accounts/{id}` - Récupérer un compte
- `POST /api/accounts` - Créer un compte
- `PUT /api/accounts/{id}` - Mettre à jour un compte
- `DELETE /api/accounts/{id}` - Supprimer un compte
- `POST /api/accounts/{id}/credit` - Créditer un compte
- `POST /api/accounts/{id}/debit` - Débiter un compte
- `POST /api/accounts/transfer` - Virement entre comptes

#### Clients (`/api/clients`)
- `GET /api/clients` - Lister tous les clients
- `GET /api/clients/{id}` - Récupérer un client
- `POST /api/clients` - Créer un client
- `PUT /api/clients/{id}` - Mettre à jour un client
- `DELETE /api/clients/{id}` - Supprimer un client

#### Conseillers (`/api/workers`)
- `GET /api/workers` - Lister tous les conseillers
- `GET /api/workers/{id}` - Récupérer un conseiller
- `POST /api/workers` - Créer un conseiller
- `PUT /api/workers/{id}` - Mettre à jour un conseiller
- `DELETE /api/workers/{id}` - Supprimer un conseiller

#### Audit (`/api/audit`)
- `GET /api/audit/accounts` - Rapport d'audit des comptes

### Technologies utilisées

- **Java 21**
- **Spring Boot 3.5.8**
- **Spring Data JPA**
- **Spring AOP** (pour l'audit des transferts)
- **H2 Database** (en mémoire)
- **Lombok**
- **SpringDoc OpenAPI** (Swagger)

### Logs d'audit

Les transferts sont automatiquement audités et enregistrés dans :
```
logs/transfer-audit.log
```

### Structure du projet

```
src/main/java/com/example/projet_skpeermahomed_nazif/
├── ProjetSkPeermahomedNazifApplication.java
├── aop/                    # Aspects (audit)
├── config/                 # Configuration (OpenAPI)
├── controller/             # Contrôleurs REST
├── dto/                    # DTOs (Data Transfer Objects)
├── entity/                 # Entités JPA
├── exception/              # Gestion des exceptions
├── repository/             # Repositories JPA
└── service/                # Services métier
```

### Notes importantes

✅ **Java 21 est maintenant correctement configuré**
✅ **Le projet compile avec succès**
✅ **Tous les endpoints REST fonctionnent**

Pour toute question, consultez la documentation Swagger à http://localhost:8080/swagger-ui/index.html

