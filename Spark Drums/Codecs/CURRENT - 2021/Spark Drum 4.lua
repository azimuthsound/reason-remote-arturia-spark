function remote_init()
	init_items()
	init_inputs()
	init_outputs()
end

function init_items()

	local items={

		{name="Pad Switch Button"       , input="button" ,  output="value" },
		
		{name="Encoder Drum 4 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 4 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 4 P3"              , input="delta",    output="value" , min=0,max=127},
		
		{name="Track Select LED 4"      , input="noinput",  output="value" , min=0,max=1},
		
		{name="Slicer Button"    , input="button" ,  output="value" },
		{name="Roller Button"    , input="button" ,  output="value" },
	
	}
	
	remote.define_items(items)
end

function init_inputs()

	local inputs={

		{pattern="90 11 2C", name="Pad Switch Button", value="1"},
		
		{pattern="b0 09 xx"     , name="Encoder Drum 4 P1",              value="x-64"},
		{pattern="b0 0A xx"     , name="Encoder Drum 4 P2",              value="x-64"},
		{pattern="b0 0B xx"     , name="Encoder Drum 4 P3",              value="x-64"},
		
		{pattern="90 11 2A", name="Slicer Button", value="1"},
		{pattern="90 11 2B", name="Roller Button", value="1"},

	}
	remote.define_auto_inputs(inputs)
end

function init_outputs()

	local outputs={
		
--		{name="Pad Switch Button",        pattern="<100x>0 10 2C"},
		{name="Track Select LED 4",       pattern="<100x>0 10 40"},
		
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