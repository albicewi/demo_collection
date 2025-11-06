from ansible.module_utils.basic import AnsibleModule

def run_module():
    module_args = dict(
        name=dict(type='str', required=False, default='World'),
        last_run=dict(type='str', required=False, default=None)
    )

    module = AnsibleModule(argument_spec=module_args, supports_check_mode=True)
    name = module.params['name']
    last_run = module.params['last_run']
    result = {
        'changed': False,
        'message': f"Hello, {name}, last run was at {last_run}!"
    }

    module.exit_json(**result)

def main():
    run_module()

if __name__ == '__main__':
    main()
