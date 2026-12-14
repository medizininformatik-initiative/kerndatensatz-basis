ValueSet: MII_VS_Biobank_Biosafety_Level_SNOMEDCT
Id: mii-vs-biobank-biosafety-level-snomedct
Title: "MII VS Biobank Biosafety-Level Einstufung [SNOMED CT]"
Description: "ValueSet zur Auswahl der Biosafety-Level-Einstufung einer Probe (SNOMED CT), inklusive eines Codes für 'keine Infektionsgefahr bekannt'."
* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/ValueSet/mii-vs-biobank-biosafety-level-snomedct"
* ^status = #active
* ^experimental = false


//Translation
* insert Translation(^name, en-US, MII_VS_Biobank_Biosafety_Level_SNOMEDCT)
* insert Translation(^title, en-US, MII VS Biobank Biosafety Level Classification [SNOMED CT])
* insert Translation(^description, en-US, ValueSet for selecting the biosafety level classification of a specimen based on SNOMED CT including a code for no known infection risk.)

//Meta
* insert PR_CS_VS_Version
* insert Publisher
* insert SnomedLicense
* insert LicenseCodeableCCBY40
* insert CRMIShareableValueSet
* insert CRMIPublishableValueSet
* insert CRMIKnowledgeCapabilitiesValueSet
* insert CRMIVersionPolicyStrict
* insert CRMIPackageSourceDefinitionalResource
* insert CRMIResourceEffectivePeriod
* insert CRMIArtifactContributorsBiobank
* insert CRMIApprovalDate(2026-12-14)
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C70699)
* ^date = "2026-12-14"
* ^experimental = false
* ^status = #active
* ^purpose = "Include SNOMED CT concepts used to represent biosafety level classifications for biobank specimens."

* $sct#409600007 "Biosafety level 1 (qualifier value)"
* $sct#409603009 "Biosafety level 2 (qualifier value)"
* $sct#409604003 "Biosafety level 3 (qualifier value)"
* $sct#409605002 "Biosafety level 4 (qualifier value)"
* $sct#261665006 "Unknown (qualifier value)"
