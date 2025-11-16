<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">
    <xsl:template match="/">
        <html>
            <head>
                <title>Weather Report</title>
            </head>
            <body>
                <h1 style="text-align: center">Rapport méteo</h1>
                <xsl:for-each select="meteo/mesure">
                    <h3>Date: <xsl:value-of select="@date"/></h3>
                    
                    <table border="1" width="70%" cellpadding="5" style="text-align: center">
                        <tr>
                            <th>Nom de ville</th>
                            <th>Temperature</th>
                        </tr>
                        <xsl:for-each select="ville">
                            <tr>
                                <td><xsl:value-of select="@nom"/></td>
                                <td><xsl:value-of select="@temperature"/></td>
                            </tr>
                        </xsl:for-each>
                    </table>
                    
                </xsl:for-each>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>