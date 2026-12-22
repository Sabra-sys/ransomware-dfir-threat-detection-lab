# Incident timeline

Date: 22 December 2026. Two separate simulation runs; do not merge PIDs or infer cross-run causality.

## Procmon — VM displayed local time

| Time | Observation |
|---|---|
| 01:22:35 | MainStarter.exe starts |
| 01:22:40.4364037 | cmd.exe enumerates existing .wk entries |
| 01:22:44.5743335 | MainStarter.exe writes 5,625,856 bytes to 1066040615.cxr |
| 01:22:49 | Test document writes begin in observed export |
| 01:23:16 | MainStarter.exe ends |
| 01:24:31.8447783 | First observed .wk write by 707226255.cxr |
| 01:24:47.3837030 | Last observed .wk write |

## Sysmon — UTC

| Time | Observation |
|---|---|
| 10:21:16.988 | Scenario process starts |
| 10:21:34.366 | .wk creation and corresponding original deletion recorded with matching ProcessGuid |

Existing .wk entries at the beginning of the Procmon capture may be remnants of an earlier run. No initial compromise or encryption algorithm was established.
