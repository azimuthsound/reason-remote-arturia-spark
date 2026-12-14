function remote_init()
	init_items()
	init_inputs()
	init_outputs()
end

function init_items()

	local items={

		{name="Cutoff"                  , input="delta",    output="value" , min=0,max=127},
		{name="Resonance"               , input="delta",    output="value" , min=0,max=127},
		{name="Aux 1"                   , input="delta",    output="value" , min=0,max=127},
		{name="Aux 2"                   , input="delta",    output="value" , min=0,max=127},
		{name="Panning"                 , input="delta",    output="value" , min=0,max=127},
		{name="Volume"                  , input="delta",    output="value" , min=0,max=127},
		{name="Slicer Button"   		, input="button",	output="value" },
		{name="Roller Button"  			, input="button",	output="value" },
		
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
		{pattern="90 11 2A"		, name="Slicer Button", value="1"},
		{pattern="90 11 2B"		, name="Roller Button", value="1"},
	}
	remote.define_auto_inputs(inputs)
end

function init_outputs()

	local outputs={
	{name="Slicer Button",     pattern="<100x>0 1F 40"},
	{name="Roller Button",     pattern="<100x>0 20 40"},	
	}
	remote.define_auto_outputs(outputs)
end

function remote_probe()

	local controlRequest="F0 7E 7F 06 01 F7"

	local controlResponse="F0 7E 00 06 02 47 6C 00 19 00 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? F7"
return {
		request=controlRequest,
		response=controlResponse
	}
end