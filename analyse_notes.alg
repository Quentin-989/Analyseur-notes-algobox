<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description courant="AFFICHER min_note" texte=""/>
    <extension extnom="inactif"/>
    <fonction fctetat="inactif" fctcode=""/>
    <F2 F2etat="inactif" F2para="" F2defaut="" F2lignes=""/>
    <repere repcode="-10#10#-10#10#2#2" repetat="inactif"/>
    <param totalAffichages="1000" totalBoucles="5000000" nbDecimales="8" arrondiAuto="vrai" epaisseurPoint="2" epaisseurLigne="2" maxBoucle="500000"/>
    <item code="200#declarationfonctions" algoitem="FONCTIONS_UTILISEES"/>
    <item code="100#declarationsvariables" algoitem="VARIABLES">
        <item code="1#NOMBRE#nb_notes" algoitem="nb_notes EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#i" algoitem="i EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#note" algoitem="note EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#somme" algoitem="somme EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#moyenne" algoitem="moyenne EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#min_note" algoitem="min_note EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#max_note" algoitem="max_note EST_DU_TYPE NOMBRE"/>
    </item>
    <item code="101#debutalgo" algoitem="DEBUT_ALGORITHME">
        <item code="4#Combien de notes voulez-vous saisir ?#1" algoitem="AFFICHER &quot;Combien de notes voulez-vous saisir ?&quot;"/>
        <item code="2#nb_notes#pasliste" algoitem="LIRE nb_notes"/>
        <item code="5#somme#0#pasliste" algoitem="somme PREND_LA_VALEUR 0"/>
        <item code="5#min_note#20#pasliste" algoitem="min_note PREND_LA_VALEUR 20"/>
        <item code="5#max_note#0#pasliste" algoitem="max_note PREND_LA_VALEUR 0"/>
        <item code="12#i#1#nb_notes" algoitem="POUR i ALLANT_DE 1 A nb_notes">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="4#Entrez une note :#1" algoitem="AFFICHER &quot;Entrez une note :&quot;"/>
            <item code="2#note#pasliste" algoitem="LIRE note"/>
            <item code="5#somme#somme + note#pasliste" algoitem="somme PREND_LA_VALEUR somme + note"/>
            <item code="6#note &lt; min_note" algoitem="SI (note &lt; min_note) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="5#min_note#note#pasliste" algoitem="min_note PREND_LA_VALEUR note"/>
                <item code="8#finsi" algoitem="FIN_SI"/>
            </item>
            <item code="6#note > max_note" algoitem="SI (note > max_note) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="5#max_note#note#pasliste" algoitem="max_note PREND_LA_VALEUR note"/>
                <item code="8#finsi" algoitem="FIN_SI"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="5#moyenne#somme/nb_notes#pasliste" algoitem="moyenne PREND_LA_VALEUR somme/nb_notes"/>
        <item code="4#Moyenne : #0" algoitem="AFFICHER &quot;Moyenne : &quot;"/>
        <item code="3#moyenne#1#pasliste" algoitem="AFFICHER moyenne"/>
        <item code="4#Note minimale : #0" algoitem="AFFICHER &quot;Note minimale : &quot;"/>
        <item code="3#min_note#1#pasliste" algoitem="AFFICHER min_note"/>
        <item code="4#Note maximale : #0" algoitem="AFFICHER &quot;Note maximale : &quot;"/>
        <item code="3#max_note#1#pasliste" algoitem="AFFICHER max_note"/>
    </item>
    <item code="102#finalgo" algoitem="FIN_ALGORITHME"/>
</Algo>
