--- ansible ---
local dap = require('dap')
dap.adapters.ansible = {
	type = 'executable',
	command = 'python', -- or '/path/to/venv'
	args = { '-m', 'ansibug', 'dap' },
}

local ansibug_configurations = {
	{
		type = 'ansible',
		request = 'launch',
		name = "Debug playbook",
		playbook = "${file}"
	},
}
dap.configurations["yaml.ansible"] = ansibug_configurations

return {}
