<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nom Complet</th>
                    <th>Parti Politique</th>
                    <th>Email</th>
                </tr>
            </thead>
            <tbody>
                <xsl:for-each select="//depute">
                    <tr>
                        <xsl:if test="contains(.//parti, 'Pastef')">
                            <xsl:attribute name="style">background-color: rgba(252, 209, 22, 0.3); color: #333; font-weight: 500;</xsl:attribute>
                        </xsl:if>
                        
                        <td><strong><xsl:value-of select="@id"/></strong></td>
                        <td><xsl:value-of select=".//nom_complet"/></td>
                        <td><xsl:value-of select=".//parti"/></td>
                        <td><xsl:value-of select=".//email"/></td>
                    </tr>
                </xsl:for-each>
            </tbody>
        </table>
    </xsl:template>
</xsl:stylesheet>