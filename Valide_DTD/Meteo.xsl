<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
    <xsl:template match="/">
        <svg xmlns="http://www.w3.org/2000/svg" width="100%" height="2000px">

            <text stroke="black" stroke-width="1" font-size="30" x="250" y="50"> Date: 2006-01-01 </text>
            <line x1="50" y1="50" x2="50" y2="500" stroke="black" stroke-width="3"/>
            <line x1="50" y1="500" x2="1500" y2="500" stroke="black" stroke-width="3"/>

            <xsl:for-each select="/meteo/mesure[@date = '2006-01-01']/ville">
                <xsl:variable name="Increment" select="position() * 150"/>
                <text stroke-width="1" stroke="blue" font-size="25" x="{$Increment}" y="530">
                    <xsl:value-of select="@nom"/>
                </text>

                <xsl:variable name="Temp" select="@temperature * 10"/>
                <rect width="50" height="{$Temp}" x="{$Increment}" y="{490-$Temp}" fill="red">
                    <animate attributeName="y" dur="4s" from="490" values="490;{490-$Temp};490"
                        repeatCount="indefinite"/>
                    <animate attributeName="height" dur="4s" values="0;{$Temp};0"
                        repeatCount="indefinite"/>
                </rect>
                <text stroke="black" stroke-width="1" font-size="20" x="{$Increment+15}"
                    y="{480-$Temp}">
                    <xsl:value-of select="@temperature"/>
                    <animate attributeName="y" dur="4s" from="480" values="480;{480-$Temp};480"
                        repeatCount="indefinite"/>
                </text>
            </xsl:for-each>

            <text stroke="black" stroke-width="1" font-size="30" x="250" y="950"> Date: 2006-01-02 </text>
            <line x1="50" y1="950" x2="50" y2="1400" stroke="black" stroke-width="3"/>
            <line x1="50" y1="1400" x2="1500" y2="1400" stroke="black" stroke-width="3"/>

            <xsl:for-each select="/meteo/mesure[@date = '2006-01-02']/ville">
                <xsl:variable name="Increment" select="position() * 150"/>
                <text stroke-width="1" stroke="blue" font-size="25" x="{$Increment}" y="1425">
                    <xsl:value-of select="@nom"/>
                </text>

                <xsl:variable name="Temp" select="@temperature * 10"/>
                <rect width="50" height="{$Temp}" x="{$Increment}" y="{1390-$Temp}" fill="red">
                    <animate attributeName="y" dur="4s" from="1390" values="1390;{1390-$Temp};1390"
                        repeatCount="indefinite"/>
                    <animate attributeName="height" dur="4s" values="0;{$Temp};0"
                        repeatCount="indefinite"/>
                </rect>
                <text stroke="black" stroke-width="1" font-size="20" x="{$Increment+15}"
                    y="{1380-$Temp}">
                    <xsl:value-of select="@temperature"/>
                    <animate attributeName="y" dur="4s" from="1380" values="1380;{1380-$Temp};1380"
                        repeatCount="indefinite"/>
                </text>
            </xsl:for-each>

        </svg>
    </xsl:template>
</xsl:stylesheet>
