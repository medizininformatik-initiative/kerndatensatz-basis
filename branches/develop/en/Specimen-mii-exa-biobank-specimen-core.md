# MII EXA Biobank Specimen Core - MII Implementation Guide Core Dataset Base v2027.0.0-ballot

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MII EXA Biobank Specimen Core**

## Example Specimen: MII EXA Biobank Specimen Core

-------

**English**

-------

Profile: [MII PR Biobank Specimen Bioprobe Core](StructureDefinition-mii-pr-biobank-specimen-core.md) version: 2027.0.0-ballot

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

**MII EX Biobank Ebene**: [MII CS Biobank Probenebene: PRIMÄRPROBE](CodeSystem-mii-cs-biobank-probenebene.md#mii-cs-biobank-probenebene-PRIM.196RPROBE) (Primärprobe)

**identifier**: `https://biobank.uk-musterstadt.de/fhir/sid/proben`/12345

**status**: Available

**type**: Venous blood specimen (specimen)

**subject**: [Maja Julia Van-der-Dussen (official) Female, DoB: 1998-09-19 ( Medical record number: 42285243 (use: usual))](Patient-mii-exa-person-patient-1.md)

**receivedTime**: 2018-06-07 16:00:00+0100

### Collections

| | | | |
| :--- | :--- | :--- | :--- |
| - | **Collected[x]** | **BodySite** | **FastingStatus[x]** |
| * | 2018-06-07 15:54:00+0100 | Structure of antecubital vein (body structure) | Not Given - Patient was not asked at the time of the procedure. |

> **processing****MII EX Biobank Temperaturbedingungen**: 15-25 °C**procedure**: Storage of specimen (procedure)**time**: 2018-06-07 15:54:00+0100 --> 2018-06-07 16:27:00+0100

> **processing****MII EX Biobank Temperaturbedingungen**: 15-25 °C**procedure**: Specimen centrifugation (procedure)**time**: 2018-06-07 16:27:00+0100 --> 2018-06-07 16:37:00+0100

### Containers

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| - | **Type** | **Capacity** | **SpecimenQuantity** | **Additive[x]** |
| * | Evacuated blood collection tube (physical object) | 10 mL (Details: UCUM codemL = 'mL') | 10 mL (Details: UCUM codemL = 'mL') | [Substance Heparin (substance)](Substance-mii-exa-biobank-substance-heparin.md) |



## Resource Content

```json
{
  "resourceType" : "Specimen",
  "id" : "mii-exa-biobank-specimen-core",
  "meta" : {
    "extension" : [{
      "extension" : [{
        "url" : "packageId",
        "valueId" : "de.medizininformatikinitiative.kerndatensatz.base"
      },
      {
        "url" : "version",
        "valueString" : "2027.0.0-ballot"
      },
      {
        "url" : "uri",
        "valueUri" : "https://www.medizininformatik-initiative.de/fhir/modul-base"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/package-source"
    }],
    "profile" : ["https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/SpecimenCore|2027.0.0-ballot"],
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
  },
  "extension" : [{
    "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/mii-ex-biobank-ebene",
    "valueCoding" : {
      "system" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/CodeSystem/mii-cs-biobank-probenebene",
      "code" : "PRIMÄRPROBE",
      "display" : "Primärprobe"
    }
  }],
  "identifier" : [{
    "system" : "https://biobank.uk-musterstadt.de/fhir/sid/proben",
    "value" : "12345"
  }],
  "status" : "available",
  "type" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "122555007",
      "display" : "Venous blood specimen (specimen)"
    }]
  },
  "subject" : {
    "reference" : "Patient/mii-exa-person-patient-1"
  },
  "receivedTime" : "2018-06-07T16:00:00+01:00",
  "collection" : {
    "collectedDateTime" : "2018-06-07T15:54:00+01:00",
    "bodySite" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "128553008",
        "display" : "Structure of antecubital vein (body structure)"
      }]
    },
    "fastingStatusCodeableConcept" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0916",
        "code" : "NG",
        "display" : "Not Given - Patient was not asked at the time of the procedure."
      }]
    }
  },
  "processing" : [{
    "extension" : [{
      "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/Temperaturbedingungen",
      "valueRange" : {
        "low" : {
          "value" : 15,
          "unit" : "°C",
          "system" : "http://unitsofmeasure.org",
          "code" : "Cel"
        },
        "high" : {
          "value" : 25,
          "unit" : "°C",
          "system" : "http://unitsofmeasure.org",
          "code" : "Cel"
        }
      }
    }],
    "procedure" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "1186936003",
        "display" : "Storage of specimen (procedure)"
      }]
    },
    "timePeriod" : {
      "start" : "2018-06-07T15:54:00+01:00",
      "end" : "2018-06-07T16:27:00+01:00"
    }
  },
  {
    "extension" : [{
      "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/Temperaturbedingungen",
      "valueRange" : {
        "low" : {
          "value" : 15,
          "unit" : "°C",
          "system" : "http://unitsofmeasure.org",
          "code" : "Cel"
        },
        "high" : {
          "value" : 25,
          "unit" : "°C",
          "system" : "http://unitsofmeasure.org",
          "code" : "Cel"
        }
      }
    }],
    "procedure" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "73373003",
        "display" : "Specimen centrifugation (procedure)"
      }]
    },
    "timePeriod" : {
      "start" : "2018-06-07T16:27:00+01:00",
      "end" : "2018-06-07T16:37:00+01:00"
    }
  }],
  "container" : [{
    "type" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "706052002",
        "display" : "Evacuated blood collection tube (physical object)"
      }]
    },
    "capacity" : {
      "value" : 10,
      "unit" : "mL",
      "system" : "http://unitsofmeasure.org",
      "code" : "mL"
    },
    "specimenQuantity" : {
      "value" : 10,
      "unit" : "mL",
      "system" : "http://unitsofmeasure.org",
      "code" : "mL"
    },
    "additiveReference" : {
      "reference" : "Substance/mii-exa-biobank-substance-heparin"
    }
  }]
}

```
