ValueSet: MII_VS_Biobank_Probenart_SCT
Id: mii-vs-biobank-probenart-sct
Title: "MII VS Biobank Probenart SCT"
* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/ValueSet/mii-vs-biobank-probenart-sct"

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
* ^purpose = "Include SNOMED CT concepts used to represent the type of biobank specimens."

* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^experimental = false
* ^description = "Value Set for Sample Types (SNOMED CT)"

* include codes from system $sct where concept descendent-of #123038009
