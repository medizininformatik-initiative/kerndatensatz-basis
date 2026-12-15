// Based on the Biobank module example "MusterprobeFluessig", reduced to the elements of SpecimenCore
Instance: mii-exa-biobank-specimen-core
InstanceOf: MII_PR_Biobank_Specimen_Bioprobe_Core
Usage: #example
Title: "MII EXA Biobank Specimen Core"
Description: "Specimen: venous blood sample (primary specimen) with centrifugation, storage and heparin tube"
* insert TestDataLabel
* insert CRMIPackageSource
* insert MetaProfile(https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/SpecimenCore)

* extension[probenebene].valueCoding = MII_CS_Biobank_Probenebene#PRIMÄRPROBE "Primärprobe"

* identifier.system = "https://biobank.uk-musterstadt.de/fhir/sid/proben"
* identifier.value = "12345"
* status = #available
* type.coding[sct] = $sct-no-ver#122555007 "Venous blood specimen (specimen)"

* subject = Reference(mii-exa-person-patient-1)
* receivedTime = "2018-06-07T16:00:00+01:00"

// Collection
* collection.collectedDateTime = "2018-06-07T15:54:00+01:00"
* collection.fastingStatusCodeableConcept = http://terminology.hl7.org/CodeSystem/v2-0916#NG "Not Given - Patient was not asked at the time of the procedure."
* collection.bodySite.coding[sct] = $sct-no-ver#128553008 "Structure of antecubital vein (body structure)"

// Storage
* processing[lagerprozess].extension[temperaturbedingungen].valueRange.low.value = 15
* processing[lagerprozess].extension[temperaturbedingungen].valueRange.high.value = 25
* processing[lagerprozess].procedure.coding[sct] = $sct-no-ver#1186936003 "Storage of specimen (procedure)"
* processing[lagerprozess].timePeriod.start = "2018-06-07T15:54:00+01:00"
* processing[lagerprozess].timePeriod.end = "2018-06-07T16:27:00+01:00"

// Centrifugation
* processing[+].extension[temperaturbedingungen].valueRange.low.value = 15
* processing[=].extension[temperaturbedingungen].valueRange.high.value = 25
* processing[=].procedure.coding[sct] = $sct-no-ver#73373003 "Specimen centrifugation (procedure)"
* processing[=].timePeriod.start = "2018-06-07T16:27:00+01:00"
* processing[=].timePeriod.end = "2018-06-07T16:37:00+01:00"

// Container
* container.type = $sct-no-ver#706052002 "Evacuated blood collection tube (physical object)"
* container.capacity = 10 'mL' "mL"
* container.specimenQuantity = 10 'mL' "mL"
* container.additiveReference = Reference(mii-exa-biobank-substance-heparin)
