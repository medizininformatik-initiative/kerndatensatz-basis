Profile: MII_PR_Diagnose_Condition
Parent: Condition
Id: mii-pr-diagnose-condition
Title: "MII PR Diagnose Condition"
Description: "Dieses Profil beschreibt eine Diagnose der Medizininformatik Initiative"
* ^url = "https://www.medizininformatik-initiative.de/fhir/core/modul-diagnose/StructureDefinition/Diagnose"
* insert Translation(^title, de-DE, Diagnose)
* insert Translation(^title, en-US, Diagnosis)
* insert Translation(^description, de-DE, Eine klinische Diagnose der Patientin oder des Patienten.)
* insert Translation(^description, en-US, A clinical diagnosis of a patient.)
* insert PR_CS_VS_Version
* insert Publisher
* insert LicenseCodeableCCBY40
* insert CRMIShareableStructureDefinition
* insert CRMIPublishableStructureDefinition
* insert CRMIKnowledgeCapabilitiesStructureDefinition
* insert CRMIVersionPolicyStrict
* insert CRMIPackageSourceDefinitionalResource
* insert CRMIArtifactUsageProfile
* insert CRMIApprovalDate(2024-03-07)
* insert CRMIResourceEffectivePeriod
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C15607)
* insert CRMIArtifactContributors
* ^status = #active
* ^experimental = false
* ^date = "2026-09-01"
* ^purpose = "Constrain the FHIR Condition resource for consistent exchange of diagnoses in the MII Core Data Set."
* id MS
* meta MS
* meta.source MS
* meta.profile MS
* extension contains 
    $condition-related named ReferenzPrimaerdiagnose 0..1 MS and
    $condition-assertedDate named Feststellungsdatum 0..1 MS and
    $condition-dueTo named Ursache 0..*
* extension[Feststellungsdatum] ^short = "Feststellungsdatum"
* insert Translation(extension[Feststellungsdatum] ^short, de-DE, Feststellungsdatum)
* insert Translation(extension[Feststellungsdatum] ^short, en-US, Asserted date)
* extension[Feststellungsdatum] ^definition = "Datum, an dem die Diagnose erstmals festgestellt wurde"
* insert Translation(extension[Feststellungsdatum] ^definition, de-DE, Datum\, an dem die Diagnose erstmals festgestellt wurde)
* insert Translation(extension[Feststellungsdatum] ^definition, en-US, Date the condition was first asserted)
* extension[Feststellungsdatum].url MS
* extension[Feststellungsdatum].valueDateTime MS
* extension[ReferenzPrimaerdiagnose] ^short = "Referenz auf Primärdiagnose"
* insert Translation(extension[ReferenzPrimaerdiagnose] ^short, de-DE, Referenz auf Primärdiagnose)
* insert Translation(extension[ReferenzPrimaerdiagnose] ^short, en-US, Reference to primary diagnosis)
* extension[ReferenzPrimaerdiagnose] ^definition = "Referenz einer Sekundärdiagnose, z. B. eines Stern- oder Ausrufezeichen-Codes im ICD-10-GM-Kreuz-Stern-System, auf die zugehörige Primärdiagnose mit Kreuz-Code."
* insert Translation(extension[ReferenzPrimaerdiagnose] ^definition, de-DE, Referenz einer Sekundärdiagnose\, z. B. eines Stern- oder Ausrufezeichen-Codes im ICD-10-GM-Kreuz-Stern-System\, auf die zugehörige Primärdiagnose mit Kreuz-Code.)
* insert Translation(extension[ReferenzPrimaerdiagnose] ^definition, en-US, Reference from a secondary diagnosis\, e.g. an asterisk or exclamation mark code in the ICD-10-GM dagger-asterisk system\, to the associated primary diagnosis with the dagger code.)
* extension[ReferenzPrimaerdiagnose].url MS
* extension[ReferenzPrimaerdiagnose].valueReference MS
* extension[Ursache] ^short = "Ursache der Diagnose"
* insert Translation(extension[Ursache] ^short, de-DE, Ursache der Diagnose)
* insert Translation(extension[Ursache] ^short, en-US, Cause of the condition)
* extension[Ursache] ^definition = "Bekannte Ursache der Diagnose, z. B. eine Condition, Procedure oder Medikation, die nicht über das ICD-10-GM-Kreuz-Stern-System ausgedrückt wird. Für Kreuz-Stern-Paare wird nur ReferenzPrimaerdiagnose verwendet."
* insert Translation(extension[Ursache] ^definition, de-DE, Bekannte Ursache der Diagnose\, z. B. eine Condition\, Procedure oder Medikation\, die nicht über das ICD-10-GM-Kreuz-Stern-System ausgedrückt wird. Für Kreuz-Stern-Paare wird nur ReferenzPrimaerdiagnose verwendet.)
* insert Translation(extension[Ursache] ^definition, en-US, Known cause of the condition\, e.g. a Condition\, Procedure or medication\, that is not expressed by the ICD-10-GM dagger-asterisk system. Dagger-asterisk pairs use ReferenzPrimaerdiagnose only.)
* clinicalStatus MS
* clinicalStatus ^short = "Klinischer Status"
* insert Translation(clinicalStatus ^short, de-DE, Klinischer Status)
* insert Translation(clinicalStatus ^short, en-US, Clinical status)
* clinicalStatus ^definition = "aktiv | Rezidiv | Rückfall | inaktiv | Remission | abgeklungen"
* insert Translation(clinicalStatus ^definition, de-DE, aktiv | Rezidiv | Rückfall | inaktiv | Remission | abgeklungen)
* insert Translation(clinicalStatus ^definition, en-US, active | recurrence | relapse | inactive | remission | resolved)
* clinicalStatus.coding MS
* clinicalStatus.coding.system MS
* clinicalStatus.coding.code MS
* verificationStatus MS
* verificationStatus ^short = "Verifizierungsstatus"
* insert Translation(verificationStatus ^short, de-DE, Verifizierungsstatus)
* insert Translation(verificationStatus ^short, en-US, Verification status)
* verificationStatus ^definition = "unbestätigt | vorläufig | differential | bestätigt | widerlegt | fehlerhafte Eingabe"
* insert Translation(verificationStatus ^definition, de-DE, unbestätigt | vorläufig | differential | bestätigt | widerlegt | fehlerhafte Eingabe)
* insert Translation(verificationStatus ^definition, en-US, unconfirmed | provisional | differential | confirmed | refuted | entered-in-error)
* verificationStatus.coding MS
* verificationStatus.coding.system MS
* verificationStatus.coding.code MS
* code 1.. MS
* code ^short = "Code"
* insert Translation(code ^short, de-DE, Code)
* insert Translation(code ^short, en-US, Code)
* code ^definition = "Ein ICD-10-, Alpha-ID-, SNOMED-, Orpha- oder anderer Code, der die Diagnose identifiziert."
* insert Translation(code ^definition, de-DE, Ein ICD-10-\, Alpha-ID-\, SNOMED-\, Orpha- oder anderer Code\, der die Diagnose identifiziert.)
* insert Translation(code ^definition, en-US, An ICD-10-\, Alpha-ID-\, SNOMED-\, Orpha- or other code that identifies the diagnosis.)
* code.coding 1.. MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains
    icd10-gm 0..1 MS and
    alpha-id 0..1 MS and
    sct 0..1 MS and
    orphanet 0..1 MS //and
    //icd-o-3 0..1 MS
* insert AddIcd10CodingTranslation(code.coding[icd10-gm])
* code.coding[icd10-gm] only CodingICD10GM
* code.coding[icd10-gm] from mii-vs-diagnose-icd10gm (required)
* code.coding[icd10-gm] ^patternCoding.system = "http://fhir.de/CodeSystem/bfarm/icd-10-gm"
* code.coding[icd10-gm].system 1.. MS
* code.coding[icd10-gm].version 1.. MS
* code.coding[icd10-gm].code 1.. MS
* code.coding[icd10-gm].extension[Mehrfachcodierungs-Kennzeichen] MS
* code.coding[icd10-gm].extension[Mehrfachcodierungs-Kennzeichen].url MS
* code.coding[icd10-gm].extension[Mehrfachcodierungs-Kennzeichen].valueCoding MS
* code.coding[icd10-gm].extension[Mehrfachcodierungs-Kennzeichen].valueCoding.system MS
* code.coding[icd10-gm].extension[Mehrfachcodierungs-Kennzeichen].valueCoding.code MS
* code.coding[icd10-gm].extension[Seitenlokalisation] MS
* code.coding[icd10-gm].extension[Seitenlokalisation].url MS
* code.coding[icd10-gm].extension[Seitenlokalisation].valueCoding MS
* code.coding[icd10-gm].extension[Seitenlokalisation].valueCoding.system MS
* code.coding[icd10-gm].extension[Seitenlokalisation].valueCoding.code MS
* code.coding[icd10-gm].extension[Diagnosesicherheit] MS
* code.coding[icd10-gm].extension[Diagnosesicherheit].url MS
* code.coding[icd10-gm].extension[Diagnosesicherheit].valueCoding MS
* code.coding[icd10-gm].extension[Diagnosesicherheit].valueCoding.system MS
* code.coding[icd10-gm].extension[Diagnosesicherheit].valueCoding.code MS
* insert AddAlphaIdCodingTranslation(code.coding[alpha-id])
* code.coding[alpha-id] only CodingAlphaID
* code.coding[alpha-id] from mii-vs-diagnose-alphaid (required)
* code.coding[alpha-id] ^patternCoding.system = "http://fhir.de/CodeSystem/bfarm/alpha-id"
* code.coding[alpha-id].system 1.. MS
* code.coding[alpha-id].code 1.. MS
* code.coding[alpha-id].version MS
* insert AddSnomedCodingTranslation(code.coding[sct])
* code.coding[sct] from MII_VS_Diagnose_DiagnoseCodes_SNOMED (required)
* code.coding[sct] ^patternCoding.system = "http://snomed.info/sct"
* code.coding[sct].system 1.. MS
* code.coding[sct].version MS
* code.coding[sct].code 1.. MS
* insert AddOrphaCodingTranslation(code.coding[orphanet])
* code.coding[orphanet] from mii-vs-diagnose-orphanet (required)
* code.coding[orphanet] ^patternCoding.system = "http://www.orpha.net"
* code.coding[orphanet].system 1.. MS
* code.coding[orphanet].code 1.. MS
//* code.coding[icd-o-3] ^short = "ICD-O-3 Morphologie"
//* code.coding[icd-o-3] ^patternCoding.system = "http://terminology.hl7.org/CodeSystem/icd-o-3"
//* code.coding[icd-o-3].system 1.. MS
//* code.coding[icd-o-3].version MS
//* code.coding[icd-o-3].code 1.. MS
* bodySite MS
* bodySite.extension contains $bodySite-reference named bodySite 0..1
* bodySite ^short = "Körperstelle"
* insert Translation(bodySite ^short, de-DE, Körperstelle)
* insert Translation(bodySite ^short, en-US, Body site)
* bodySite ^definition = "Die Körperstelle der Diagnose mittels SNOMED oder anderem Code."
* insert Translation(bodySite ^definition, de-DE, Körperstelle der Diagnose mittels SNOMED oder anderem Code.)
* insert Translation(bodySite ^definition, en-US, The body site of the diagnosis using SNOMED or other systems.)
* bodySite.coding MS
* bodySite.coding ^slicing.discriminator.type = #pattern
* bodySite.coding ^slicing.discriminator.path = "system"
* bodySite.coding ^slicing.rules = #open
* bodySite.coding contains 
    snomed-ct 0..1 MS //and
    //icd-o-3 0..1 MS
* insert AddSnomedCodingTranslation(bodySite.coding[snomed-ct])
* bodySite.coding[snomed-ct] from mii-vs-diagnose-bodystructure-snomed (required)
* bodySite.coding[snomed-ct].system 1.. MS
* bodySite.coding[snomed-ct].system = "http://snomed.info/sct"
* bodySite.coding[snomed-ct].version MS
* bodySite.coding[snomed-ct].code 1.. MS
//* bodySite.coding[icd-o-3] ^short = "ICD-O-3 Topographie"
//* bodySite.coding[icd-o-3].system 1.. MS
//* bodySite.coding[icd-o-3].system = "http://terminology.hl7.org/CodeSystem/icd-o-3"
//* bodySite.coding[icd-o-3].code 1.. MS 
* subject 1.. MS
* subject.reference MS
//* subject only $MII-Reference
//* encounter only $MII-Reference
* encounter MS
* encounter ^short = "Kontakt (Aufenthaltsbezug)"
* insert Translation(encounter ^short, de-DE, Kontakt)
* insert Translation(encounter ^short, en-US, Encounter)
* encounter ^definition = "Kontakt, während dem die Diagnose erstellt wurde oder mit dem die Diagnose in Zusammenhang steht."
* insert Translation(encounter ^definition, de-DE, Kontakt\, während dem die Diagnose erstellt wurde oder mit dem die Diagnose in Zusammenhang steht.)
* insert Translation(encounter ^definition, en-US, The Encounter during which this Condition was created or to which the creation of this record is tightly associated.)
* encounter.reference MS
* onset[x] only dateTime or Period or Age or Range
* onset[x] MS
* onset[x] ^short = "Beginn"
* insert Translation(onset[x] ^short, de-DE, Beginn)
* insert Translation(onset[x] ^short, en-US, Onset)
* onset[x] ^definition = "Geschätztes oder tatsächliches Datum oder Alter, an dem die Erkrankung begonnen hat."
* insert Translation(onset[x] ^definition, de-DE, Geschätztes oder tatsächliches Datum oder Alter\, an dem die Erkrankung begonnen hat.)
* insert Translation(onset[x] ^definition, en-US, Estimated or actual date\, date-time\, or age when the condition began.)
* onsetDateTime MS
* onsetDateTime ^short = "Beginn Datum"
* onsetDateTime ^definition = "Das Datum, an dem die Erkrankung begonnen hat, nach Meinung des Klinikers."
* onsetAge MS 
* onsetAge ^short = "Erkrankungsbeginn als Alter"
* onsetRange MS
* onsetRange ^short = "Erkrankungsbeginn als Altersbereich"
* onsetRange.extension contains ExtensionLebensphase named Lebensphase-Beginn 0..1
* onsetRange.extension[Lebensphase-Beginn] ^short = "Lebensphase des Erkrankungsbeginns"
* onsetRange.extension[Lebensphase-Beginn] ^comment = "Alternative Angabe, wenn genauere Eingrenzungen des Zeitraums nicht möglich sind, insbesondere im Kontext anamnestischer Diagnosen"
* onsetRange.extension[Lebensphase-Beginn].url MS
* onsetRange.extension[Lebensphase-Beginn].valueCodeableConcept MS
* onsetRange.extension[Lebensphase-Beginn].valueCodeableConcept.coding MS
* onsetRange.extension[Lebensphase-Beginn].valueCodeableConcept.coding.system MS
* onsetRange.extension[Lebensphase-Beginn].valueCodeableConcept.coding.code MS
* abatement[x] only dateTime or Period or Age or Range
* abatement[x] MS
* abatement[x] ^short = "Ende"
* abatement[x] ^definition = "Geschätztes oder tatsächliches Datum oder Alter, an dem die Erkrankung beendet wurde."
* abatementDateTime MS
* abatementDateTime ^short = "Ende Datum"
* abatementDateTime ^definition = "Das Datum, an dem die Erkrankung beendet wurde."
* abatementAge MS
* abatementAge ^short = "Erkrankungsende als Alter"
* abatementRange MS
* abatementRange ^short = "Erkrankungsende als Altersbereich"
* abatementRange.extension contains ExtensionLebensphase named Lebensphase-Ende 0..1
* abatementRange.extension[Lebensphase-Ende] ^short = "Lebensphase des Erkrankungsendes"
* abatementRange.extension[Lebensphase-Ende] ^comment = "Alternative Angabe, wenn genauere Eingrenzungen des Zeitraums nicht möglich sind, insbesondere im Kontext anamnestischer Diagnosen"
* abatementRange.extension[Lebensphase-Ende].url MS
* abatementRange.extension[Lebensphase-Ende].valueCodeableConcept MS
* abatementRange.extension[Lebensphase-Ende].valueCodeableConcept.coding MS
* abatementRange.extension[Lebensphase-Ende].valueCodeableConcept.coding.system MS
* abatementRange.extension[Lebensphase-Ende].valueCodeableConcept.coding.code MS
* recordedDate 1.. MS
* recordedDate ^short = "Aufzeichnungsdatum"
* insert Translation(recordedDate ^short, de-DE, Aufzeichnungsdatum)
* insert Translation(recordedDate ^short, en-US, Recorded date)
* recordedDate ^definition = "Datum, an dem die Diagnose erstmals dokumentiert wurde."
* insert Translation(recordedDate ^definition, de-DE, Datum\, an dem die Diagnose erstmals dokumentiert wurde.)
* insert Translation(recordedDate ^definition, en-US, Date when the diagnosis was first recorded.)
* note MS
* note ^short = "Hinweis"
* insert Translation(note ^short, de-DE, Hinweis)
* insert Translation(note ^short, en-US, Note)
* note ^definition = "Zusätzliche Informationen zur Diagnose als Freitext."
* insert Translation(note ^definition, de-DE, Zusätzliche Informationen zur Diagnose als Freitext.)
* insert Translation(note ^definition, en-US, Additional information about the diagnosis as free text.)

Mapping: FHIR-LogicalModel
Id: LogicalModel
Title: "FHIR-Profil zu LogicalModel Mapping"
Source: MII_PR_Diagnose_Condition
* clinicalStatus -> "KlinischerStatus"
* code.coding[icd10-gm] -> "ICD10GMDiagnoseKodiert"
* code.coding[icd10-gm].code -> "ICD10GMDiagnoseKodiert.Diagnosecode"
* code.coding[alpha-id] -> "ALPHAIDKodiert"
* code.coding[alpha-id].code -> "ALPHAIDKodiert.Diagnosecode"
* code.coding[sct] -> "SNOMEDDiagnoseKodiert"
* code.coding[sct].code -> "SNOMEDDiagnoseKodiert.Diagnosecode"
* code.coding[orphanet] -> "ORPHANETDiagnoseKodiert"
* code.coding[orphanet].code -> "ORPHANETDiagnoseKodiert.Diagnosecode"
* code.coding -> "WeitereKodiersysteme"
* code.coding.code -> "WeitereKodiersysteme.Diagnosecode"
* code.text -> "Freitextbeschreibung"
* bodySite -> "Koerperstelle"
* onset[x] -> "KlinischRelevanterZeitraum"
* onsetDateTime -> "KlinischRelevanterZeitraum.Zeitraum.von"
* onsetRange.extension[Lebensphase-Beginn].valueCodeableConcept -> "KlinischRelevanterZeitraum.Lebensphase.von"
* abatement[x] -> "KlinischRelevanterZeitraum"
* abatementDateTime -> "KlinischRelevanterZeitraum.Zeitraum.bis"
* abatementRange.extension[Lebensphase-Ende].valueCodeableConcept -> "KlinischRelevanterZeitraum.Lebensphase.bis"
* recordedDate -> "Dokumentationsdatum"
* extension[Feststellungsdatum] -> "Feststellungsdatum"
* note -> "Diagnoseerlaeuterung"
