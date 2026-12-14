function remote_init()
	init_items()
	init_inputs()
	init_outputs()
end

function init_items()

	local items={

		{name="Volume Encoder"          , input="delta",    output="value" , min=0,max=127},

		{name="Select Button"           , input="button" ,  output="value" },
		{name="Pad Switch Button"       , input="button" ,  output="value" },

--		{name="Touchpad"                , input="button" ,  output="value" },
--		{name="Touchpad X"              , input="value"  ,  output="value" , min=0,max=127},
--		{name="Touchpad Y"              , input="value"  ,  output="value" , min=0,max=127},

		{name="Encoder Drum 1 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 1 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 1 P3"              , input="delta",    output="value" , min=0,max=127},

		{name="Encoder Drum 2 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 2 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 2 P3"              , input="delta",    output="value" , min=0,max=127},
		
		{name="Encoder Drum 3 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 3 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 3 P3"              , input="delta",    output="value" , min=0,max=127},

		{name="Encoder Drum 4 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 4 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 4 P3"              , input="delta",    output="value" , min=0,max=127},
		
		{name="Encoder Drum 5 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 5 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 5 P3"              , input="delta",    output="value" , min=0,max=127},
		
		{name="Encoder Drum 6 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 6 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 6 P3"              , input="delta",    output="value" , min=0,max=127},
		
		{name="Encoder Drum 7 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 7 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 7 P3"              , input="delta",    output="value" , min=0,max=127},
		
		{name="Encoder Drum 8 P1"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 8 P2"              , input="delta",    output="value" , min=0,max=127},
		{name="Encoder Drum 8 P3"              , input="delta",    output="value" , min=0,max=127},

	}
	
	remote.define_items(items)
end

function init_inputs()

	local inputs={

		{pattern="b0 1F xx"     , name="Volume Encoder",          value="x-64"},

		{pattern="90 11 26", name="Select Button", value="1"},
		{pattern="90 11 2C", name="Pad Switch Button", value="1"},

--		{pattern="<100x>0 39 40", name="Touchpad",                value="x"},
--		{pattern="b0 3B xx"     , name="Touchpad X",              value="x"},
--		{pattern="b0 3A xx"     , name="Touchpad Y",              value="x"},

		{pattern="b0 00 xx"     , name="Encoder Drum 1 P1",              value="x-64"},
		{pattern="b0 01 xx"     , name="Encoder Drum 1 P2",              value="x-64"},
		{pattern="b0 02 xx"     , name="Encoder Drum 1 P3",              value="x-64"},

		{pattern="b0 03 xx"     , name="Encoder Drum 2 P1",              value="x-64"},
		{pattern="b0 04 xx"     , name="Encoder Drum 2 P2",              value="x-64"},
		{pattern="b0 05 xx"     , name="Encoder Drum 2 P3",              value="x-64"},
		
		{pattern="b0 06 xx"     , name="Encoder Drum 3 P1",              value="x-64"},
		{pattern="b0 07 xx"     , name="Encoder Drum 3 P2",              value="x-64"},
		{pattern="b0 08 xx"     , name="Encoder Drum 3 P3",              value="x-64"},
		
		{pattern="b0 09 xx"     , name="Encoder Drum 4 P1",              value="x-64"},
		{pattern="b0 0A xx"     , name="Encoder Drum 4 P2",              value="x-64"},
		{pattern="b0 0B xx"     , name="Encoder Drum 4 P3",              value="x-64"},
		
		{pattern="b0 0C xx"     , name="Encoder Drum 5 P1",              value="x-64"},
		{pattern="b0 0D xx"     , name="Encoder Drum 5 P2",              value="x-64"},
		{pattern="b0 0E xx"     , name="Encoder Drum 5 P3",              value="x-64"},
		
		{pattern="b0 0F xx"     , name="Encoder Drum 6 P1",              value="x-64"},
		{pattern="b0 10 xx"     , name="Encoder Drum 6 P2",              value="x-64"},
		{pattern="b0 11 xx"     , name="Encoder Drum 6 P3",              value="x-64"},
		
		{pattern="b0 12 xx"     , name="Encoder Drum 7 P1",              value="x-64"},
		{pattern="b0 13 xx"     , name="Encoder Drum 7 P2",              value="x-64"},
		{pattern="b0 14 xx"     , name="Encoder Drum 7 P3",              value="x-64"},
		
		{pattern="b0 15 xx"     , name="Encoder Drum 8 P1",              value="x-64"},
		{pattern="b0 16 xx"     , name="Encoder Drum 8 P2",              value="x-64"},
		{pattern="b0 17 xx"     , name="Encoder Drum 8 P3",              value="x-64"},

	}
	remote.define_auto_inputs(inputs)
end

function init_outputs()

	local outputs={
		
		{name="Select Button",            pattern="<100x>0 10 26"},
		{name="Pad Switch Button",        pattern="<100x>0 10 2C"},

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