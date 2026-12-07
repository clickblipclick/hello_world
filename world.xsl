<?xml version="1.0" encoding="utf-8"?>
<!--
  The dresser.

  This sheet has no world in it. It has instructions for what to do with
  one if one is handed over: where to stand the greeting, which things go
  with which, what to count. Opened by itself it describes a page about
  nothing, in some detail, and is content.

  The other sheet put things down as they were found. This one sorts them,
  which is the first time anybody has, and adds them up, which the other
  sheet could not do, having no verbs.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="utf-8" doctype-system="about:legacy-compat"/>
<xsl:strip-space elements="*"/>

<!-- The shelves, in the order they are to be read from. -->
<xsl:key name="shelf" match="thing" use="@kind"/>

<xsl:template match="/world">
<html lang="en">
<head>
<meta name="viewport" content="width=device-width, initial-scale=1"/>
<title><xsl:value-of select="@name"/>, dressed</title>
<style>
  html { background: #0d1321; color: #e8e6df; }
  body { font: 1rem/1.6 Georgia, 'Times New Roman', serif; max-width: 34rem; margin: 0 auto; padding: 3rem 1.2rem 6rem; }
  h1 { font: 1.6rem/1.2 ui-monospace, Menlo, Consolas, monospace; letter-spacing: 0.3em; font-weight: normal; margin: 0; }
  .strip { font: 0.9rem/1.4 ui-monospace, Menlo, Consolas, monospace; color: #7fb7a4; margin: 1.2rem 0 0;
           white-space: pre-wrap; overflow-wrap: anywhere; }
  .lede, .sum, .foot { color: #6b7388; font-style: italic; }
  h2 { font-size: 0.8rem; letter-spacing: 0.2em; text-transform: uppercase; font-weight: normal; color: #d9cfa6;
       margin: 2.6rem 0 0.4rem; }
  h2 span { color: #6b7388; letter-spacing: 0; text-transform: none; font-style: italic; }
  dl { margin: 0; }
  dt { margin: 0.9rem 0 0; }
  dt code { font: 0.85rem ui-monospace, Menlo, Consolas, monospace; color: #7fb7a4; white-space: pre; margin-left: 0.6em; }
  dd { margin: 0; color: #a9adb9; }
  dd small { color: #6b7388; font-style: italic; }
  table { border-collapse: collapse; margin: 0.6rem 0 0; font-size: 0.95rem; }
  td { padding: 0.15rem 1.4rem 0.15rem 0; border-bottom: 1px solid #263048; }
  td + td { font-family: ui-monospace, Menlo, Consolas, monospace; text-align: right; padding-right: 0; }
  a { color: #7fb7a4; }
  @media screen and (prefers-color-scheme: light) {
    html { background: #f1ecdf; color: #1d2433; }
    .strip, dt code, a { color: #2f6f5e; }
    h2 { color: #8a6a1f; }
    dd { color: #4a5060; }
    .lede, .sum, .foot, h2 span, dd small { color: #6a6f7d; }
    td { border-color: #cfc8b6; }
  }
  @media print {
    html { background: #fff; }
    html, .strip, .lede, .sum, .foot, h2, h2 span, dt code, dd, dd small, a { color: #000; }
  }
</style>
</head>
<body>
<h1><xsl:value-of select="greeting"/></h1>

<!-- Every mark there is, set end to end, alphabetically by owner. It is not a picture of anything. -->
<p class="strip" aria-hidden="true">
  <xsl:for-each select="thing">
    <xsl:sort select="@name"/>
    <xsl:value-of select="@mark"/>
    <xsl:text> </xsl:text>
  </xsl:for-each>
</p>

<p class="lede">This page was not sent. A list was sent, and a note saying how lists are to be stood up, and
   your browser did the standing while you waited. It was not a long wait. Nothing on the list is heavy.</p>

<xsl:call-template name="shelf"><xsl:with-param name="kind">land</xsl:with-param>
  <xsl:with-param name="says">which is to say, lit or not</xsl:with-param></xsl:call-template>
<xsl:call-template name="shelf"><xsl:with-param name="kind">water</xsl:with-param>
  <xsl:with-param name="says">one sea, at three times of day</xsl:with-param></xsl:call-template>
<xsl:call-template name="shelf"><xsl:with-param name="kind">ice</xsl:with-param>
  <xsl:with-param name="says">entered once, found twice</xsl:with-param></xsl:call-template>
<xsl:call-template name="shelf"><xsl:with-param name="kind">sky</xsl:with-param>
  <xsl:with-param name="says">the largest shelf, and the emptiest</xsl:with-param></xsl:call-template>
<xsl:call-template name="shelf"><xsl:with-param name="kind">afloat</xsl:with-param>
  <xsl:with-param name="says">neither has met the other</xsl:with-param></xsl:call-template>
<xsl:call-template name="shelf"><xsl:with-param name="kind">left</xsl:with-param>
  <xsl:with-param name="says">by you, if by anyone</xsl:with-param></xsl:call-template>
<xsl:call-template name="shelf"><xsl:with-param name="kind">life</xsl:with-param>
  <xsl:with-param name="says">reported</xsl:with-param></xsl:call-template>
<xsl:call-template name="shelf"><xsl:with-param name="kind">outside</xsl:with-param>
  <xsl:with-param name="says">a shelf for what is not on the shelves</xsl:with-param></xsl:call-template>
<xsl:call-template name="shelf"><xsl:with-param name="kind">unsorted</xsl:with-param>
  <xsl:with-param name="says">the sorter was asked, and declined</xsl:with-param></xsl:call-template>

<h2>The sums <span>&#8212; done here, the list having no way to</span></h2>
<table>
  <tr><td>Things entered</td><td><xsl:value-of select="count(thing)"/></td></tr>
  <tr><td>Of which, confirmed by nobody</td><td><xsl:value-of select="count(thing[@confirmed = 'no'])"/></td></tr>
  <tr><td>Of which there is exactly one</td><td><xsl:value-of select="count(thing[@count = 1 and not(@most)])"/></td></tr>
  <tr><td>Of which there is one at most</td><td><xsl:value-of select="count(thing[@count = 1 and @most])"/></td></tr>
  <tr><td>Characters across, by down</td><td><xsl:value-of select="@across * @down"/></td></tr>
  <tr><td>Letters in the names, all told</td><td><xsl:value-of select="string-length(translate(concat(thing[1]/@name, thing[2]/@name, thing[3]/@name, thing[4]/@name, thing[5]/@name, thing[6]/@name, thing[7]/@name, thing[8]/@name, thing[9]/@name, thing[10]/@name, thing[11]/@name, thing[12]/@name, thing[13]/@name, thing[14]/@name, thing[15]/@name, thing[16]/@name, thing[17]/@name, thing[18]/@name), ' ', ''))"/></td></tr>
  <tr><td>Ports</td><td><xsl:value-of select="count(port/*) + count(port/text())"/></td></tr>
  <tr><td>Inhabitants</td><td><xsl:value-of select="count(inhabitant/*) + count(inhabitant/text())"/></td></tr>
  <tr><td>News</td><td><xsl:value-of select="count(news/*) + count(news/text())"/></td></tr>
  <tr><td>Tilt, and seasons</td><td><xsl:value-of select="@tilt + @seasons"/></td></tr>
</table>
<p class="sum">The last four were added up with the same care as the rest. The list has a place for each of
   them, opened and shut in one stroke, and a place with nothing in it still has to be gone to and looked in.</p>

<p class="foot">Ask for the source and you will not get this page. You will get the list, which is all that
   came. The browsers have given notice that they mean to stop reading second sheets, this kind being old
   and seldom sent, and some have stopped. On the day yours does, the list is what will be here instead: the
   same <xsl:value-of select="count(thing)"/> things,
   unsorted, unadded, in brackets. It has been written so as to be worth reading that way too.
   <a href="./">The world itself</a> is sent already standing, and is not affected.</p>
</body>
</html>
</xsl:template>

<!-- One shelf: its label, how many are on it, and each thing in turn, by name. An empty shelf is not put up. -->
<xsl:template name="shelf">
  <xsl:param name="kind"/>
  <xsl:param name="says"/>
  <xsl:variable name="on" select="key('shelf', $kind)"/>
  <xsl:if test="$on">
    <h2><xsl:value-of select="$kind"/><xsl:text> </xsl:text>
      <span>&#8212; <xsl:value-of select="count($on)"/>; <xsl:value-of select="$says"/></span></h2>
    <dl>
      <xsl:for-each select="$on">
        <xsl:sort select="@name"/>
        <dt><xsl:value-of select="@name"/><code><xsl:value-of select="@mark"/></code></dt>
        <dd><xsl:value-of select="normalize-space(.)"/>
          <xsl:if test="@confirmed = 'no'"><small> Not confirmed.</small></xsl:if>
          <xsl:if test="@per"><small> One a <xsl:value-of select="@per"/>.</small></xsl:if>
        </dd>
      </xsl:for-each>
    </dl>
  </xsl:if>
</xsl:template>

</xsl:stylesheet>
