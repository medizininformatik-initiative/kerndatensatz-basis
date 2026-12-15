//Head
Extension: MII_EX_Biobank_Einstellung_Blutversorgung
Id: mii-ex-biobank-einstellung-blutversorgung
Title: "MII EX Biobank Einstellung Blutversorgung"
Description: "Zeitpunkt der Einstellung der Blutversorgung während der Entnahme. Wird z. B. für die Berechnung der kalten bzw. warmen Ischämiezeiten benötigt."

//Translation
* insert Translation(^name, en-US, MII_EX_Biobank_Blood_Supply_Stop)
* insert Translation(^title, en-US, MII EX Biobank Blood Supply Stop)
* insert Translation(^description, en-US, Time of blood supply cessation during collection. Used for calculating cold and warm ischemia times.)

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
* insert CRMIApprovalDate(2023-08-10)
* insert CRMIArtifactUsageExtension
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C70699)

* ^experimental = false
* ^date = "2026-12-14"
* ^purpose = "Represent the time of blood supply cessation during collection. Used for calculating cold and warm ischemia times."
* insert ExtensionContext(Specimen.collection)

* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/EinstellungBlutversorgung"

* value[x] only dateTime
