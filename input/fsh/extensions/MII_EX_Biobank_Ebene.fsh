//Head
Extension: MII_EX_Biobank_Ebene
Id: mii-ex-biobank-ebene
Title: "MII EX Biobank Ebene"
Description: "Mittels dieser Extension kann ausgedrückt werden, welcher Probenebene dieses Specimen zuzuordnen ist."
* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/mii-ex-biobank-ebene"

//Translation
* insert Translation(^name, en-US, MII_EX_Biobank_Level)
* insert Translation(^title, en-US, Extension - Level)
* insert Translation(^description, en-US, This extension allows expressing to which specimen level this specimen is assigned.)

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
* insert CRMIApprovalDate(2025-12-17)
* insert CRMIArtifactUsageExtension
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C70699)

* ^experimental = false
* ^date = "2026-12-14"
* ^purpose = "Represent the level in the Specimen hierarchy to which this specimen is assigned."
* insert ExtensionContext(Specimen)

* value[x] only Coding
* valueCoding from MII_VS_Biobank_Probenebene (required)
