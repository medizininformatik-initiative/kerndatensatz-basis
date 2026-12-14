ValueSet: MII_VS_Biobank_Probenebene
Id: mii-vs-biobank-probenebene
Title: "MII VS Biobank Probenebene"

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
* ^status = #active
* ^purpose = "Include SNOMED CT concepts used to represent specimen hierarchy levels."

* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^experimental = false
* ^description = "Value Set for specimen hierarchy levels in Biobanking"

* include codes from system MII_CS_Biobank_Probenebene
