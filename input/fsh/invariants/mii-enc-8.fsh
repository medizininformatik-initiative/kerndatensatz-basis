Invariant: mii-enc-8
Description: "Abgeschlossene, ambulante Kontakte SOLLTEN einen Start-Zeitpunkt angeben"
Severity: #warning
Expression: "status = 'finished' and class.code = 'AMB' implies period.start.exists()"
