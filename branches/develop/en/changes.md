# Changelog - MII Implementation Guide Core Dataset Base v2027.0.0

* [**Table of Contents**](toc.md)
* **Changelog**

## Changelog

This page documents the changes and updates across versions of the MII Implementation Guide Kerndatensatz Basis. This consolidated changelog combines release notes from four base modules: Person, Treatment Case, Diagnosis, and Procedure.

-------

### Version 2027.0.0

**Date:** 2026-12-15

Changes from the ballot reconciliation of `2027.0.0-ballot`. From this version on, every entry starts with a link to the affected artifact.

#### Documentation

* **Changed:** Dependency updates, aligned with the Meta module: `de.medizininformatikinitiative.kerndatensatz.meta` 2027.0.0-ballot → 2027.0.0, `hl7.fhir.uv.crmi` 2.0.0 → 3.0.0-ballot, `hl7.terminology.r4` 7.1.0 → 7.5.0, `hl7.fhir.uv.extensions.r4` 5.2.0 → 5.4.1. New dependencies for the Specimen profile: `hl7.fhir.eu.laboratory` 2.0.0 and `bfarm.terminologien.icdo3` 2019.0.0, which is only available on the [BfArM ZTS](https://terminologien.bfarm.de) after accepting its download conditions. Modules that depend on Basis and Meta then carry a single CRMI version.
* **Changed:** [MII CS Fall Supplement ActEncounterCode](CodeSystem-mii-cs-fall-supplement-act-encounter-code.md), [MII CS Fall Supplement PatientClass](CodeSystem-mii-cs-fall-supplement-patient-class.md), [MII CS Diagnose Lebensphase Supplement SNOMED](CodeSystem-mii-cs-diagnose-lebensphase-supplement-snomed.md) — now also claim the CRMI ShareableCodeSystem profile. CRMI 3.0.0-ballot no longer requires `CodeSystem.caseSensitive`, which a supplement should not state.

#### Person Module

* **Changed:** [MII PR Person Patient](StructureDefinition-mii-pr-person-patient.md), [MII PR Person Patient (Pseudonymisiert)](StructureDefinition-mii-pr-person-patient-pseudonymisiert.md) — the warning invariant `pat-cnt-2or3-char` on the address slices now checks the `Address.country.extension:countryCode` extension (`iso21090-codedString`, ISO 3166-1 alpha-2) instead of `Address.country`, so `Address.country` may carry other values such as DEÜV country codes. Alpha-3 codes are no longer accepted, because `AddressDeBasis` binds the extension to alpha-2 (**required**). Examples now code the country in the extension. See: [HDB-1069](https://hl7germany.atlassian.net/browse/HDB-1069), [HDB-935](https://hl7germany.atlassian.net/browse/HDB-935)
* **Changed:** [MII PR Person Patient](StructureDefinition-mii-pr-person-patient.md), [MII VS Person Recorded Sex or Gender SNOMED](ValueSet-mii-vs-person-recordedsexorgender-snomed.md) — the binding of `Patient.extension:recordedSexOrGender.extension:value.valueCodeableConcept` to the ValueSet changed from **preferred** to **extensible**. Not breaking, because the extension is new in `2027.0.0-ballot`. See: [HDB-1124](https://hl7germany.atlassian.net/browse/HDB-1124)
* **Added:** [MII CM Person Recorded Sex or Gender SNOMED to Administrative Gender](ConceptMap-mii-cm-person-recordedsexorgender-snomed-administrative-gender.md) — ConceptMap from the SNOMED CT codes of [MII VS Person Recorded Sex or Gender SNOMED](ValueSet-mii-vs-person-recordedsexorgender-snomed.md) to `administrative-gender`. All relationships are qualified (**inexact**, **wider**) instead of equivalent, because recorded sex and administrative gender are different concepts. See: [HDB-1068](https://hl7germany.atlassian.net/browse/HDB-1068)
* **Added:** [MII PR Person Patient](StructureDefinition-mii-pr-person-patient.md) — documentation only: `Patient.birthDate` deliberately stays 0..1, unlike ISiK (1..1 with `data-absent-reason`); the note explains the deviation. See: [HDB-1071](https://hl7germany.atlassian.net/browse/HDB-1071)
* **Changed:** [MII PR Person Vitalstatus](StructureDefinition-mii-pr-person-vitalstatus.md) — documentation only, conformance relaxed: a new Observation instance is no longer required for each vital status assessment. Data integration centres MAY keep only the latest Vital Status Observation per patient (update it, or delete older automatically generated instances), because survival analyses only need the last known alive timepoint; a history MAY still be kept. Vital status SHOULD be documented or updated whenever a newer verified alive timepoint becomes known, including outpatient encounters. The page states that a missing `Patient.deceased[x]` does not mean the patient is alive. Not breaking. See: [HDB-1021](https://hl7germany.atlassian.net/browse/HDB-1021)
* **Added:** [MII PR Person Patient](StructureDefinition-mii-pr-person-patient.md) — optional extension [`patient-sexParameterForClinicalUse`](https://hl7.org/fhir/extensions/StructureDefinition-patient-sexParameterForClinicalUse.html) (`hl7.fhir.uv.extensions.r4`) with Must Support on `value` (coding system and code) and `period`. Not added to the pseudonymised Patient profile or the logical model. See: [HDB-1067](https://hl7germany.atlassian.net/browse/HDB-1067)
* **Changed:** [MII PR Person AllergieUnvertraeglichkeit](StructureDefinition-mii-pr-person-allergieunvertraeglichkeit.md) — two-level bindings on `AllergyIntolerance.code` and `AllergyIntolerance.reaction.manifestation`, to align with IPS, HL7 Europe Base (EHDS) and ISiK: the elements keep their **preferred** bindings to the IPS ValueSets (as in IPS and HL7 Europe Base), and new optional slices `coding:snomed-ct` (0..1, Must Support) are bound **extensible** to the KBV ValueSets `KBV_VS_AllergyIntolerance_Substance_SNOMED_CT` 1.0.0 and `KBV_VS_AllergyIntolerance_Manifestation_SNOMED_CT` 1.0.0 (as in ISiK). The slices are not mandatory, because allergies may be documented with other codes only, for example ATC. New dependency `kbv.all.terminology.allergyintolerance` 1.0.0, which is only available on the [BfArM ZTS](https://terminologien.bfarm.de) after accepting its download conditions. The example now uses a manifestation from the KBV ValueSet. See: [HDB-1073](https://hl7germany.atlassian.net/browse/HDB-1073), [HDB-1019](https://hl7germany.atlassian.net/browse/HDB-1019)
* **Added:** [MII PR Person AllergieUnvertraeglichkeit](StructureDefinition-mii-pr-person-allergieunvertraeglichkeit.md) — optional life-phase extension `http://fhir.de/StructureDefinition/lebensphase` on `AllergyIntolerance.onsetRange` and on `AllergyIntolerance.extension:abatement.valueRange` (`allergyintolerance-abatement`), with Must Support on the Range and the extension's coding, consistent with the Condition profile. Not breaking, because the profile is new in `2027.0.0-ballot`. See: [HDB-1072](https://hl7germany.atlassian.net/browse/HDB-1072)
* **Added:** [MII PR Person Patient](StructureDefinition-mii-pr-person-patient.md), [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — documentation only: new section "Mother and Newborn" on the mother–child relationship (`RelatedPerson`, `MTH`), the optional `Encounter.partOf` from the newborn's to the mother's delivery encounter with a traversal rule, conditional newborn billing cases, multiple pregnancy and multiple birth (`multipleBirth[x]`, twin example) and the HL7 v2 mapping. See: [HDB-1035](https://hl7germany.atlassian.net/browse/HDB-1035), [HDB-1036](https://hl7germany.atlassian.net/browse/HDB-1036)
* **Changed:** [MII LM Person](StructureDefinition-mii-lm-person.md) — `Name.Praefix` is now a BackboneElement with the child elements `Wert` (the prefix) and `ArtdesPraefixes` (its type), because a primitive `string` element cannot have child elements. See: [#96](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/96)
* **Changed:** [MII PR Person Patient](StructureDefinition-mii-pr-person-patient.md) — documentation only: numbers that are not a KVID (warning `kvid-1` from the German base profiles), e.g. older private-insurance contract numbers, SHOULD NOT be given in `identifier:versichertenId`; they MAY be given as another `Patient.identifier`. See: [#93](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/93)

#### Diagnosis Module

* **Changed:** [MII PR Diagnose Condition](StructureDefinition-mii-pr-diagnose-condition.md), [MII LM Diagnose](StructureDefinition-mii-lm-diagnose.md) — **breaking:** the life-phase extension `http://fhir.de/StructureDefinition/lebensphase` moved from `onsetAge`/`abatementAge` to `onsetRange`/`abatementRange` (`Range` added to `onset[x]` and `abatement[x]`), because its context in `de.basisprofil.r4` 1.6.0 does not allow `Age`. `Age` stays allowed without the extension; the logical model mapping follows. The context of the German extension and the HL7 Europe extension `periods-of-life` (which allows `Age`) are being monitored. See: [HDB-1075](https://hl7germany.atlassian.net/browse/HDB-1075)
* **Added:** [MII PR Diagnose Condition](StructureDefinition-mii-pr-diagnose-condition.md) — documentation only: described `extension:Feststellungsdatum` and how it differs from `onset[x]` and `recordedDate`, with an example, and clarified the use of `extension:ReferenzPrimaerdiagnose` (short and definition added). See: [HDB-1020](https://hl7germany.atlassian.net/browse/HDB-1020)
* **Added:** [MII PR Diagnose Condition](StructureDefinition-mii-pr-diagnose-condition.md) — documentation only: note that the recommended contact level for `Condition.encounter` (department contact) is under discussion for ISiK stage 7 and that the MII will follow its outcome. See: [HDB-1012](https://hl7germany.atlassian.net/browse/HDB-1012)
* **Changed:** [MII VS Diagnose ICD-10-GM](ValueSet-mii-vs-diagnose-icd10gm.md), [MII VS Diagnose Alpha-ID](ValueSet-mii-vs-diagnose-alphaid.md) — description made independent of the included annual versions, typos fixed, and the year range removed from `copyright`. No change to the included codes. See: [#82](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/82)
* **Added:** [MII PR Diagnose Condition](StructureDefinition-mii-pr-diagnose-condition.md) — optional extension slice `Ursache` (`http://hl7.org/fhir/StructureDefinition/condition-dueTo`, 0..*, not MS) for a known cause that is not expressed by the ICD-10-GM cross-dagger system (e.g. SNOMED CT-only diagnoses, complications of a procedure or medication), with guidance and an [example](Condition-mii-exa-diagnose-wundinfektion-ursache.md). Cross-dagger pairs keep using `ReferenzPrimaerdiagnose` only. The cross-dagger example in the intro now names `M73.04*`, matching the example resource. See: [#106](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/106)

#### Treatment Case Module

* **Added:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — documentation only: a table of the deliberate cardinality differences to ISiK 6.0.0 for `type:Kontaktebene` and `diagnosis.use.coding:Diagnosetyp`; these cardinalities remain unchanged. See: [HDB-1016](https://hl7germany.atlassian.net/browse/HDB-1016)
* **Changed:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — `Encounter.hospitalization.admitSource` relaxed from 1..1 to 0..1 (Must Support), as in ISiK 6.0.0 and the logical model, because the admission source is often not available in the HL7 v2 feed. Not breaking for existing instances. See: [HDB-1016](https://hl7germany.atlassian.net/browse/HDB-1016), [#53](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/53)
* **Changed:** [MII LM Fall](StructureDefinition-mii-lm-fall.md) — documentation only: corrected the descriptions of **Aufnahmenummer** and **PatientenIdentifikator**, which equated the admission number with the case number (Fallnummer). The admission number identifies a single encounter; the case number identifies the billing case (Account) and is given in `Encounter.account.identifier`, as described in the Encounter profile and ISiK. The profile's translated definitions of `identifier:Aufnahmenummer` were aligned. See: [HDB-1048](https://hl7germany.atlassian.net/browse/HDB-1048)
* **Added:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — documentation only: explains why partial inpatient encounters can use `Encounter.class` `IMP` (with bed allocation, e.g. night clinic) or `SS` (without bed allocation, e.g. day clinic), and that `Encounter.type` and the admission reason identify them as partial inpatient. See: [HDB-1010](https://hl7germany.atlassian.net/browse/HDB-1010)
* **Changed:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — the slice `Encounter.location:Bett` was renamed to `Encounter.location:Bettenstellplatz` and is described as the bed space, i.e. the location where the bed stands, to distinguish it from the bed as a device. Discriminator, cardinality and constraints are unchanged; not breaking, existing instances and implementations are unaffected. See: [HDB-1011](https://hl7germany.atlassian.net/browse/HDB-1011)
* **Added:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — documentation only: DRG main and secondary diagnoses (`principle-DRG`, `secondary-DRG`) and `hospital-main-diagnosis` SHOULD be given on the Account with `ExtensionAbrechnungsDiagnoseProzedur`, as in ISiK, not in `Encounter.diagnosis.use`; `mii-vs-fall-diagnosis-use` is unchanged. See: [HDB-1052](https://hl7germany.atlassian.net/browse/HDB-1052)
* **Changed:** [UML diagram of the Treatment Case module](uml-diagrams.md) — documentation only: added the association from Einrichtungskontakt to Patient (Modul Person) via **Patientenidentifikator** (`Encounter.subject`). See: [HDB-1013](https://hl7germany.atlassian.net/browse/HDB-1013)
* **Added:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — documentation only: clarified that one Account can be referenced by several facility encounters (Einrichtungskontakte), e.g. pre-/post-inpatient encounters or merged readmissions; the Encounter hierarchy figure already shows shared Account references (see [#73](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/73)). See: [HDB-939](https://hl7germany.atlassian.net/browse/HDB-939)
* **Added:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — documentation only: described the two ways to represent a ward, as Location (`location:Station`, `physicalType = wa`) and as Organization (`serviceProvider`), in line with ISiK 6.0.0. See: [HDB-938](https://hl7germany.atlassian.net/browse/HDB-938)
* **Added:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — warning invariant `mii-enc-8`: a finished outpatient encounter (`class` = `AMB`) SHOULD give `period.start`, taken from `ISiK-enc-1` (an error in ISiK). Not breaking, because it is a warning; listed in the differences to ISiK 6.0.0. See: [#84](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/84)
* **Added:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — documentation only: form of the `partOf` reference: Versorgungsstellenkontakt → Abteilungskontakt SHOULD use `partOf.reference`; Abteilungskontakt → Einrichtungskontakt SHOULD as well, and MAY use only `partOf.identifier` when the facility contact is not available as a resource. See: [#43](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/43)
* **Added:** [MII PR Fall Kontakt mit einer Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) — documentation only: the code `billing` (HL7 `diagnosis-role`) SHOULD NOT be used in `Encounter.diagnosis.use`, because billing roles belong to the Account; ISiK 6.0.0 forbids it (`ISiK-enc-8`). `mii-vs-fall-diagnosis-use` is unchanged. See: [HDB-1052](https://hl7germany.atlassian.net/browse/HDB-1052)
* **Added:** [MII CPS Fall CapabilityStatement](CapabilityStatement-mii-cps-fall-capabilitystatement.md) — documentation only: examples for retrieving a whole encounter hierarchy with `part-of`, a chained search (`part-of:Encounter.part-of`) and `_include=Encounter:part-of`, tested with Blaze 1.14.0; the optional `:iterate` modifier is described, but Blaze ignores it. See: [#75](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/75)

#### Procedure Module

* **Added:** [MII PR Prozedur Procedure](StructureDefinition-mii-pr-prozedur-procedure.md) — documentation only: a note on the differences to ISiK 6.0.0 regarding `proc-ISiK-2` (coded category for every coded procedure) and `proc-ISiK-3` (text-only procedure code). The MII invariants `proc-mii-1` and `sct-ops-1` remain unchanged. See: [HDB-1018](https://hl7germany.atlassian.net/browse/HDB-1018)
* **Changed:** [MII PR Prozedur Procedure](StructureDefinition-mii-pr-prozedur-procedure.md) — documentation only: clarified the definition of `bodySite` (SNOMED CT procedure codes usually include body site and laterality precoordinated; `bodySite` SHOULD NOT merely repeat them) and explained why no invariant checks redundant laterality statements. See: [HDB-1077](https://hl7germany.atlassian.net/browse/HDB-1077)
* **Changed:** [MII VS Prozedur OPS](ValueSet-mii-vs-prozedur-ops.md) — description made independent of the included annual versions, typos fixed, and the year range removed from `copyright`. No change to the included codes. See: [#82](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/82)

#### Biobank Module

* **Added:** [MII PR Biobank Specimen Bioprobe Core](StructureDefinition-mii-pr-biobank-specimen-core.md) — moved from the Biobank module to Basis, together with [MII PR Biobank Substance Additiv](StructureDefinition-mii-pr-biobank-substance-additiv.md) and the extensions, value sets and code system they use. Other modules can now derive Specimen profiles without depending on the Biobank package. The profile URLs are unchanged. The extension `mii-ex-biobank-infektiositaetsstatus` from the Biobank ballot is now called [MII EX Biobank Biosafety-Level](StructureDefinition-mii-ex-biobank-biosafety-level.md) and has a new URL.
* **Changed:** [MII PR Biobank Specimen Bioprobe Core](StructureDefinition-mii-pr-biobank-specimen-core.md) — the ICD-O-3 slice of `collection.bodySite` is bound to the topography value set from the BfArM package `bfarm.terminologien.icdo3` instead of the value set of the Oncology module.

#### Terminology Updates

* **Changed:** All SNOMED CT ValueSets and the [terminology manifest](Parameters-mii-param-base-manifest.md) now use the SNOMED CT German Edition `http://snomed.info/sct/11000274103/version/20261115` (November 2026, based on the International Edition of 2026-10-01) instead of the International Edition `http://snomed.info/sct/900000000000207008/version/20260701`, as in the Meta module. Expansions of the intensionally defined SNOMED CT ValueSets may change, because concepts were added, changed or inactivated between 2026-07-01 and 2026-10-01; all SNOMED CT codes used directly in this guide are active in the new version. See: [#110](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/110)

### Version 2027.0.0-ballot

**Date:** 2026-09-10

#### Documentation

* **Added:** General guidance for handling source-system cancellation flags, including resource-specific status mappings, initial-load filtering, later corrections, and filtering for data use. See: [#71](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/71)
* **Changed:** Dependency updates to `de.basisprofil.r4` 1.6.0, `de.medizininformatikinitiative.kerndatensatz.meta` 2027.0.0-ballot, `hl7.terminology.r4` 7.1.0, `hl7.fhir.uv.extensions.r4` 5.2.0, and `hl7.fhir.uv.ips` 2.0.1.

#### Person Module

* **Added:** An AllergyIntolerance profile and corresponding logical-model elements for representing patient-related allergies and intolerances, including the causative substance, clinical status, criticality, and observed reactions.
* **Added:** The Patient profile now includes the FHIR core extensions `patient-birthPlace`, `patient-citizenship`, and `patient-nationality` to represent place of birth, legal citizenship, and nationality in the Person module. See: [#86](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/86)
* **Added:** Patient address guidance now recommends the `countryCode` extension inherited from `AddressDeBasis` for ISO 3166-1 alpha-2 country codes, aligning the coded country representation with HL7 Europe Address (EU). See: [#20](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/20)
* **Added:** The Patient profile now supports repeatable recorded sex or gender statements via the [`individual-recordedSexOrGender`](https://hl7.org/fhir/extensions/StructureDefinition-individual-recordedSexOrGender.html) extension, separately from administrative gender. See: [#81](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/81)
* **Removed:** `ProbandIn` and its child elements from the Person logical model. See: [#90](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/90)

#### Diagnosis Module

* **Added:** The `Condition.bodySite` element now includes the FHIR core extension `http://hl7.org/fhir/StructureDefinition/bodySite` to support a detailed anatomic reference such as a `BodyStructure`. See: [#85](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/85)
* **Changed:** Clarified the mappings for `Condition.onset[x]` and `Condition.abatement[x]`; onset and abatement are now mapped separately and harmonized with ISiK. `Period` remains allowed for backwards compatibility but SHOULD NOT be used. See: [#83](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/83)
* **Changed:** Updated the relationship between diagnoses and contacts in the Diagnosis UML diagram to show the department contact as the currently recommended contact level while retaining the possibility of other contact levels.

#### Treatment Case Module

* **Changed:** Updated the Treatment Case UML model to represent the organizational assignment between care units and departments as an optional many-to-many association.
* **Added:** Guidance for outpatient Encounters covering the three-level Encounter hierarchy, `Encounter.partOf` relationships, and handling of unavailable timestamps. See: [#74](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/74)
* **Changed:** The Encounter hierarchy figure now illustrates how Encounters at each hierarchy level can reference the same Account and share a billing context. See: [#73](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/73)

#### Procedure Module

* **Changed:** Updated the Procedure UML diagram to show the department contact as the currently recommended contact context while retaining the possibility of other contact levels.
* **Added:** The `Procedure.bodySite` element now includes the FHIR core extension `http://hl7.org/fhir/StructureDefinition/bodySite` to support a detailed anatomic reference such as a `BodyStructure`. See: [#85](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/85)

#### Terminology Updates

* **Added:** The new [MII ValueSet Person Recorded Sex or Gender SNOMED](ValueSet-mii-vs-person-recordedsexorgender-snomed.md) is bound with `preferred` strength to `Patient.extension:recordedSexOrGender.extension:value`. It includes SNOMED CT findings related to biological sex and the `Unknown` qualifier value.
* **Updated:** Resources use SNOMED CT version `http://snomed.info/sct/900000000000207008/version/20260701` (July 2026) across modules to ensure stable [ValueSet expansion](http://hl7.org/fhir/R4/valueset.html#expansion)

-------

### Version 2026.0.1

**Date:** 2026-07-20

#### Documentation

* **Added:** A list of conformance statements is available via the [List of Conformance Statements](conformance.md#list-of-conformance-statements)
* **Added:** CapabilityStatements now document example FHIR search queries for supported SearchParameters
* **Added:** Logical model pages now include mapping tables to the corresponding FHIR target structures
* **Added:** CRMI dependency to STU 2 release 2.0.0
* **Added:** Metadata documentation describing the CRMI-based artifact metadata, versioning and package provenance, manifest parameters, and relationship to FAIR Data Maturity Indicators
* **Added:** ImplementationGuide documentation now describes IG parameter settings and expansion parameters
* **Changed:** Must Support flags are applied consistently to relevant sub-elements across profiles, and the [Must Support](must-support.md) documentation now clarifies how complex elements and their marked sub-elements define concrete Server and Client support expectations.
* **Changed:** Improved German wording for conformance verbs and aligned English and German pages for consistent use of RFC 2119 conformance keywords.
* **Changed:** Versioning documentation now clarifies the Calendar Versioning scheme as a SemVer-compatible `YYYY.MINOR.PATCH[-label]` format and documents that published artifacts use the same version as the IG package

#### Terminology Updates

* **Added:** ICD-10-GM 2026, OPS 2026, and Alpha-ID 2026 versions to respective ValueSet definitions [#67](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/67), [#66](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/66)

#### Person Module

* **Added:** Profile [Patient Pseudonymized](StructureDefinition-mii-pr-person-patient-pseudonymisiert.md): Added optional `type.coding` sub-slice `mr` (`http://terminology.hl7.org/CodeSystem/v2-0203|MR`) to `PseudonymisierterIdentifier`. When the pseudonym replaces a Medical Record Number, this code SHOULD be set to allow site-independent discovery of the pseudonymized identifier. See: [#63](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/63)

#### Treatment Case Module

* **Added:** Clarified `Encounter.location` slicing and semantics in the documentation. See: [#62](https://github.com/medizininformatik-initiative/kerndatensatzmodul-fall/issues/62)
* **Added:** Documented that servers SHOULD support the `account:identifier` search modifier to enable searching all Encounters belonging to a billing case by Fallnummer. See: [#68](https://github.com/medizininformatik-initiative/kerndatensatz-basis/issues/68)
* **Removed:** Self-published R5 backport extensions for planned encounter start and end dates (previously `mii-ex-fall-planned-start-date` and `mii-ex-fall-planned-end-date`). These extensions are now provided by the official `hl7.fhir.uv.xver-r5.r4` dependency

-------

### Version 2026.0.0

**Date:** 2025-12-13

#### Module Consolidation

* **Consolidated Implementation Guide:** The four base modules (Person, Treatment Case, Diagnosis, and Procedure) have been consolidated into a single Implementation Guide
* **Package ID:** `de.medizininformatikinitiative.kerndatensatz.base`

#### Terminology Updates

* **Updated:** Resources use SNOMED CT version `http://snomed.info/sct/900000000000207008/version/20250701` (July 2025) across modules to ensure stable [ValueSet expansion](http://hl7.org/fhir/R4/valueset.html#expansion)

#### Example Consolidation

* **Unified Test Data Bundle:** Example resources have been consolidated into a comprehensive test data bundle
* **Cross-Module Examples:** Examples now demonstrate relationships and references across all four modules

#### Diagnosis Module

* **Changed:** Updated guidance on Condition.encounter usage to align with gematik ISiK recommendations (Information Systems in Hospitals)
* **Changed:** Condition.encounter SHOULD now reference an Encounter at the "Abteilungskontakt" (department contact) level
* **Note:** This represents a change from previous versions where Encounter.diagnosis was the primary linkage method

#### Treatment Case Module

* **Changed:** Updated guidance on billing case context (Abrechnungsfallkontext) and Account references based on gematik ISiK specification
* **Changed:** Enhanced documentation differentiating between Aufnahmenummer (admission number) and Fallnummer (case number)
* **Changed:** Clarified that Fallnummer identifies the billing case (Account) and should be provided as logical reference in `Encounter.account.identifier`
* **Changed:** Each Encounter SHOULD have its own unique Aufnahmenummer in `Encounter.identifier:Aufnahmenummer`

#### Procedure Module

* **Changed:** Added guidance recommending use of `Procedure.encounter` to establish encounter context, aligned with Condition module recommendations

#### Person Module

* **Added:** ValueSet MII VS Person ICD-10-WHO published under MII Canonical URL for causes of death coding

-------

### Version 2025.0.1

#### Person Module

**Date:** 2025-10-08

* **Added**: Profile [Patient Pseudonymized](StructureDefinition-mii-pr-person-patient-pseudonymisiert.md) now contains an optional identifier for masked health insurance ID under `Patient.identifier`
* **Changed**: ValueSet MII_VS_Person_ICD10WHO was [retired](http://hl7.org/fhir/R4/codesystem-publication-status.html#publication-status-retired) as redundant. The ICD-10-WHO CodeSystem already references an implicit ICD-10-WHO ValueSet via `CodeSystem.valueSet`. See: [#86](https://github.com/medizininformatik-initiative/kerndatensatzmodul-person/issues/86)
* **Changed**: Dependency updated to [de.basisprofil.r4 1.5.4](https://simplifier.net/packages/de.basisprofil.r4/1.5.4). This release of the FHIR Base Profiles contains a fix for the kvid-2 invariant applied to `Patient.identifier:versichertenId.type` in the Patient profile

#### Treatment Case Module

**Date:** 2025-10-28

* **Changed**: `Encounter.location` now allows specification of former encounter locations. See: [#79](https://github.com/medizininformatik-initiative/kerndatensatzmodul-fall/issues/79)

#### Diagnosis Module

**Date:** 2025-10-20

* **Added**: `Condition.onsetAge` - The data type `Age` can now be used under `Condition.onset[x]`. See: [#78](https://github.com/medizininformatik-initiative/kerndatensatzmodul-diagnose/issues/78)
* **Changed**: `Condition.bodySite` - Cardinality of the SNOMED-Coding slice changed from 1..1 to 0..1. See: [#75](https://github.com/medizininformatik-initiative/kerndatensatzmodul-diagnose/issues/75)
* **Added**: New ValueSets and bindings for ICD-10-GM (Canonical URL: `https://www.medizininformatik-initiative.de/fhir/core/modul-diagnose/ValueSet/mii-vs-diagnose-icd10gm`) and AlphaID (Canonical URL: `https://www.medizininformatik-initiative.de/fhir/core/modul-diagnose/ValueSet/mii-vs-diagnose-alphaid`), which can be expanded using the MII terminology server (https://www.ontoserver.mii-termserv.de/) enabling enhanced validation
* **Updated**: CapabilityStatement now contains requirement documentation for search parameters `_count` and `_summary`

#### Procedure Module

**Date:** 2025-10-22

* **Added**: `Procedure.bodySite` - Now contains optional SNOMED-Coding slice, adopting the modeling from the Diagnosis module's `Condition.bodySite`
* **Added**: ValueSet and binding for OPS (Canonical URL: `https://www.medizininformatik-initiative.de/fhir/core/modul-prozedur/ValueSet/mii-vs-prozedur-ops`). This can be expanded using the MII terminology server (https://www.ontoserver.mii-termserv.de/) enabling enhanced validation
* **Added**: CapabilityStatement now contains requirement documentation for search parameters `_count` and `_summary`

-------

### Version 2025.0.0

#### Person Module

**Date:** 2024-12-06

* **Updated**: Dependency on de.basisprofil.r4 updated to version 1.5.0 
* This changes the [Patient](StructureDefinition-mii-pr-person-patient.md) profile in the `Patient.identifier` element: Statutory and private health insurance numbers now use a unified identifier profile [IdentifierKvid10](https://simplifier.net/packages/de.basisprofil.r4/1.5.0/files/2461154). `Patient.identifier.type` MUST be changed to `KVZ10` for health insurance numbers. The previously used codes `GKV` and `PKV` for `Patient.identifier.type` have the status `retired` (see [CodeSystem IdentifierTypeDeBasis](https://simplifier.net/packages/de.basisprofil.r4/1.5.0/files/2461165)). Patient resources from version 2024 remain valid but SHOULD switch to the new identifier
 
* **Retired**: The ResearchSubject profile was [retired](http://hl7.org/fhir/R4/codesystem-publication-status.html#publication-status-retired). Starting with version 2025.0.0, this profile is published and developed in the Study module. Implementations SHOULD switch to the modeling from the Study module
* **Removed**: CodeSystem ICD-10-WHO v2019 and v2016 were removed. These can now be obtained via the MII Terminology Service (SU-TermServ): https://www.ontoserver.mii-termserv.de/
* **Removed**: Search parameters from this module were removed. SearchParameter resources are now centrally managed in the Meta module
* **Enhanced**: Profiles contain additional descriptions and translations for implementers and the Research Data Portal for Health (FDPG)

#### Treatment Case Module

**Date:** 2024-12-10

* **Updated**: Dependency on de.basisprofil.r4 updated to version 1.5.0. This change has no impact on implementations of this module
* **Enhanced**: Profiles contain additional descriptions and translations for implementers and the Research Data Portal for Health (FDPG)
* **Removed**: Search parameters from this module removed. SearchParameter resources are now centrally managed in the Meta module
* **Changed**: Cardinality of `Encounter.period` in the [Encounter](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) profile from 1..1 to 0..1 to represent planned encounters where the actual time period is still unknown. See: [#56](https://github.com/medizininformatik-initiative/kerndatensatzmodul-fall/issues/56)
* **Added**: Constraints now check the presence of start and end times (`Encounter.period`) depending on the status of an encounter
* **Added**: Extension of the Encounter profile with two extensions for planned start and end dates in `Encounter.extension`
* **Fixed**: Correction of ValueSet binding on element `Encounter.serviceType.coding:ErweiterterFachabteilungsschluessel` to [http://fhir.de/ValueSet/dkgev/Fachabteilungsschluessel-erweitert](https://simplifier.net/packages/de.basisprofil.r4/1.4.0/files/656779)
* **Enhanced**: Must-Support FHIR data elements in the Encounter profile now contain extended descriptions under 'Short description' and 'Definition'
* **Added**: `Encounter.diagnosis.use` now has ValueSet binding to `https://www.medizininformatik-initiative.de/fhir/core/modul-fall/ValueSet/mii-vs-fall-diagnosis-use`
* **Changed**: In `Encounter.location` slices for room, bed, station - cardinality of elements `Encounter.location.location.identifier` and `Encounter.location.location.display` changed from 1..1 to 0..1
* **Removed**: MustSupport labels removed from `Encounter.location` and `Encounter.serviceProvider`

#### Diagnosis Module

**Date:** 2024-12-09

* **Updated**: Dependency on de.basisprofil.r4 updated to [version 1.5.0](https://simplifier.net/packages/de.basisprofil.r4/1.5.0). This change has no impact on implementations of this module
* **Removed**: `Condition.code` and `Condition.bodySite` ICD-O-3 slices removed. These are now defined by the Oncology module
* **Enhanced**: Profiles contain additional descriptions and translations for implementers and the Research Data Portal for Health (FDPG)
* **Removed**: Search parameters from this module removed. SearchParameter resources are now centrally managed in the Meta module
* **Updated**: Resources use SNOMED CT version `http://snomed.info/sct/900000000000207008/version/20240701` across modules to ensure stable [ValueSet expansion](http://hl7.org/fhir/R4/valueset.html#expansion)
* **Added**: `Condition.verificationStatus` now has MustSupport label. See: [#64](https://github.com/medizininformatik-initiative/kerndatensatzmodul-diagnose/issues/64)

#### Procedure Module

**Date:** 2024-12-09

* **Updated**: Dependency on de.basisprofil.r4 updated to [version 1.5.0](https://simplifier.net/packages/de.basisprofil.r4/1.5.0). This change has no impact on implementations of this module
* **Enhanced**: Profiles contain additional descriptions and translations for implementers and the Research Data Portal for Health (FDPG)
* **Removed**: Search parameters from this module removed. SearchParameter resources are now centrally managed in the Meta module
* **Removed**: CodeSystem resources for Operations and Procedure Code (OPS) were removed. These can now be obtained via the MII Terminology Service (SU-TermServ): https://www.ontoserver.mii-termserv.de/
* **Updated**: Resources use SNOMED CT version `http://snomed.info/sct/900000000000207008/version/20240701` across modules to ensure stable [ValueSet expansion](http://hl7.org/fhir/R4/valueset.html#expansion)

-------

### Version 2024.0.1

#### Treatment Case Module

**Date:** 2024-04-17

* **Fixed**: Correction of version parameters in conformance resources. In the previously published package, `StructureDefinition.version` did not uniformly match the package version. See: [#51](https://github.com/medizininformatik-initiative/kerndatensatzmodul-fall/issues/51)

-------

### Version 2024.0.0

All modules adopted [Calendar Versioning (CalVer)](https://calver.org/) following the YYYY.MINOR.PATCH scheme, establishing an annual release cycle.

#### Person Module

**Date:** 2024-04-16

* **Changed**: Versioning scheme changed to [Calendar Versioning (CalVer)](https://calver.org/) with schema YYYY.MINOR.PATCH
* **Standardized**: Naming of conformance resources and example instances follows uniform [MII naming conventions](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Namenskonventionen-f%C3%BCr-FHIR%E2%80%90Ressourcen-in-der-MII)
* **Updated**: Resources use SNOMED CT version `http://snomed.info/sct/900000000000207008/version/20230731` across modules to ensure stable ValueSet expansion
* **Changed**: In the [Patient](StructureDefinition-mii-pr-person-patient.md) profile, all min 1.. cardinalities were removed
* **Added**: Profile [Patient Pseudonymized](StructureDefinition-mii-pr-person-patient-pseudonymisiert.md) is new since version 1.0. Compared to previously published versions, all 0..0 cardinalities were removed. Also, no pseudonymization rules are prescribed by the profile anymore. The exact pseudonymization rules within the Medical Informatics Initiative are still being developed and may be applied in a later version of the profile. Consequently, the following invariants were removed: 
* 'GeburtsdatumRundenAufQuartal' on **Patient.birthDate**
* 'TodesdatumKeineZeitangabe' on **Patient.deceasedDateTime**
* 'PostleitzahlEinschraenkung' on **Patient.address.postalCode**
 
* **Added**: New profile [Cause of Death](StructureDefinition-mii-pr-person-todesursache.md) for representing cause of death using ICD-10-WHO
* **Changed**: Data types in the logical model were adjusted to match the data types of elements in the FHIR profile to which they are mapped

#### Treatment Case Module

**Date:** 2024-03-28

* **Changed**: Versioning scheme changed to [Calendar Versioning (CalVer)](https://calver.org/)
* **Standardized**: Naming of conformance resources and example instances follows uniform MII naming conventions
* **Updated**: Requirement documentation now uses keywords according to [RFC-2119](https://datatracker.ietf.org/doc/html/rfc2119)
* **Updated**: Dependency changed from [version 0.9.13](https://simplifier.net/packages/de.basisprofil.r4/0.9.13) to [version 1.4.0](https://simplifier.net/packages/de.basisprofil.r4/1.4.0) of the FHIR Base Profiles
* **Breaking Changes** when switching from version 1.0 to version 2.0 (2024.0.0): 
* Admission reason was specified under `Encounter.reasonCode` in version 1.0. Now recorded via [Extension from German FHIR Base Profiles](https://simplifier.net/packages/de.basisprofil.r4/1.4.0/files/656695) in element `Encounter.extension:Aufnahmegrund`
* ValueSet binding on element `Encounter.identifier.type` for admission number extended with code [v2-0203#VN](https://simplifier.net/resolve?scope=hl7.fhir.r4.core@4.0.1&filepath=package/CodeSystem-v2-0203.json)
* Under `Encounter.location` there is now a specification of how information about room, bed and station locations can OPTIONALLY be represented
* In version 1.0, `Encounter.diagnosis.use` was OPTIONAL when specifying a diagnosis. New in this version is the division of `Encounter.diagnosis.use.coding` into diagnosis type and diagnosis subtype, of which at least one MUST be present
* In version 1.0, `Encounter.serviceType` only contained a specification for the department code. This has been extended in this version to include the extended department code
 

#### Diagnosis Module

**Date:** 2024-04-16

* **Changed**: Versioning scheme changed to [Calendar Versioning (CalVer)](https://calver.org/)
* **Standardized**: Naming of conformance resources and example instances follows uniform MII naming conventions
* **Updated**: Resources use SNOMED CT version `http://snomed.info/sct/900000000000207008/version/20230731` for stable ValueSet expansion
* **Updated**: Requirement documentation now uses keywords according to [RFC-2119](https://datatracker.ietf.org/doc/html/rfc2119)
* **Updated**: Dependency changed from [version 0.9.13](https://simplifier.net/packages/de.basisprofil.r4/0.9.13) to [version 1.4.0](https://simplifier.net/packages/de.basisprofil.r4/1.4.0) of the FHIR Base Profiles
* **Breaking Changes** when switching from version 1.0 to version 2.0 (2024.0.0): 
* For double/multiple coded ICD codes, representation of code components MUST be done via separate Condition resources
* Linking of Condition resources MUST be done via the [Extension: Condition Related](http://hl7.org/fhir/StructureDefinition/condition-related)
* Any present multiple coding indicator (`*`, `†`, `!`) MUST be separated from the ICD code and recorded in the [Extension: Multiple Coding Indicator for ICD-10-GM](https://simplifier.net/packages/de.basisprofil.r4/1.4.0/files/656614)
* The canonical URL for the ICD-10-GM CodeSystem was changed from `http://fhir.de/CodeSystem/dimdi/icd-10-gm` to `http://fhir.de/CodeSystem/bfarm/icd-10-gm`. The current canonical URL MUST be used in the `Condition.code.coding.system` element for ICD-10-GM codes
 
* **Added**: In the [Diagnosis](StructureDefinition-mii-pr-diagnose-condition.md) profile, elements `Condition.code.coding` and `Condition.bodySite.coding` were each extended with an OPTIONAL slice for ICD-O-3
* **Added**: In the profile under `Condition.extension('http://hl7.org/fhir/StructureDefinition/condition-assertedDate')` there is now an extension for specifying the assertion date of a diagnosis
* **Added**: In the profile under `Condition.onsetPeriod.(start|end).extension` there is now OPTIONALLY a specification for indicating the life phase as a code via extension, from which a patient has or no longer has a disease
* **Added**: Module was extended with SearchParameter resources enabling search for ICD-10-GM codes in combination with multiple coding indicators, laterality and diagnostic certainty

#### Procedure Module

**Date:** 2024-04-16

* **Changed**: Versioning scheme changed to [Calendar Versioning (CalVer)](https://calver.org/)
* **Standardized**: Naming of conformance resources and example instances follows uniform MII naming conventions
* **Updated**: Resources use SNOMED CT version `http://snomed.info/sct/900000000000207008/version/20230731` for stable ValueSet expansion
* **Updated**: Requirement documentation now uses keywords according to [RFC-2119](https://datatracker.ietf.org/doc/html/rfc2119)
* **Updated**: Dependency changed from [version 0.9.13](https://simplifier.net/packages/de.basisprofil.r4/0.9.13) to [version 1.4.0](https://simplifier.net/packages/de.basisprofil.r4/1.4.0) of the FHIR Base Profiles
* **Breaking Changes** when switching from version 1.0 to version 2.0 (2024.0.0): 
* The canonical URL for the OPS CodeSystem was changed from `http://fhir.de/CodeSystem/dimdi/ops` to `http://fhir.de/CodeSystem/bfarm/ops`. The current canonical URL MUST be used in the `Procedure.code.coding.system` element for OPS codes
 
* **Breaking Change**: In ValueSet MII_VS_Prozedur_OpsKategorien_SNOMEDCT, an inactive SNOMED code `103693007 |Diagnostic procedure (procedure)|` was replaced by `165197003 |Diagnostic assessment (procedure)|`. The ValueSet is used on `Procedure.category.coding`. If the inactive code was previously implemented in version 1.0 of this module, this code MUST be changed when switching to version 2.0 (2024.0.0) of the Procedure module

-------

### Versioning Scheme

Starting with version 2024.0.0, all modules use [Calendar Versioning (CalVer)](https://calver.org/) following the YYYY.MINOR.PATCH scheme:

* **YYYY** (Year version): Indicates the year in which the core dataset module is applied
* **MINOR**: Released when introducing new features, extensions or substantial changes
* **PATCH**: Includes bugfixes or textual corrections

This establishes an annual release cycle aligned across all base modules.

