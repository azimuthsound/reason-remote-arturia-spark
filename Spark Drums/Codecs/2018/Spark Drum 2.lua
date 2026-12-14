function remote_init()
	init_items()
	init_inputs()
	init_outputs()
end

function init_items()

	local items={

		{name="Pad Switch Button"       , input="button" ,  output="value" },
		
		{name="Encoder Drum 2 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 2 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 2 P3"              , input="delta",    output="value" , min=0,max=127},
		
		{name="Track Select LED 2"      , input="noinput",  output="value" , min=0,max=1},
		
		{name="Slicer Button"    , input="button" ,  output="value" },
		{name="Roller Button"    , input="button" ,  output="value" },
		
		{name="Pad 1"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 2"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 3"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 4"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 5"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 6"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 7"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 8"           , input="button" ,  output="value" , min=0,max=1},
	
	}
	
	remote.define_items(items)
end

function init_inputs()

	local inputs={

		{pattern="90 11 2C", name="Pad Switch Button", value="1"},
		
		{pattern="b0 03 xx"     , name="Encoder Drum 2 P1",              value="x-64"},
		{pattern="b0 04 xx"     , name="Encoder Drum 2 P2",              value="x-64"},
		{pattern="b0 05 xx"     , name="Encoder Drum 2 P3",              value="x-64"},
		
		{pattern="90 11 2A", name="Slicer Button", value="1"},
		{pattern="90 11 2B", name="Roller Button", value="1"},

		{pattern="90 00 xx", name="Pad 1", value="1"},
		{pattern="90 01 xx", name="Pad 2", value="1"},
		{pattern="90 02 xx", name="Pad 3", value="1"},
		{pattern="90 03 xx", name="Pad 4", value="1"},
		{pattern="90 04 xx", name="Pad 5", value="1"},
		{pattern="90 05 xx", name="Pad 6", value="1"},
		{pattern="90 06 xx", name="Pad 7", value="1"},
		{pattern="90 07 xx", name="Pad 8", value="1"},


	}
	remote.define_auto_inputs(inputs)
end

function init_outputs()

	local outputs={
		
--		{name="Pad Switch Button",        pattern="<100x>0 10 2C"},
		{name="Track Select LED 2",       pattern="<100x>0 10 3E"},
		
		{name="Slicer Button",     pattern="<100x>0 1F 40"},
		{name="Roller Button",     pattern="<100x>0 20 40"},
		
		{name="Pad 1",                    pattern="<100x>0 10 35"},
		{name="Pad 2",                    pattern="<100x>0 10 36 "},
		{name="Pad 3",                    pattern="<100x>0 10 37"},
		{name="Pad 4",                    pattern="<100x>0 10 38"},
		{name="Pad 5",                    pattern="<100x>0 10 39"},
		{name="Pad 6",                    pattern="<100x>0 10 3A"},
		{name="Pad 7",                    pattern="<100x>0 10 3B"},
		{name="Pad 8",                    pattern="<100x>0 10 3C"},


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