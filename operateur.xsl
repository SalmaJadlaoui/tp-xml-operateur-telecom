<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="2.0">

    <xsl:output
        method="html"
        encoding="UTF-8"
        indent="yes"/>


    <xsl:template match="/">

        <html lang="fr">

            <head>

                <meta charset="UTF-8"/>

                <meta name="viewport"
                      content="width=device-width, initial-scale=1.0"/>

                <title>Opérateur Télécom - Liste des abonnements</title>

                <style>

                    * {
                        box-sizing: border-box;
                    }

                    body {
                        margin: 0;
                        padding: 40px 20px;
                        background-color: #f3f6fa;
                        color: #243447;
                        font-family: Arial, Helvetica, sans-serif;
                        line-height: 1.6;
                    }

                    .page {
                        max-width: 1050px;
                        margin: 0 auto;
                    }

                    .page-header {
                        margin-bottom: 32px;
                        padding-bottom: 22px;
                        border-bottom: 3px solid #2878a8;
                    }

                    .eyebrow {
                        margin: 0 0 8px;
                        color: #2878a8;
                        font-size: 12px;
                        font-weight: bold;
                        letter-spacing: 2px;
                        text-transform: uppercase;
                    }

                    h1 {
                        margin: 0;
                        color: #173653;
                        font-size: 32px;
                    }

                    .subtitle {
                        margin: 8px 0 0;
                        color: #637386;
                        font-size: 15px;
                    }

                    .client-card {
                        margin-bottom: 28px;
                        padding: 25px;
                        background-color: #ffffff;
                        border: 1px solid #dce5ee;
                        border-radius: 10px;
                        box-shadow: 0 4px 15px rgba(23, 54, 83, 0.06);
                    }

                    .client-header {
                        display: flex;
                        align-items: center;
                        justify-content: space-between;
                        gap: 15px;
                        margin-bottom: 20px;
                    }

                    .client-label {
                        margin: 0 0 4px;
                        color: #2878a8;
                        font-size: 11px;
                        font-weight: bold;
                        letter-spacing: 1.5px;
                    }

                    h2 {
                        margin: 0;
                        color: #173653;
                        font-size: 21px;
                    }

                    .client-code {
                        padding: 6px 12px;
                        color: #173653;
                        background-color: #eaf2f8;
                        border-radius: 20px;
                        font-size: 13px;
                        font-weight: bold;
                        white-space: nowrap;
                    }

                    .table-wrap {
                        overflow-x: auto;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        border: 1px solid #d5dee8;
                    }

                    thead {
                        color: #ffffff;
                        background-color: #173653;
                    }

                    th {
                        padding: 14px 12px;
                        text-align: left;
                        font-size: 13px;
                        font-weight: bold;
                    }

                    td {
                        padding: 13px 12px;
                        border-bottom: 1px solid #e3e9ef;
                        font-size: 14px;
                    }

                    tbody tr:nth-child(even) {
                        background-color: #f5f8fb;
                    }

                    tbody tr:hover {
                        background-color: #eaf2f8;
                    }

                    .amount {
                        color: #173653;
                        font-weight: bold;
                        text-align: right;
                    }

                    .page-footer {
                        margin-top: 35px;
                        padding-top: 18px;
                        border-top: 1px solid #dce5ee;
                        color: #718096;
                        text-align: center;
                        font-size: 12px;
                    }

                    @media (max-width: 650px) {

                        body {
                            padding: 20px 10px;
                        }

                        .client-card {
                            padding: 15px;
                        }

                        .client-header {
                            align-items: flex-start;
                            flex-direction: column;
                        }

                        h1 {
                            font-size: 25px;
                        }

                    }

                </style>

            </head>


            <body>

                <main class="page">

                    <header class="page-header">

                        <p class="eyebrow">
                            Rapport de gestion
                        </p>

                        <h1>Opérateur Télécom</h1>

                        <p class="subtitle">
                            Liste des clients, de leurs abonnements
                            et du montant total de leurs factures.
                        </p>

                    </header>


                    <xsl:for-each select="/operateur/client">

                        <section class="client-card">

                            <div class="client-header">

                                <div>

                                    <p class="client-label">
                                        FICHE CLIENT
                                    </p>

                                    <h2>
                                        Nom du client :
                                        <xsl:value-of select="@nom"/>
                                    </h2>

                                </div>

                                <span class="client-code">
                                    Code :
                                    <xsl:value-of select="@code"/>
                                </span>

                            </div>


                            <div class="table-wrap">

                                <table>

                                    <thead>

                                        <tr>

                                            <th>Num abonnement</th>

                                            <th>Type</th>

                                            <th>Date abonnement</th>

                                            <th>Montant total des factures</th>

                                        </tr>

                                    </thead>


                                    <tbody>

                                        <xsl:for-each select="abonnement">

                                            <tr>

                                                <td>
                                                    <xsl:value-of select="@num"/>
                                                </td>

                                                <td>
                                                    <xsl:value-of select="@type"/>
                                                </td>

                                                <td>
                                                    <xsl:value-of select="@dateAb"/>
                                                </td>

                                                <td class="amount">
                                                    <xsl:value-of
                                                        select="format-number(sum(facture/@montant), '0.##')"/>
                                                </td>

                                            </tr>

                                        </xsl:for-each>

                                    </tbody>

                                </table>

                            </div>

                        </section>

                    </xsl:for-each>


                    <footer class="page-footer">

                        TP XML — DTD, XML et XSLT
                        <br/>
                        Rapport généré automatiquement à partir du fichier operateur.xml.

                    </footer>

                </main>

            </body>

        </html>

    </xsl:template>

</xsl:stylesheet>