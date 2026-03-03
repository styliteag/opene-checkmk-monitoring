# Open-E JovianDSS Checkmk Monitoring

Integration von **Open-E JovianDSS** in **Checkmk** über die REST API – ohne zusätzlichen Agenten auf dem Storage-System.

## Was wird überwacht?

- **Filesystems** – Belegung und Trends aller Pools und Volumes
- **Netzwerk-Interfaces** – Durchsatz, Fehler und Status
- **CPU-Auslastung** – Last und Prozessornutzung
- **IPMI Sensoren** – Lüfterdrehzahlen und Temperaturen
- **Heartbeat CRM** – Cluster-Status und Ressourcen
- **Kompression/Deduplikation** – Ratios der einzelnen Volumes

## Voraussetzungen

- **Checkmk-Server** mit Netzwerkzugriff auf das Open-E System
- **Open-E JovianDSS** mit aktivierter REST API (Port 82)
- `curl` und `python3` auf dem Checkmk-Server

## Schnellstart

### 1. REST API auf Open-E aktivieren

In der Web-Oberfläche unter **System Settings → REST API access**:
- Enable REST API access
- Port: `82`
- Access restriction: `Read-only`
- Username und Password festlegen

### 2. API-Zugriff testen

```bash
curl -k -s -X GET \
  -u admin:DEIN_PASSWORT \
  -H 'Content-Type: application/json' \
  https://OPEN-E-IP:82/api/v3/monitoring/check-mk \
  | python3 -c 'import json,sys;obj=json.load(sys.stdin);print(obj["data"]["output"]);'
```

### 3. In Checkmk einrichten

1. Host anlegen unter **Setup → Hosts → Create host**
2. Unter **Setup → Agents → Other integrations → Custom integrations** eine neue Regel erstellen
3. Command line:

```bash
curl -k -s -X GET -u admin:DEIN_PASSWORT -H 'Content-Type: application/json' https://$_HOSTADDRESS_4$:82/api/v3/monitoring/check-mk | python3 -c 'import json,sys;obj=json.load(sys.stdin);print(obj["data"]["output"]);'
```

4. Condition auf den Open-E Host beschränken (**Explicit hosts**)
5. Service Discovery ausführen

Das Script `check-opene-api.sh` enthält den curl-Befehl als eigenständiges Script zum Testen.

## Konfigurierbare Schwellwerte

Die Check-Parameter können direkt auf dem Open-E unter **Console tools → Add-ons → Check_MK Settings** angepasst werden:

| Parameter | Standard |
|-----------|----------|
| Pool used capacity warning (%) | 80 |
| Pool used capacity critical (%) | 95 |
| Snapshot age warning (s) | 1800 |
| Snapshot age critical (s) | 3600 |
| SSD latency warning (ms) | 8 |
| SSD latency critical (ms) | 16 |
| HDD latency warning (ms) | 180 |
| HDD latency critical (ms) | 500 |

## Blog-Artikel

**[Open-E JovianDSS mit Checkmk überwachen](https://blog.stylite.de/blog/open-e-checkmk-monitoring/)**

## Lizenz

MIT License – siehe [LICENSE](LICENSE)
