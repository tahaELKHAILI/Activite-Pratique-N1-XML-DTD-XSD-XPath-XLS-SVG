<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version = "2.0">
        <xsl:template match="/">
            <svg xmlns="http://www.w3.org/2000/svg" width ="100%" height="100%">
                
                <text stroke="black" stroke-width="1" font-size="30"
                    x = "250" y = "50">
                    Date: 2006-01-01
                </text>
                <line x1="50" y1="50" x2 ="50" y2="500" stroke="black" stroke-width="3"></line>
                <line x1 ="50" y1 ="500" x2 ="1500" y2 ="500" stroke="black" stroke-width="3"></line>
               
                <xsl:for-each select="/meteo/mesure[@date = '2006-01-01']/ville">
                    <xsl:variable name="Increment" select="position()*150"/>
                    <text stroke-width="1" stroke="blue" font-size="25"
                        x = "{$Increment}" y ="530" >
                        <xsl:value-of select="@nom"/>
                    </text>
                    
                    <xsl:variable name="Temp" select="@temperature*10"/>
                    <rect width="50" height="{$Temp}" x="{$Increment}" y="{490-$Temp}" fill="red">
                        <animate attributeName="y" dur="4s" from ="490" values="490;{490-$Temp};490" repeatCount="indefinite"></animate>
                        <animate attributeName="height" dur="4s" values="0;{$Temp};0" repeatCount="indefinite"></animate>
                    </rect>
                    <text stroke="black" stroke-width="1" font-size="20" 
                        x = "{$Increment+15}" y ="{480-$Temp}"> <xsl:value-of select="@temperature"/>
                        <animate attributeName="y" dur="4s" from ="480" values="480;{480-$Temp};480" repeatCount="indefinite"></animate>
                    </text>
                </xsl:for-each>
            </svg>
        </xsl:template>
</xsl:stylesheet>

