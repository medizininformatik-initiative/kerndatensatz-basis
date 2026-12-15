Extension: MII_EX_Biobank_Biosafety_Level
Id: mii-ex-biobank-biosafety-level
Title: "MII EX Biobank Biosafety-Level"
Description: "Stellt die Anforderungen bezüglich Biosafety-Level an ein Labor dar, das diese Probe verarbeiten möchte (aufgrund einer (vermuteten) Infektiosität der Probe)."
* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/mii-ex-biobank-biosafety-level"
* ^status = #active

//Translation
* insert Translation(^name, en-US, MII_EX_Biobank_Biosafety_Level)
* insert Translation(^title, en-US, MII EX Biobank Biosafety Level)
* insert Translation(^description, en-US, Specifies the biosafety level requirements a laboratory must meet in order to process this specimen due to its suspected or confirmed infectiosity.)

//Meta
* insert PR_CS_VS_Version
* insert Publisher
* insert LicenseCodeableCCBY40
* insert CRMIShareableStructureDefinition
* insert CRMIPublishableStructureDefinition
* insert CRMIKnowledgeCapabilitiesStructureDefinition
* insert CRMIVersionPolicyStrict
* insert CRMIPackageSourceDefinitionalResource
* insert CRMIResourceEffectivePeriod
* insert CRMIArtifactContributorsBiobank
* insert CRMIApprovalDate(2026-12-14)
* insert CRMIArtifactUsageExtension
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C70699)

* ^experimental = false
* ^date = "2026-12-14"
* ^purpose = "Represent the biosafety level requirements a laboratory must meet in order to process this specimen due to its suspected or confirmed infectiosity."

* insert ExtensionContext(Specimen)

* value[x] only CodeableConcept
* valueCodeableConcept from MII_VS_Biobank_Biosafety_Level_SNOMEDCT (required)
* value[x] 1..1 MS
* value[x] ^short = "Biosafety-Level (SNOMED CT) bzw. 'keine Infektionsgefahr bekannt'"
* insert Translation(value[x] ^short, en-US, Biosafety level SNOMED CT or no known infection risk)
