# Container Resources – Exportierte Dockerfiles

**Autor:** Felix Eidler (5DHIF, Spengergasse)  
**Bezug:** `SY2627.5DHIF.Eidler.ContainerResources.pdf`

Alle Sample-Workloads und der AsciiDoc-PDF-Builder sind hier als reproduzierbare **Dockerfiles** (inkl. `docker-compose.yml` und Build-Skript) exportiert.

## Übersicht

| Verzeichnis | Zweck |
|---|---|
| `dockerfiles/01-web-api/` | Gehärtetes Nginx-Image (unprivileged, ready für `read_only` & `cap_drop: ALL`) |
| `dockerfiles/02-worker/` | Minimaler Alpine-Worker für cgroups/QoS-Tests |
| `dockerfiles/03-stress-cpu/` | Reproduzierbarer CPU-Throttling-Test (`--cpus=0.5` -> `cpu.stat`) |
| `dockerfiles/04-stress-oom/` | Reproduzierbarer OOM-Killer-Test (`--memory=64m` -> Exit-Code `137`) |
| `dockerfiles/05-adoc-builder/` | Kompletter AsciiDoc-zu-PDF-Builder (inkl. PlantUML, Graphviz/DOT, Ditaa, Java) |

## Schnellstart

```bash
# Alle Images bauen & Compose starten
docker compose build
docker compose up -d web-api worker

# Stress-Tests ausführen
docker compose --profile stress up --build stress-cpu
docker compose --profile stress up --build stress-oom

# AsciiDoc-PDF im Container kompilieren (legt das PDF ins aktuelle Verzeichnis)
docker build -t eidler-adoc-builder ./dockerfiles/05-adoc-builder
docker run --rm -v "$(pwd):/work" eidler-adoc-builder   -r asciidoctor-diagram -a allow-uri-read   -o SY2627.5DHIF.Eidler.ContainerResources.pdf   SY2627.5DHIF.Eidler.ContainerResources.adoc
```
