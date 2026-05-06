# Docker Multi-Stage Build Lab

Porównanie naiwnego obrazu Docker vs multi-stage build.

## Wyniki
| Obraz | Rozmiar |
|---|---|
| hello-app (naive) | 1.58GB |
| multi-stage | 193 MB |

## Uruchomienie
```bash
docker build . -t multi-stage
docker run -p 3000:3000 -d multi-stage
```

## Wnioski
- node:20-alpine jest mniejszy bo bazuje na Alpine Linux zamiast Debian
- W finalnym obrazie nie ma node_modules z devDependencies
- Brak bash w alpine bo nie jest domyślnie instalowany
