function remote_init()
	init_items()
	init_inputs()
end

function init_items()

	local items={

		{name="Cutoff"			, input="delta",    output="value" , min=0,max=127},
		{name="Resonance"		, input="delta",    output="value" , min=0,max=127},
		{name="Aux 1"			, input="delta",    output="value" , min=0,max=127},
		{name="Aux 2"			, input="delta",    output="value" , min=0,max=127},
		{name="Panning"			, input="delta",    output="value" , min=0,max=127},
		{name="Volume"			, input="delta",    output="value" , min=0,max=127},

	}
	remote.define_items(items)
end

function init_inputs()

	local inputs={

		{pattern="b0 1D xx"     , name="Cutoff",          value="x-64"},
		{pattern="b0 1C xx"     , name="Resonance",          value="x-64"},
		{pattern="b0 1B xx"     , name="Aux 1",          value="x-64"},
		{pattern="b0 1A xx"     , name="Aux 2",          value="x-64"},
		{pattern="b0 19 xx"     , name="Panning",          value="x-64"},
		{pattern="b0 18 xx"     , name="Volume",          value="x-64"},

	}
	remote.define_auto_inputs(inputs)
end

end