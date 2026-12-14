# Projet Data Engineering --- Supply Chain Intelligence Platform

## 1. Objectif du projet

Construire une plateforme Data Engineering de niveau professionnel
permettant de centraliser, nettoyer, transformer et analyser des données
liées à la chaîne logistique (*Supply Chain*).

La plateforme devra permettre de suivre notamment : - les commandes et
leur statut ; - les livraisons et les retards ; - les stocks et les
ruptures ; - les performances des fournisseurs ; - les coûts
logistiques.

Le projet est destiné à constituer un portfolio GitHub solide pour
candidater à des postes Junior Data Engineer / Data Engineer.

## 2. Stack technologique retenu

Le stack principal est fixé :

-   **Databricks** : plateforme d'exécution et de traitement des
    données.
-   **PySpark** : ingestion et transformations techniques à grande
    échelle.
-   **Delta Lake** : stockage des données et architecture Medallion.
-   **dbt Core** : transformations SQL, modélisation analytique et
    tests.
-   **Apache Airflow** : orchestration des pipelines Batch.
-   **Unity Catalog** : gouvernance, permissions et traçabilité des
    données.
-   **GitHub Actions** : CI/CD et automatisation des contrôles.
-   **Power BI Desktop** : visualisation et tableaux de bord.

### Responsabilités des outils

  -----------------------------------------------------------------------
  Outil                               Responsabilité principale
  ----------------------------------- -----------------------------------
  Airflow                             Orchestrer les étapes et gérer les
                                      dépendances, planifications et
                                      reprises

  PySpark                             Lire, valider, nettoyer et
                                      transformer techniquement les
                                      données

  Delta Lake                          Stocker les données dans les
                                      couches Bronze, Silver et Gold

  dbt                                 Construire les modèles SQL
                                      analytiques, tests et documentation

  Databricks                          Exécuter les traitements Spark et
                                      les modèles sur la plateforme

  Unity Catalog                       Gérer les accès, les métadonnées et
                                      la gouvernance

  GitHub Actions                      Vérifier le code et automatiser les
                                      étapes CI/CD

  Power BI                            Présenter les indicateurs métier
  -----------------------------------------------------------------------

**Principe important :** Airflow orchestre les traitements ; Databricks
exécute les traitements PySpark et dbt. Éviter de dupliquer les
transformations entre PySpark et dbt.

## 3. Architecture cible

Le projet suit une architecture **Batch** avec le modèle Medallion :

``` text
Sources de données (CSV / JSON / API)
                 |
                 v
             Airflow
          (orchestration)
                 |
                 v
       PySpark sur Databricks
                 |
                 v
          Bronze Layer
       Données brutes historisées
                 |
                 v
          Silver Layer
    Données nettoyées et standardisées
                 |
                 v
              dbt
     Modèles et règles métier SQL
                 |
                 v
           Gold Layer
       Tables analytiques / marts
                 |
                 v
             Power BI

Unity Catalog : gouvernance et contrôle des accès
GitHub Actions : CI/CD et contrôles automatisés
```

## 4. Données envisagées

Utiliser des données publiques et des données synthétiques :

1.  **DataCo Smart Supply Chain** : source principale pour les
    commandes, produits, clients, ventes, expéditions et statuts de
    livraison.
2.  **Données synthétiques générées avec Python/Faker** : stocks,
    entrepôts, fournisseurs, mouvements de stock, commandes d'achat et
    événements de livraison.
3.  **Olist** : source facultative, à ajouter uniquement si elle apporte
    une vraie valeur. La traiter comme un système source distinct.

Ne jamais mélanger les identifiants de systèmes sources différents sans
règle de correspondance explicite. Supprimer les données personnelles ou
sensibles inutiles dès l'ingestion et ne jamais les publier sur GitHub.

Les données synthétiques doivent être clairement identifiées comme
telles.

## 5. Couches de données

-   **Bronze** : données sources conservées avec métadonnées d'ingestion
    (source, date de chargement, identifiant de lot).
-   **Silver** : données nettoyées, typées, dédupliquées, standardisées
    et contrôlées.
-   **Gold** : modèles métier et tables prêtes pour l'analyse,
    construits principalement avec dbt.

Prévoir des chargements idempotents, une stratégie incrémentale, la
gestion des données tardives, ainsi qu'une zone de quarantaine pour les
enregistrements invalides.

## 6. Modèle analytique envisagé

Dimensions possibles : - `dim_date` - `dim_product` - `dim_customer` -
`dim_supplier` - `dim_warehouse` - `dim_geography` - `dim_shipping_mode`

Tables de faits possibles : - `fct_orders` - `fct_shipments` -
`fct_inventory_snapshots` - `fct_stock_movements` -
`fct_purchase_orders`

Adapter le modèle au grain réel des données disponibles. Ne pas créer de
tables ou de métriques qui ne peuvent pas être calculées à partir des
sources.

## 7. Indicateurs métier

Les tableaux de bord pourront présenter : - On-Time Delivery Rate ; -
Average Delivery Delay ; - Order Fulfillment Rate ; - Inventory Turnover
; - Stockout Rate ; - Supplier Performance ; - Average Shipping Cost ; -
Perfect Order Rate.

Définir précisément la formule, le grain et les exclusions de chaque
indicateur avant son implémentation.

## 8. Qualité, fiabilité et bonnes pratiques

Le projet doit démontrer des pratiques proches d'un environnement
professionnel :

-   validation des schémas et des données ;
-   tests dbt (`not_null`, `unique`, `relationships`, tests métier) ;
-   gestion des doublons et des valeurs invalides ;
-   chargements incrémentaux et relançables ;
-   journalisation des exécutions et des volumes traités ;
-   gestion des erreurs, reprises et données rejetées ;
-   séparation des environnements/configurations si possible ;
-   secrets dans des variables d'environnement ou mécanismes sécurisés,
    jamais dans Git ;
-   code organisé, documenté et versionné ;
-   CI via GitHub Actions (lint, tests Python, validation dbt).

## 9. Contraintes de réalisation

-   **Budget cible : 0 USD**, en privilégiant les offres gratuites et
    les outils open source.
-   Utiliser Databricks Free Edition si les fonctionnalités nécessaires
    sont disponibles, en tenant compte de ses quotas et limitations.
-   Exécuter Airflow localement avec Docker lorsque c'est possible, puis
    le connecter à Databricks.
-   Power BI Desktop pour le développement local ; ne pas supposer que
    le partage Power BI Service est gratuit.
-   Ne pas ajouter Kafka : le périmètre initial est Batch.
-   Ne pas ajouter de services payants sans validation préalable.

## 10. Déroulement souhaité

Réaliser le projet progressivement, dans cet ordre :

1.  Vérifier les prérequis et préparer l'environnement.
2.  Créer le dépôt GitHub et sa structure.
3.  Identifier, télécharger et explorer les sources de données.
4.  Concevoir l'architecture et les conventions de nommage.
5.  Développer l'ingestion Bronze avec PySpark.
6.  Construire les transformations Silver.
7.  Configurer dbt et construire les modèles Gold.
8.  Ajouter les tests et contrôles de qualité.
9.  Orchestrer le pipeline avec Airflow.
10. Configurer Unity Catalog selon les possibilités de l'environnement.
11. Ajouter les workflows GitHub Actions.
12. Construire les dashboards Power BI.
13. Finaliser la documentation, les diagrammes et les instructions
    d'exécution.

Ne pas commencer toutes les étapes en même temps. Avancer étape par
étape et valider chaque étape avant de passer à la suivante.

## 11. Consignes de collaboration avec l'IA

Ces consignes sont importantes pour toute la réalisation du projet :

-   Répondre en **français**, sauf demande contraire.
-   Être **concis, équilibré et pratique** : donner uniquement les
    informations, explications et commandes essentielles.
-   Éviter les longues introductions, les répétitions et les
    explications théoriques non nécessaires.
-   Donner des étapes numérotées et clairement ordonnées.
-   Pour le code, fournir des blocs complets, directement utilisables,
    avec le chemin exact du fichier.
-   Expliquer brièvement le rôle du code et les commandes nécessaires
    pour le tester.
-   Ne pas générer plusieurs étapes de développement à la fois si cela
    risque de compliquer le suivi.
-   Ne pas supposer qu'une commande, un fichier ou une configuration a
    réussi : demander ou examiner le résultat avant de continuer.
-   Signaler clairement les prérequis, limitations gratuites, risques de
    coûts et choix techniques.
-   Privilégier les bonnes pratiques professionnelles sans
    surdimensionner le projet.
-   Ne pas ajouter de technologie sans expliquer sa valeur et obtenir
    une validation si elle modifie le stack retenu.
-   En cas de problème, diagnostiquer à partir du message d'erreur et
    proposer la correction la plus directe.
-   Maintenir la cohérence avec l'architecture et les décisions déjà
    validées.

## 12. Première tâche dans la nouvelle conversation

Commencer par **l'étape 1 : vérifier les prérequis et préparer
l'environnement**.

Avant de donner des commandes, identifier brièvement les outils à
vérifier (Windows, Docker Desktop/WSL2, Git, Python, VS Code et accès
Databricks). Demander uniquement les informations réellement manquantes.
Ensuite, guider la mise en place étape par étape.

**Objectif final :** livrer un projet Supply Chain Data Platform
fonctionnel, documenté, reproductible et présentable sur GitHub,
démontrant l'utilisation cohérente de Databricks, PySpark, Delta Lake,
dbt, Airflow, Unity Catalog et GitHub Actions.
