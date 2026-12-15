ValueSet: MII_VS_Biobank_Laboratory_Procedure_SCT
Id: mii-vs-biobank-laboratory-procedure-sct
Title: "MII VS Biobank Laboratory Procedure SCT"
* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/ValueSet/mii-vs-biobank-laboratory-procedure-sct"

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
* ^purpose = "Include SNOMED CT concepts used to represent laboratory procedures for biobank specimens."

* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^experimental = false
* ^description = "Value Set for Specimen Processing Laboratory Procedures (SNOMED CT)"

* include codes from system $sct where concept descendent-of #108252007
