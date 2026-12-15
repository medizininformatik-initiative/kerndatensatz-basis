CodeSystem: MII_CS_Biobank_Probenebene
Id: mii-cs-biobank-probenebene
Title: "MII CS Biobank Probenebene"
Description: "Codes um die Probenebene anzugeben"
* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/CodeSystem/mii-cs-biobank-probenebene"

* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"
* insert Translation(^name, en-US, MII_CS_Biobank_Specimen_Level)
* insert Translation(^title, en-US, MII CS Biobank Specimen Level)
* insert Translation(^description, en-US, Codes to indicate the level in the Specimen hierarchy)
* ^status = #active
* ^caseSensitive = false
* ^content = #complete
* ^experimental = false
* ^date = "2026-12-14"
* ^purpose = "Provide Codes for indicating the level in the Specimen hierarchy in the MII Core Data Set."
* insert PR_CS_VS_Version
* insert Publisher
* insert CRMIShareableCodeSystem
* insert CRMIPublishableCodeSystem
* insert CRMIKnowledgeCapabilitiesCodeSystem
* insert CRMIVersionPolicyStrict
* insert CRMIPackageSourceDefinitionalResource
* insert CRMIApprovalDate(2025-12-17)
* insert CRMIResourceEffectivePeriod
* insert CRMIArtifactContributorsBiobank
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C70699)

* #PRIMÄRPROBE "Primärprobe" "Die Probe, wie sie gesammelt wurde, vor ihrer Verarbeitung."
* #ALIQUOTGRUPPE "Aliquotgruppe" "Eine Zusammenfassung von Aliquots gleichen Probentyps, die von der gleichen möglicherweise bereits verarbeiteten Primärprobe abstammen."
* #ALIQUOT "Aliquot" "Eine Probe, von der identische Geschwisterproben existieren können, die derselben Aliquotgruppe angehören. "
