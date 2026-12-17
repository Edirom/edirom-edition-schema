<?xml version="1.0" encoding="UTF-8"?>
<schema xmlns="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2">
    
    <ns prefix="edirom" uri="http://www.edirom.de/ns/1.3" />
    <ns prefix="tei" uri="http://www.tei-c.org/ns/1.0" />
    <ns prefix="xml" uri="http://www.w3.org/XML/1998/namespace" />
    

    <pattern id="tei_TEI">
        <rule context="edirom:source/edirom:description|edirom:texts/edirom:text">
            <assert test="./tei:TEI">Der Text muss in einem vollständigen TEI-Dokument vorliegen.</assert>
        </rule>
    </pattern>
    
    <pattern id="any_tei">
        <rule context="edirom:source/edirom:description|edirom:texts/edirom:text">
            <assert test="not(./tei:*[@xml:lang] and ./tei:*[not(@xml:lang)])" xml:lang="de">Es müssen entweder alle tei-Elemente ein xml:lang-Attribut haben oder keines.</assert>
            <assert test="1 >= count(./tei:*[not(@xml:lang)])" xml:lang="de">Es darf nur ein tei-Element geben, ohne ein xml:lang-Attribut</assert>
            <assert test="count(./tei:*/@xml:lang) = count(distinct-values(./tei:*/@xml:lang))" xml:lang="de">Jede Sprache darf nur einmal vorkommen.</assert>
        </rule>
    </pattern>
    
    <pattern id="tei_date">
        <rule context="edirom:dating">
            <assert test="./tei:date" xml:lang="de">Innerhalb eines dating-Elements darf nur ein date-Element aus dem TEI-Namespace existieren</assert>
            <assert test="./tei:date/@when or ./tei:date/text() != ''">Entweder muss eine Datumsangabe als Textinhalt vorliegen, oderd as Attribut when muss enthalten sein und ein valides Datum angeben.</assert>
        </rule>
    </pattern>
    
    <pattern id="names">
        <rule context="edirom:names">
            <assert test="not(./edirom:name[@xml:lang] and ./edirom:name[not(@xml:lang)])" xml:lang="de">Es müssen entweder alle Elemente ein xml:lang-Attribut haben oder keines.</assert>
            <assert test="1 >= count(./edirom:name[not(@xml:lang)])" xml:lang="de">Es darf nur ein Element geben, ohne ein xml:lang-Attribut</assert>
            <assert test="count(./edirom:name/@xml:lang) = count(distinct-values(./edirom:name/@xml:lang))" xml:lang="de">Jede Sprache darf nur einmal vorkommen.</assert>
            
            <assert test="not(parent::node()/@name)" xml:lang="de">Es ist nicht möglich sowohl ein name-Attribut als auch ein names-Element zu nutzen</assert>
        </rule>
    </pattern>
    
    <pattern id="labels">
        <rule context="edirom:labels">
            <assert test="not(./edirom:label[@xml:lang] and ./edirom:label[not(@xml:lang)])" xml:lang="de">Es müssen entweder alle Elemente ein xml:lang-Attribut haben oder keines.</assert>
            <assert test="1 >= count(./edirom:label[not(@xml:lang)])" xml:lang="de">Es darf nur ein Element geben, ohne ein xml:lang-Attribut</assert>
            <assert test="count(./edirom:label/@xml:lang) = count(distinct-values(./edirom:label/@xml:lang))" xml:lang="de">Jede Sprache darf nur einmal vorkommen.</assert>
            
            <assert test="not(parent::node()/@label)" xml:lang="de">Es ist nicht möglich sowohl ein name-Attribut als auch ein names-Element zu nutzen</assert>
        </rule>
    </pattern>

    <pattern id="annotationsContent">
        <rule context="edirom:annotation/contents">
            <assert test="not(./edirom:content[@xml:lang] and ./edirom:content[not(@xml:lang)])" xml:lang="de">Es müssen entweder alle Elemente ein xml:lang-Attribut haben oder keines.</assert>
            <assert test="1 >= count(./edirom:content[not(@xml:lang)])" xml:lang="de">Es darf nur ein Element geben, ohne ein xml:lang-Attribut</assert>
            <assert test="count(./edirom:content/@xml:lang) = count(distinct-values(./edirom:content/@xml:lang))" xml:lang="de">Jede Sprache darf nur einmal vorkommen.</assert>
        </rule>
    </pattern>
    
    <pattern id="annotationParticipant">
        <rule context="edirom:annotation">
            <assert test="not(exists(./edirom:participants) and (exists(./@firstBar) or exists(./@lastBar) or exists(./@sources) or exists(./@part) or exists(./@voices)))" xml:lang="de">Es dürfen entweder Participants oder Attribute (@firstBar, @lastBar, etc.) angegeben werden</assert>
            <assert test="not(exists(./edirom:participants) and not(exists(./edirom:participants/child::*)))">Es muss mindestens ein Participant angegeben werden</assert>
            <assert test="not(exists(./edirom:participants) and not(exists(./edirom:names)))">Wenn Participants genutzt werden, muss ein Name für die Anmerkung vergeben werden</assert>
        </rule>
    </pattern>
    
    <pattern id="check_bar">
        <rule context="edirom:facsimileFlow/item|edirom:annotation[exists(@firtBar) or exists(@lastBar)]">
            <let name="firstBar" value="./@firstBar"/>
            <let name="lastBar" value="./@lastBar"/>
            <assert test="//edirom:bar[@name = $firstBar] or //edirom:barGroup[@name = $firstBar]">Der Start-Takt muss auf einen existierenden Takt verweisen</assert>
            <assert test="//edirom:bar[@name = $lastBar] or //edirom:barGroup[@name = $lastBar]">Der End-Takt muss auf einen existierenden Takt verweisen</assert>
        </rule>
    </pattern>
    
    <pattern id="name">
        <rule context="edirom:names/edirom:name">
            <assert test="normalize-space(string-join(text(), '')) != '' or tei:persName">Es muss entweder ein Name oder ein tei:persName Element angegeben werden</assert>
        </rule>
    </pattern>
    

    <pattern id="language">
        <rule context="edirom:languages/edirom:language">
            <assert test="normalize-space(@xml:lang) != ''" xml:lang="de">Das Attribut xml:lang einer Sprache darf nicht leer sein.</assert>
        </rule>
    </pattern>
</schema>
