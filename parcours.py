import os
import threading
from locust import HttpUser, task, between


# Mode d'exécution :
# - 'single' : chaque utilisateur exécute le parcours UNE seule fois puis s'arrête
#             (pratique pour créer exactement N tâches en lançant N utilisateurs)
# - 'continuous' : comportement par défaut de Locust (les utilisateurs bouclent)
RUN_MODE = os.getenv("RUN_MODE", "single").lower()


class ParcoursUtilisateur(HttpUser):
    """Exercice 2 — Parcours utilisateur complet: list -> create -> get -> patch -> delete

    Par défaut `RUN_MODE=single` : chaque utilisateur exécute le parcours une fois puis
    appelle `self.stop()` pour s'arrêter. Pour retrouver le comportement précédent, lancer
    Locust avec `RUN_MODE=continuous` dans l'environnement.
    """
    wait_time = between(1, 2)

    @task
    def parcours_complet(self):
        # Étape 1 — Consulter la liste
        self.client.get("/api/tasks")

        # Étape 2 — Créer une tâche et récupérer son ID
        reponse = self.client.post("/api/tasks", json={
            "title": "Tâche Locust",
            "description": "Test parcours complet"
        })

        # Protection si la création a échoué
        if reponse.status_code != 201:
            # on arrête le parcours si la création a échoué
            if RUN_MODE == "single":
                # arrêter cet utilisateur proprement
                try:
                    self.stop()
                except Exception:
                    pass
            return

        # Récupère l'ID de la tâche créée
        try:
            tache = reponse.json()
            task_id = tache.get("id")
        except Exception:
            if RUN_MODE == "single":
                try:
                    self.stop()
                except Exception:
                    pass
            return

        if not task_id:
            if RUN_MODE == "single":
                try:
                    self.stop()
                except Exception:
                    pass
            return

        # Étape 3 — Consulter le détail
        self.client.get(f"/api/tasks/{task_id}")

        # Étape 4 — Marquer comme terminée (PATCH)
        try:
            self.client.patch(f"/api/tasks/{task_id}", json={"completed": True})
        except Exception:
            # Ne pas échouer tout le scénario si le patch pose problème
            pass

        # Étape 5 — Supprimer la tâche
        try:
            self.client.delete(f"/api/tasks/{task_id}")
        except Exception:
            pass

        # Si on est en mode 'single' on stoppe cet utilisateur :
        if RUN_MODE == "single":
            try:
                self.stop()
            except Exception:
                pass
