<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- Ключ для группировки по городу -->
  <xsl:key name="by-city" match="item" use="@city"/>

  <!-- Ключ для группировки по городу + организации (составной ключ) -->
  <xsl:key name="by-city-org" match="item" use="concat(@city, '###', @org)"/>

  <xsl:template match="/">
    <html>
      <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
        <title>Города</title>
      </head>
      <body>
        <h1>Города и компании</h1>
        <ul>
          <!-- Перебираем уникальные города через ключ (метод Мюнхиана) -->
          <xsl:for-each select="orgs/item[generate-id() = generate-id(key('by-city', @city)[1])]">
            <xsl:sort select="@city"/>
            <xsl:variable name="currentCity" select="@city"/>

            <li>
              <h3><xsl:value-of select="$currentCity"/></h3>
              <p>Всего товаров: <xsl:value-of select="count(key('by-city', $currentCity))"/></p>

              <!-- Перебираем уникальные организации внутри города -->
              <xsl:for-each select="key('by-city', $currentCity)[generate-id() = generate-id(key('by-city-org', concat(@city, '###', @org))[1])]">
                <xsl:sort select="@org"/>
                <xsl:variable name="currentOrg" select="@org"/>

                <ul>
                  <li>
                    <h4><xsl:value-of select="$currentOrg"/></h4>
                    <p>Всего товаров: <xsl:value-of select="count(key('by-city-org', concat($currentCity, '###', $currentOrg)))"/></p>

                    <!-- Перебираем товары организации в данном городе -->
                    <ul>
                      <xsl:for-each select="key('by-city-org', concat($currentCity, '###', $currentOrg))">
                        <xsl:sort select="@title"/>
                        <li><xsl:value-of select="@title"/></li>
                      </xsl:for-each>
                    </ul>
                  </li>
                </ul>

              </xsl:for-each>
            </li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
