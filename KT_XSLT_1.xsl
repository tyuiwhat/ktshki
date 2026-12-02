<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:key name="byTeacher" match="course/teachers/teacher" use="."/>
    <xsl:key name="byTopic" match="course/topics/topic" use="."/>

    <xsl:param name="teacher" select="'Борисов И.О.'"/>
    <xsl:param name="topic1" select="'XML'"/>
    <xsl:param name="topic2" select="'XSLT'"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Наши курсы</title>
            </head>
            <body>
                <h1>Наши курсы</h1>

                <h3>Курсы, которые читает <xsl:value-of select="$teacher"/></h3>
                <ul>
                    <xsl:for-each select="key('byTeacher', $teacher)/../..">
                        <li><xsl:value-of select="name"/></li>
                    </xsl:for-each>
                </ul>

                <h3>Курсы, которые используют <xsl:value-of select="$topic1"/></h3>
                <ul>
                    <xsl:for-each select="key('byTopic', $topic1)/../..">
                        <li><xsl:value-of select="name"/></li>
                    </xsl:for-each>
                </ul>

                <h3>Курсы, которые читает <xsl:value-of select="$teacher"/> и которые используют <xsl:value-of select="$topic2"/></h3>
                <ul>
                    <xsl:for-each select="(key('byTeacher', $teacher)/../..)[topics/topic = $topic2]">
                        <li><xsl:value-of select="name"/></li>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
