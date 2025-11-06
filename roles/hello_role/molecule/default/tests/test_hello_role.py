def test_greeting(host):
    output = host.check_output(
        "ansible localhost -m baillargent.demo_collection.hello_module -a 'name=ALBICE'"
    )
    assert "Hello, ALBICE, last run was at None!" in output
