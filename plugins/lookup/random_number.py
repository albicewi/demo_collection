from ansible.plugins.lookup import LookupBase
import random

class LookupModule(LookupBase):
    def run(self, terms, variables=None, **kwargs):
        """Retourne un nombre aléatoire entre les bornes données (défaut : 1–100)."""
        low = int(terms[0]) if terms else 1
        high = int(terms[1]) if len(terms) > 1 else 100
        return [str(random.randint(low, high))]
