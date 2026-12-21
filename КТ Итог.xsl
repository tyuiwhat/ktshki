<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="xml" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <items>
            <xsl:for-each select="//li">
                <item id="{@data-id}">
                    <xsl:attribute name="parentid">
                        <xsl:choose>
                            <xsl:when test="../../@data-id">
                                <xsl:value-of select="../../@data-id"/>
                            </xsl:when>
                            <xsl:otherwise>0</xsl:otherwise>
                        </xsl:choose>
                    </xsl:attribute>
                    <xsl:attribute name="author">
                        <xsl:value-of select="b"/>
                    </xsl:attribute>
                    <xsl:value-of select="span"/>
                </item>
            </xsl:for-each>
        </items>
    </xsl:template>

</xsl:stylesheet>
