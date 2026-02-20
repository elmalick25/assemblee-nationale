<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xlink="http://www.w3.org/1999/xlink">
    
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Informations générales</title>
                
                <style>
                    body {
                    font-family: "Segoe UI", Arial, sans-serif;
                    margin: 0;
                    background: #f2f4f7;
                    }
                    
                    header {
                    background: linear-gradient(135deg, #00853f, #fcd116, #ce1126);
                    color: white;
                    padding: 25px;
                    text-align: center;
                    }
                    
                    .container {
                    max-width: 900px;
                    margin: 40px auto;
                    background: white;
                    padding: 30px;
                    border-radius: 12px;
                    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
                    }
                    
                    .infos {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 20px;
                    margin-bottom: 30px;
                    }
                    
                    .box {
                    background: #f9fafb;
                    padding: 15px;
                    border-left: 5px solid #00853f;
                    border-radius: 6px;
                    }
                    
                    .box h3 {
                    margin: 0 0 6px;
                    color: #333;
                    }
                    
                    .description {
                    margin-bottom: 30px;
                    line-height: 1.7;
                    color: #444;
                    }
                    
                    .documents ul {
                    list-style: none;
                    padding: 0;
                    }
                    
                    .documents li {
                    margin-bottom: 12px;
                    }
                    
                    .documents a {
                    text-decoration: none;
                    color: white;
                    background: #00853f;
                    padding: 12px 18px;
                    border-radius: 8px;
                    display: inline-block;
                    }
                    
                    .documents a:hover {
                    background: #006b32;
                    }
                    
                    footer {
                    margin-top: 40px;
                    text-align: center;
                    font-size: 14px;
                    color: #666;
                    }
                </style>
            </head>
            
            <body>
                
                <header>
                    <h1>Assemblée nationale</h1>
                    <p>République du Sénégal</p>
                </header>
                
                <div class="container">
                    
                    <!-- Infos générales -->
                    <div class="infos">
                        <div class="box">
                            <h3>Pays</h3>
                            <p><xsl:value-of select="informations_generales/pays"/></p>
                        </div>
                        
                        <div class="box">
                            <h3>Législature</h3>
                            <p><xsl:value-of select="informations_generales/legislature"/></p>
                        </div>
                        
                        <div class="box">
                            <h3>Début de la législature</h3>
                            <p><xsl:value-of select="informations_generales/annee_debut_legis"/></p>
                        </div>
                        
                        <div class="box">
                            <h3>Siège</h3>
                            <p><xsl:value-of select="informations_generales/siege"/></p>
                        </div>
                    </div>
                    
                    <!-- Description -->
                    <div class="description">
                        <h2>Description</h2>
                        <p>
                            <xsl:value-of select="informations_generales/description"/>
                        </p>
                    </div>
                    
                    <!-- Liens -->
                    <div class="documents">
                        <h2>📂 Documents officiels</h2>
                        <ul>
                            <xsl:for-each select="informations_generales/documents/document">
                                <li>
                                    <a href="{@xlink:href}" target="_blank">
                                        <xsl:value-of select="."/>
                                    </a>
                                </li>
                            </xsl:for-each>
                        </ul>
                    </div>
                    
                </div>
                
                <footer>
                    <p>Page générée automatiquement avec XML &amp; XSLT</p>
                </footer>
                
            </body>
        </html>
    </xsl:template>
    
</xsl:stylesheet>
