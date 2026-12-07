# TP — Opérateur Télécom : XML, DTD et XSLT

## 1. Présentation du projet

Ce travail pratique porte sur la manipulation et la transformation de documents XML à travers l'exemple d'un opérateur de télécommunications.

Un opérateur Télécom transmet périodiquement à l'Agence Nationale de Réglementation des Télécommunications (ANRT) un document XML contenant les informations relatives à ses clients.

Chaque client possède un ou plusieurs abonnements, et chaque abonnement est associé à plusieurs factures.

L'objectif de ce travail est de modéliser ces données à l'aide de XML, de définir leur structure avec une DTD, puis d'utiliser une feuille de style XSLT pour transformer le document XML en une page HTML présentant les abonnements de chaque client ainsi que le montant total de leurs factures.

## 2. Objectifs du TP

Les principaux objectifs de ce travail sont :

- Étudier la structure hiérarchique d'un document XML.
- Représenter l'organisation des éléments du document sous forme d'arborescence.
- Créer une DTD externe pour définir la structure du document XML.
- Associer le document XML à sa DTD.
- Créer un document XML contenant les clients, leurs abonnements et leurs factures.
- Développer une feuille de style XSLT pour transformer les données XML en une page HTML.
- Calculer et afficher le montant total des factures pour chaque abonnement.

## 3. Modélisation des données

Le document XML représente trois abonnements répartis entre deux clients.

Les données utilisées sont celles de l'exemple « Opérateur Télécom » présenté dans le sujet du TP.

| **Client** | **Code** | **Numéro d'abonnement** | **Type** | **Date d'abonnement** |
|---|---:|---:|---|---|
| hassouni | 1 | 123 | GSM | 2006-1-11 |
| hassouni | 1 | 2345 | FIXE | 2006-12-1 |
| abbassi | 2 | 7543 | GSM | 2006-12-1 |

Chaque abonnement contient les factures correspondantes, avec leur numéro, leur date, leur montant et leur état de règlement.

## 4. Représentation de l'arborescence XML

La structure hiérarchique du document est organisée autour de l'élément racine `operateur`.

Chaque élément `client` contient ses abonnements, et chaque élément `abonnement` contient les factures correspondantes.

La représentation suivante illustre cette organisation :

```mermaid
flowchart TD
    O["operateur"]

    O --> C1["client<br/>code = 1<br/>nom = hassouni"]
    O --> C2["client<br/>code = 2<br/>nom = abbassi"]

    C1 --> A1["abonnement<br/>num = 123<br/>type = GSM"]
    C1 --> A2["abonnement<br/>num = 2345<br/>type = FIXE"]

    C2 --> A3["abonnement<br/>num = 7543<br/>type = GSM"]

    A1 --> F1["facture 432<br/>350.44"]
    A1 --> F2["facture 5342<br/>450"]
    A1 --> F3["facture 5362<br/>800.54"]

    A2 --> F4["facture 5643<br/>299"]
    A2 --> F5["facture 6432<br/>555"]

    A3 --> F6["facture 7658<br/>350.44"]
    A3 --> F7["facture 7846<br/>770"]
```

## 5. DTD et structure du document XML

Une DTD externe a été définie dans le fichier `operateur.dtd`.

Elle décrit l'organisation des éléments du document :

- `operateur` : élément racine contenant les clients.
- `client` : élément représentant un client.
- `abonnement` : élément représentant un abonnement.
- `facture` : élément représentant une facture.

La DTD précise également les attributs associés à chaque élément, notamment les identifiants, les numéros, les dates, les montants et les états de règlement.

Le document `operateur.xml` fait référence à cette DTD externe grâce à la déclaration suivante :

```xml
<!DOCTYPE operateur SYSTEM "operateur.dtd">
```

Cette association permet de définir les règles structurelles auxquelles le document XML doit se conformer.

## 6. Création du document XML

Le fichier `operateur.xml` contient les données de deux clients :

- **hassouni**, possédant deux abonnements : GSM et FIXE.
- **abbassi**, possédant un abonnement de type GSM.

Chaque abonnement contient les factures correspondantes avec leurs montants et leurs états de règlement.

Les informations sont organisées selon la hiérarchie définie par la DTD.

## 7. Transformation XSLT vers HTML

Le fichier `operateur.xsl` contient les règles de transformation permettant de convertir les données du document XML en une page HTML.

La transformation repose notamment sur les instructions suivantes :

- `xsl:for-each` : parcourir les clients et leurs abonnements.
- `xsl:value-of` : extraire et afficher les valeurs des éléments et de leurs attributs.
- `sum()` : calculer le montant total des factures associées à chaque abonnement.

La transformation génère une page HTML présentant, pour chaque client, un tableau contenant :

- Le numéro de l'abonnement.
- Le type d'abonnement.
- La date d'abonnement.
- Le montant total des factures correspondantes.

Le fichier obtenu après transformation est `op1.html`.

## 8. Résultat de la transformation HTML

Le résultat HTML présente les informations des deux clients dans des tableaux distincts.

Les montants totaux calculés pour chaque abonnement sont les suivants :

| **Client** | **Numéro d'abonnement** | **Type** | **Montant total des factures** |
|---|---:|---|---:|
| hassouni | 123 | GSM | 1600.98 |
| hassouni | 2345 | FIXE | 854 |
| abbassi | 7543 | GSM | 1120.44 |

### Aperçu du résultat HTML

La capture suivante présente le résultat obtenu après la transformation du document XML à l'aide de la feuille de style XSLT.

![Résultat de la transformation XML vers HTML](captures/resultat-html.png)

Le fichier HTML généré est disponible ici : [Consulter op1.html](op1.html).

## 9. Organisation des fichiers

| **Fichier** | **Description** |
|---|---|
| `operateur.dtd` | Définition de la structure et des attributs du document XML. |
| `operateur.xml` | Document XML contenant les clients, leurs abonnements et leurs factures. |
| `operateur.xsl` | Feuille de style XSLT permettant de transformer le document XML en HTML. |
| `op1.html` | Résultat de la transformation XML vers HTML. |
| `captures/resultat-html.png` | Capture d'écran illustrant le résultat HTML obtenu. |
| `README.md` | Documentation générale du projet. |

## 10. Outils et technologies utilisés

- **Oxygen XML Editor** : création et modification des documents XML, DTD et XSLT.
- **XML** : structuration des données de l'opérateur Télécom.
- **DTD** : définition de la structure du document XML.
- **XSLT 2.0** : transformation du document XML.
- **HTML** : présentation des données transformées.
- **CSS** : mise en forme de la page HTML.
- **Visual Studio Code** : gestion des fichiers du projet et de sa documentation.
- **Git et GitHub** : versionnage et hébergement du projet.

## 11. Conclusion

Ce travail pratique a permis de mettre en application plusieurs technologies fondamentales du traitement des données structurées.

À travers l'exemple d'un opérateur Télécom, le projet illustre la définition d'une structure XML avec une DTD, l'organisation des données dans un document XML et leur transformation avec XSLT vers une page HTML.

La page générée permet de présenter les abonnements de chaque client ainsi que le montant total des factures associées à chaque abonnement.
