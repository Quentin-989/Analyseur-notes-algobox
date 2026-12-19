<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description texte="" courant="FIN_SINON"/>
    <extension extnom="inactif"/>
    <fonction fctetat="inactif" fctcode=""/>
    <F2 F2defaut="" F2para="" F2etat="inactif" F2lignes=""/>
    <repere repcode="-10#10#-10#10#2#2" repetat="inactif"/>
    <param nbDecimales="8" totalBoucles="5000000" arrondiAuto="vrai" epaisseurLigne="2" totalAffichages="1000" epaisseurPoint="2" maxBoucle="500000"/>
    <item code="200#declarationfonctions" algoitem="FONCTIONS_UTILISEES"/>
    <item code="100#declarationsvariables" algoitem="VARIABLES">
        <item code="1#NOMBRE#nb_notes" algoitem="nb_notes EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#i" algoitem="i EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#note" algoitem="note EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#somme" algoitem="somme EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#moyenne" algoitem="moyenne EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#min_note" algoitem="min_note EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#max_note" algoitem="max_note EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#nb_reussites" algoitem="nb_reussites EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#taux_reussite" algoitem="taux_reussite EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#amplitude" algoitem="amplitude EST_DU_TYPE NOMBRE"/>
    </item>
    <item code="101#debutalgo" algoitem="DEBUT_ALGORITHME">
        <item code="4#Combien de notes voulez-vous saisir ?#1" algoitem="AFFICHER &quot;Combien de notes voulez-vous saisir ?&quot;"/>
        <item code="2#nb_notes#pasliste" algoitem="LIRE nb_notes"/>
        <item code="5#somme#0#pasliste" algoitem="somme PREND_LA_VALEUR 0"/>
        <item code="5#min_note#20#pasliste" algoitem="min_note PREND_LA_VALEUR 20"/>
        <item code="5#max_note#0#pasliste" algoitem="max_note PREND_LA_VALEUR 0"/>
        <item code="5#nb_reussites#0#pasliste" algoitem="nb_reussites PREND_LA_VALEUR 0"/>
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
            <item code="6#note >= 10" algoitem="SI (note >= 10) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="5#nb_reussites#nb_reussites + 1#pasliste" algoitem="nb_reussites PREND_LA_VALEUR nb_reussites + 1"/>
                <item code="8#finsi" algoitem="FIN_SI"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="5#moyenne#somme/nb_notes#pasliste" algoitem="moyenne PREND_LA_VALEUR somme/nb_notes"/>
        <item code="5#taux_reussite#(nb_reussites / nb_notes) * 100#pasliste" algoitem="taux_reussite PREND_LA_VALEUR (nb_reussites / nb_notes) * 100"/>
        <item code="5#amplitude#max_note - min_note#pasliste" algoitem="amplitude PREND_LA_VALEUR max_note - min_note"/>
        <item code="4#Moyenne : #0" algoitem="AFFICHER &quot;Moyenne : &quot;"/>
        <item code="3#moyenne#1#pasliste" algoitem="AFFICHER moyenne"/>
        <item code="4#Note minimale : #0" algoitem="AFFICHER &quot;Note minimale : &quot;"/>
        <item code="3#min_note#1#pasliste" algoitem="AFFICHER min_note"/>
        <item code="4#Note maximale : #0" algoitem="AFFICHER &quot;Note maximale : &quot;"/>
        <item code="3#max_note#1#pasliste" algoitem="AFFICHER max_note"/>
        <item code="4#Nombre de notes supérieur à 10 : #0" algoitem="AFFICHER &quot;Nombre de notes supérieur à 10 : &quot;"/>
        <item code="3#nb_reussites#1#pasliste" algoitem="AFFICHER nb_reussites"/>
        <item code="4#Taux de reussite (%) : #0" algoitem="AFFICHER &quot;Taux de reussite (%) : &quot;"/>
        <item code="3#taux_reussite#1#pasliste" algoitem="AFFICHER taux_reussite"/>
        <item code="4#Amplitude (max - min) : #0" algoitem="AFFICHER &quot;Amplitude (max - min) : &quot;"/>
        <item code="3#amplitude#1#pasliste" algoitem="AFFICHER amplitude"/>
        <item code="6#amplitude &lt;= 4" algoitem="SI (amplitude &lt;= 4) ALORS">
            <item code="7#debutsi" algoitem="DEBUT_SI"/>
            <item code="4#Profil : série très régulière#1" algoitem="AFFICHER &quot;Profil : série très régulière&quot;"/>
            <item code="8#finsi" algoitem="FIN_SI"/>
            <item code="9#sinon" algoitem="SINON">
                <item code="10#debutsinon" algoitem="DEBUT_SINON"/>
                <item code="4#Profil : série avec de forts écarts#1" algoitem="AFFICHER &quot;Profil : série avec de forts écarts&quot;"/>
                <item code="11#finsinon" algoitem="FIN_SINON"/>
            </item>
        </item>
        <item code="6#moyenne >= 16" algoitem="SI (moyenne >= 16) ALORS">
            <item code="7#debutsi" algoitem="DEBUT_SI"/>
            <item code="4#Bilan : excellent travail !#1" algoitem="AFFICHER &quot;Bilan : excellent travail !&quot;"/>
            <item code="8#finsi" algoitem="FIN_SI"/>
            <item code="9#sinon" algoitem="SINON">
                <item code="10#debutsinon" algoitem="DEBUT_SINON"/>
                <item code="6#moyenne >= 12" algoitem="SI (moyenne >= 12) ALORS">
                    <item code="7#debutsi" algoitem="DEBUT_SI"/>
                    <item code="4#Bilan : ensemble satisfaisant#1" algoitem="AFFICHER &quot;Bilan : ensemble satisfaisant&quot;"/>
                    <item code="8#finsi" algoitem="FIN_SI"/>
                    <item code="9#sinon" algoitem="SINON">
                        <item code="10#debutsinon" algoitem="DEBUT_SINON"/>
                        <item code="4#Bilan : ensemble a renforcer#1" algoitem="AFFICHER &quot;Bilan : ensemble a renforcer&quot;"/>
                        <item code="11#finsinon" algoitem="FIN_SINON"/>
                    </item>
                </item>
                <item code="11#finsinon" algoitem="FIN_SINON"/>
            </item>
        </item>
    </item>
    <item code="102#finalgo" algoitem="FIN_ALGORITHME"/>
</Algo>
