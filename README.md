# Locust quickstart (exemples)

Ceci contient un exemple minimal `locustfile.py` et un script `make_venv.sh` pour préparer un virtualenv et installer Locust.

Prérequis
- Python 3 (recommandé 3.8+)

Créer et activer un environnement virtuel

```bash
./make_venv.sh
source .venv/bin/activate
```

Vérifier l'installation

```bash
locust --version
python -c "import locust, locustfile; print(locust.__version__, getattr(locustfile,'QuickstartUser',None))"
```

Démarrer l'UI Locust (mode interactif)

```bash
locust -f locustfile.py --host https://httpbin.org
# puis ouvrir http://localhost:8089
```

Lancer un test en mode headless

```bash
locust -f locustfile.py --headless -u 10 -r 2 --run-time 1m --host https://httpbin.org
```

Remarques
- Modifie `locustfile.py` pour pointer vers ton service (changer `host` ou passer `--host`).
- Si tu préfères créer l'environnement manuellement :

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -U pip
pip install locust
```
