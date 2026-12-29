<?xml version="1.0" encoding="utf-8"?>
<!-- Renders the RSS feed as a readable page when opened in a browser. -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="utf-8" />
  <xsl:template match="/rss/channel">
    <html lang="en">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title><xsl:value-of select="title" /> · RSS</title>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link href="https://fonts.googleapis.com/css2?family=Newsreader:ital,opsz,wght@0,6..72,300..700;1,6..72,300..700&amp;family=JetBrains+Mono:wght@400;500&amp;display=swap" rel="stylesheet" />
        <link rel="stylesheet" href="/styles.css" />
      </head>
      <body>
        <div class="container">
          <header class="masthead">
            <a href="/" class="site-name">Alex Oh</a>
            <nav class="site-nav"><a href="/blog/">Writing</a><a href="/projects/">Projects</a></nav>
          </header>
          <main>
            <h1 class="page-title">RSS feed</h1>
            <p class="deck">This is the feed for new posts. To subscribe, copy this page's URL into a feed reader such as NetNewsWire, Feedly or Inoreader.</p>
            <section class="section">
              <h2 class="section-head">Posts in this feed</h2>
              <div class="rows">
                <xsl:for-each select="item">
                  <article class="row">
                    <div>
                      <a class="row-title" href="{link}"><xsl:value-of select="title" /></a>
                      <p class="row-sub"><xsl:value-of select="description" /></p>
                    </div>
                    <span class="row-date"><xsl:value-of select="substring(pubDate, 9, 8)" /></span>
                  </article>
                </xsl:for-each>
              </div>
            </section>
          </main>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
