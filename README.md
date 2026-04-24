# TransferMG – Frontend JSP

## Structure des fichiers à placer dans `webapp/`

```
webapp/
├── css/
│   └── style.css           ← CSS global (thème dark fintech)
├── pages/
│   ├── clients.jsp         ← CRUD Clients + recherche LIKE
│   ├── taux.jsp            ← CRUD Taux de change
│   ├── frais.jsp           ← CRUD Frais d'envoi
│   ├── envois.jsp          ← CRUD Envois + recherche par date
│   ├── releve.jsp          ← Relevé mensuel + bouton PDF
│   └── recette.jsp         ← Recette totale de l'opérateur
├── nav.jsp                 ← Fragment sidebar (inclus dans toutes les pages)
└── dashboard.jsp           ← Tableau de bord principal
```

## Servlets attendus (côté Java)

| Servlet            | URL pattern         | Paramètre `action`                    |
|--------------------|---------------------|---------------------------------------|
| ClientServlet      | /ClientServlet      | create, update, delete, search        |
| TauxServlet        | /TauxServlet        | create, update, delete                |
| FraisServlet       | /FraisServlet       | create, update, delete                |
| EnvoiServlet       | /EnvoiServlet       | create, delete, searchDate            |
| ReleveServlet      | /ReleveServlet      | afficher, pdf                         |
| RecetteServlet     | /RecetteServlet     | (GET auto), periode                   |

## Attributs request attendus (mis par les Servlets)

### Clients
- `request.setAttribute("clients", List<Client>)`
- `request.setAttribute("success", "message")`
- `request.setAttribute("error", "message")`

### Taux
- `request.setAttribute("taux", List<Taux>)`

### Frais
- `request.setAttribute("frais", List<FraisEnvoi>)`

### Envois
- `request.setAttribute("envois", List<Envoyer>)`
- `request.setAttribute("totalEnvois", int)`

### Relevé
- `request.setAttribute("client", Client)`
- `request.setAttribute("operations", List<Envoyer>)`
- `request.setAttribute("totalDebit", double)`
- `request.setAttribute("nombreOps", int)`
- `request.setAttribute("moisLabel", "Avril")`
- `request.setAttribute("annee", "2024")`

### Recette
- `request.setAttribute("recetteTotal", double)`
- `request.setAttribute("nbOperations", int)`
- `request.setAttribute("fraisMoyen", double)`
- `request.setAttribute("recettePeriode", double)` (si filtre période)
- `request.setAttribute("recetteDetail", List<Envoyer>)`

## Génération PDF (Relevé)
Le bouton "Télécharger PDF" appelle :
`/ReleveServlet?action=pdf&numtel=XXX&mois=4&annee=2024`

Votre servlet doit utiliser **iText** ou **OpenPDF** pour générer le PDF
et l'envoyer avec :
```java
response.setContentType("application/pdf");
response.setHeader("Content-Disposition", "attachment; filename=releve_" + numtel + ".pdf");
```

## Notification email (Envoi)
À déclencher dans `EnvoiServlet` action `create` après succès :
- Envoyer un mail à `envoyeur.mail` : "Vous avez envoyé X€"
- Envoyer un mail à `recepteur.mail` : "Vous avez reçu Y Ariary"
- Utiliser **JavaMail API** (jakarta.mail)

## Activation des JSTL
Décommentez les blocs `<c:forEach>` après avoir ajouté dans `web.xml` :
```xml
<dependency>
    <groupId>jakarta.servlet.jsp.jstl</groupId>
    <artifactId>jakarta.servlet.jsp.jstl-api</artifactId>
</dependency>
```
Et ajouter en haut de chaque JSP :
```jsp
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
```
