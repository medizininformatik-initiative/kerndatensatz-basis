ValueSet: MII_VS_Biobank_Containertyp_SCT
Id: mii-vs-biobank-containertyp-sct
Title: "MII VS Biobank Containertyp SCT"
* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/ValueSet/mii-vs-biobank-containertyp-sct"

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
* insert CRMIApprovalDate(2023-08-10)
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C70699)

* ^date = "2026-12-14"
* ^status = #active
* ^purpose = "Include SNOMED CT concepts used to represent container types for biobank specimens."

* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^experimental = false
* ^description = "Value Set for Container Types (SNOMED CT)"

* include codes from system $sct where concept descendent-of #706041008
