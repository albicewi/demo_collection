def shout(value):
    """Transforme une chaîne en majuscules avec un !"""
    return f"{value.upper()}!"

class FilterModule(object):
    def filters(self):
        return {
            'shout': shout
        }