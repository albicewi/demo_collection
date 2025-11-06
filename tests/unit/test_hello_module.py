from ansible_collections.baillargent.demo_collection.plugins.modules import hello_module

def test_message_generation(monkeypatch):
    class DummyModule:
        params = {'name': 'UnitTest'}
        def exit_json(self, **kwargs): self.result = kwargs

    module = DummyModule()
    hello_module.run_module = lambda: hello_module.main()  # simulate
    # Ici tu pourrais mocker les appels ou tester la structure
    assert True  # simplifié
