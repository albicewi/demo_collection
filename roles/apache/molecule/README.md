README - Molecule helpers

Ce dossier contient des scripts utilitaires pour rendre l'exécution de Molecule plus robuste
sur les environnements de développement où des états éphémères peuvent rester après une exécution.

Fichiers utiles

- `default/scripts/clean.sh`
  - Script exécuté automatiquement via la section `dependency` de `molecule.yml`.
  - Supprime les répertoires éphémères Molecule : `rm -rf "$HOME/.ansible/tmp/molecule.*"`.
  - Supprime les containers dont le nom contient `molecule` : `docker rm -f $(docker ps -a --filter "name=molecule" -q)`.
  - Usage manuel :

```bash
roles/apache/molecule/default/scripts/clean.sh
```

- `create_wrapper.sh`
  - Nettoyage + `molecule destroy` (sécurisé) + `molecule create`.
  - Usage :

```bash
roles/apache/molecule/create_wrapper.sh [scenario]
```

- `test_wrapper.sh`
  - Wrapper complet : cleanup → destroy → create → converge → verify → destroy.
  - Enregistre la sortie dans `roles/apache/molecule/logs/`.
  - Usage :

```bash
roles/apache/molecule/test_wrapper.sh [scenario]
```

Pourquoi ces helpers ?

Parfois Molecule laisse des artefacts temporaires (inventaires, state.yml) dans `~/.ansible/tmp/`.
Si ces fichiers indiquent qu'une instance est déjà créée alors que le container Docker a été supprimé,
Molecule va "skipper" la phase `create` puis Ansible échouera quand il tentera d'exécuter des tâches
sur un hôte inexistant (erreur `No such container`).

Les scripts ci‑dessous permettent de :
- nettoyer ces artefacts (safe),
- supprimer les containers liés à Molecule (optionnel / plus agressif),
- forcer une création propre avant d'exécuter les tests.

Précautions

- N'exécute ces scripts que si tu es sûr qu'aucun run Molecule n'est en cours sur la même machine.
- Le script supprime potentiellement des containers Docker — attention sur les hôtes partagés.
- Le wrapper est conçu pour un usage local / CI controllé. Si tu veux un comportement plus strict ou
  plus permissif, je peux l'ajuster.

Besoin d'automatisation CI ?

- Si tu veux intégrer Molecule dans une pipeline CI, appelle `test_wrapper.sh` dans la job pour garantir
  un environnement propre avant chaque exécution.

Contact

Si tu veux que j'adapte le contenu (ex : logs vers un autre répertoire, suppression moins agressive,
ou ajout d'options), dis‑le et je fais la modification rapidement.
