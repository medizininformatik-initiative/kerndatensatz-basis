This markdown file is for AI - see llms.txt

# Profile und Extensions - MII Implementation Guide Core Dataset Base v2027.0.0

## Profile und Extensions

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

### Profile

Die folgenden Profile wurden für diesen Implementierungsleitfaden definiert. Sie sind nach Modulen organisiert, um die MII-Kerndatensatz-Anforderungen zu dokumentieren.

#### Modul Person Profile

* [MII PR Person Patient](StructureDefinition-mii-pr-person-patient.md) - Patientendemografie und administrative Informationen
* [MII PR Person Patient Pseudonymisiert](StructureDefinition-mii-pr-person-patient-pseudonymisiert.md) - Pseudonymisierter Patient für Forschungszwecke
* [MII PR Person Vitalstatus](StructureDefinition-mii-pr-person-vitalstatus.md) - Vitalstatus-Observation
* [MII PR Person Todesursache](StructureDefinition-mii-pr-person-todesursache.md) - Todesursachen-Condition

#### Modul Fall Profile

* [MII PR Fall Kontakt Gesundheitseinrichtung](StructureDefinition-mii-pr-fall-kontakt-gesundheitseinrichtung.md) - Kontakt mit Gesundheitseinrichtung

#### Modul Diagnose Profile

* [MII PR Diagnose Condition](StructureDefinition-mii-pr-diagnose-condition.md) - Diagnose/Erkrankung

#### Modul Prozedur Profile

* [MII PR Prozedur Procedure](StructureDefinition-mii-pr-prozedur-procedure.md) - Prozedur/Intervention

#### Modul Biobank Profile

* [MII PR Biobank Specimen Bioprobe Core](StructureDefinition-mii-pr-biobank-specimen-core.md) - Basisprofil für Bioproben, von dem Module eigene Profile ableiten
* [MII PR Biobank Substance Additiv](StructureDefinition-mii-pr-biobank-substance-additiv.md) - Additiv, das einer Probe hinzugefügt wird

-------

### Extensions

Die folgenden [Extensions](http://hl7.org/fhir/R4/extensibility.html) wurden als Teil des MII-Implementierungsleitfadens definiert.

#### Modul Fall Extensions

* [R5: The planned start date/time (or admission date) of the encounter](https://hl7.org/fhir/uv/xver-r5.r4/0.1.0/StructureDefinition-ext-R5-Encounter.plannedStartDate.html) - Geplantes Startdatum für einen Kontakt
* [R5: The planned end date/time (or discharge date) of the encounter](https://hl7.org/fhir/uv/xver-r5.r4/0.1.0/StructureDefinition-ext-R5-Encounter.plannedEndDate.html) - Geplantes Enddatum für einen Kontakt

#### Modul Prozedur Extensions

* [MII EX Prozedur Durchfuehrungsabsicht](StructureDefinition-mii-ex-prozedur-durchfuehrungsabsicht.md) - Durchführungsabsicht der Prozedur

#### Modul Biobank Extensions

* [MII EX Biobank Ebene](StructureDefinition-mii-ex-biobank-ebene.md) - Ebene in der Probenhierarchie
* [MII EX Biobank Biosafety-Level](StructureDefinition-mii-ex-biobank-biosafety-level.md) - Für die Verarbeitung der Probe erforderliches Biosafety-Level
* [MII EX Biobank Einstellung Blutversorgung](StructureDefinition-mii-ex-biobank-einstellung-blutversorgung.md) - Zeitpunkt der Einstellung der Blutversorgung während der Entnahme
* [MII EX Biobank Temperaturbedingungen](StructureDefinition-mii-ex-biobank-temperaturbedingungen.md) - Temperaturbedingungen bei Verarbeitung oder Lagerung
* [R5: Specimen.feature](https://hl7.org/fhir/uv/xver-r5.r4/0.1.0/StructureDefinition-ext-R5-Specimen.feature.html) - Physisches Merkmal der Probe

-------

Eine vollständige Auflistung aller Artefakte (Profile, Extensions, ValueSets usw.) finden Sie in der [Artefakt-Übersicht](artifacts.md).

Für die konzeptionellen Datenmodelle siehe [Logische Modelle](logical-models.md).

