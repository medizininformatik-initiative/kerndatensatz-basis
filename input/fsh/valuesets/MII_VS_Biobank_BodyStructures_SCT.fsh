ValueSet: MII_VS_Biobank_BodyStructures_SCT
Id: mii-vs-biobank-body-structures-sct
Title: "MII VS Biobank BodyStructures SCT"
* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/ValueSet/mii-vs-biobank-body-structures-sct"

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
* insert CRMIApprovalDate(2025-12-17)
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C70699)
* ^date = "2026-12-14"
* ^experimental = false
* ^status = #active
* ^purpose = "Include SNOMED CT concepts used to represent body structures for biobank specimens."

* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"

* ^description = "Value Set for Specimen Collection Body Structures (SNOMED CT)"

* include codes from system $sct where concept descendent-of #123037004
