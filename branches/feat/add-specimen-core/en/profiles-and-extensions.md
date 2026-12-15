# Profiles and Extensions - MII Implementation Guide Core Dataset Base v2027.0.0-ballot

* [**Table of Contents**](toc.md)
* **Profiles and Extensions**

## Profiles and Extensions

### Profiles

The following profiles have been defined for this implementation guide. They are organized by module to support the MII core dataset requirements.

#### Person Module Profiles

* [MII PR Person Patient](StructureDefinition-mii-pr-person-patient.md) - Patient demographics and administrative information
* [MII PR Person Patient Pseudonymisiert](StructureDefinition-mii-pr-person-patient-pseudonymisiert.md) - Pseudonymized patient for research use
* [MII PR Person Vitalstatus](StructureDefinition-mii-pr-person-vitalstatus.md) - Vital status observation
* [MII PR Person Todesursache](StructureDefinition-mii-pr-person-todesursache.md) - Cause of death observation

#### Treatment Case Module Profiles

* [MII PR Fall Kontakt Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) - Encounter/contact with healthcare facility

#### Diagnosis Module Profiles

* [MII PR Diagnose Condition](StructureDefinition-mii-pr-diagnose-condition.md) - Diagnosis/condition

#### Procedure Module Profiles

* [MII PR Prozedur Procedure](StructureDefinition-mii-pr-prozedur-procedure.md) - Procedure/intervention

#### Biobank Module Profiles

* [MII PR Biobank Specimen Bioprobe Core](StructureDefinition-mii-pr-biobank-specimen-core.md) - Base profile for specimens, from which modules derive their own profiles
* [MII PR Biobank Substance Additiv](StructureDefinition-mii-pr-biobank-substance-additiv.md) - Additive added to a specimen

-------

### Extensions

The following [extensions](http://hl7.org/fhir/R4/extensibility.html) have been defined as part of the MII Implementation Guide.

#### Treatment Case Module Extensions

* [R5: The planned start date/time (or admission date) of the encounter](https://hl7.org/fhir/uv/xver-r5.r4/0.1.0/StructureDefinition-ext-R5-Encounter.plannedStartDate.html) - Planned start date for encounter
* [R5: The planned end date/time (or discharge date) of the encounter](https://hl7.org/fhir/uv/xver-r5.r4/0.1.0/StructureDefinition-ext-R5-Encounter.plannedEndDate.html) - Planned end date for encounter

#### Procedure Module Extensions

* [MII EX Prozedur Durchfuehrungsabsicht](StructureDefinition-mii-ex-prozedur-durchfuehrungsabsicht.md) - Procedure intent

#### Biobank Module Extensions

* [MII EX Biobank Ebene](StructureDefinition-mii-ex-biobank-ebene.md) - Level in the specimen hierarchy
* [MII EX Biobank Biosafety-Level](StructureDefinition-mii-ex-biobank-biosafety-level.md) - Biosafety level required to process the specimen
* [MII EX Biobank Einstellung Blutversorgung](StructureDefinition-mii-ex-biobank-einstellung-blutversorgung.md) - Time of blood supply cessation during collection
* [MII EX Biobank Temperaturbedingungen](StructureDefinition-mii-ex-biobank-temperaturbedingungen.md) - Temperature conditions during processing or storage
* [R5: Specimen.feature](https://hl7.org/fhir/uv/xver-r5.r4/0.1.0/StructureDefinition-ext-R5-Specimen.feature.html) - Physical feature or landmark on the specimen

-------

For a complete listing of all artifacts (profiles, extensions, value sets, etc.), see the [Artifacts Overview](artifacts.md).

For the conceptual data models, see [Logical Models](logical-models.md).

