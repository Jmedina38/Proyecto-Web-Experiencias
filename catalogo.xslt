<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" indent="yes" encoding="UTF-8" />
    
    <xsl:template match="/">
        <div class="catalog-grid">
            <xsl:for-each select="estudiantes/estudiante">
                <div class="student-card">
                    <div class="card-image">
                        <xsl:choose>
                            <xsl:when test="foto_url != ''">
                                <img src="{foto_url}" alt="Foto de {nombre}" />
                            </xsl:when>
                            <xsl:otherwise>
                                <div style="width: 100%; height: 300px; background-color: var(--border-color); display: flex; align-items: center; justify-content: center; color: var(--text-secondary);">
                                    Sin foto
                                </div>
                            </xsl:otherwise>
                        </xsl:choose>
                    </div>
                    <div class="card-content">
                        <h3 class="student-name"><xsl:value-of select="nombre"/></h3>
                        <p class="student-career"><xsl:value-of select="carrera"/></p>
                        <div class="story-wrapper">
                            <p class="student-story"><xsl:value-of select="historia"/></p>
                            <button type="button" class="toggle-story" aria-expanded="false">Ver más</button>
                        </div>
                    </div>
                </div>
            </xsl:for-each>
        </div>
    </xsl:template>
</xsl:stylesheet>
