function remote_init()
	init_items()
	init_inputs()
	init_outputs()
end

function init_items()

	local items={
--		{name="Pads"                    , input="keyboard"},

		{name="Cutoff"                    , input="delta",    output="value" , min=0,max=127},
		{name="Resonance"                    , input="delta",    output="value" , min=0,max=127},
		{name="Aux 1"                    , input="delta",    output="value" , min=0,max=127},
		{name="Aux 2"                    , input="delta",    output="value" , min=0,max=127},
		{name="Panning"                    , input="delta",    output="value" , min=0,max=127},
		{name="Volume"                    , input="delta",    output="value" , min=0,max=127},
		
		{name="Record Button"           , input="button" ,  output="value" },
		{name="Stop Button"             , input="button" ,  output="value" },
		{name="Stop Release"            , input="button" ,  output="value" },
		{name="PausePlay Button"        , input="button" ,  output="value" },

		{name="Tap"        , input="button" ,  output="value" },
		{name="Tempo Encoder"           , input="delta",    output="value" , min=0,max=127},
		{name="Shuffle Encoder"           , input="delta",    output="value" , min=0,max=127},
		{name="Volume Encoder"          , input="delta",    output="value" , min=0,max=127},

		{name="Select Button"           , input="button" ,  output="value" },
		{name="Pad Switch Button"       , input="button" ,  output="value" },
		{name="Mute Button"             , input="button" ,  output="value" },
		{name="Solo Button"             , input="button" ,  output="value" },

		{name="Touchpad"                , input="button" ,  output="value" },
		{name="Touchpad X"              , input="value"  ,  output="value" , min=0,max=127},
		{name="Touchpad Y"              , input="value"  ,  output="value" , min=0,max=127},

		{name="Filter Button"    , input="button" ,  output="value" },
		{name="Slicer Button"    , input="button" ,  output="value" },
		{name="Roller Button"    , input="button" ,  output="value" },

		{name="Dial"                    , input="delta",    output="value" , min=0,max=127},
		{name="Dial Click"              , input="button" ,  output="value" },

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

		{name="Accent Button"             , input="button" ,  output="value" },
		{name="Erase Button"            , input="button" ,  output="value" },

		{name="Pattern LED 1"           , input="noinput",  output="value" , min=0,max=1},
		{name="Pattern LED 2"           , input="noinput",  output="value" , min=0,max=1},
		{name="Pattern LED 3"           , input="noinput",  output="value" , min=0,max=1},
		{name="Pattern LED 4"           , input="noinput",  output="value" , min=0,max=1},
		{name="Pattern Previous Button" , input="button" ,  output="value" },
		{name="Pattern Next Button"     , input="button" ,  output="value" },

		{name="Divide Encoder"          , input="delta",    output="value" , min=0,max=127},
		{name="Loop Button"             , input="button" ,  output="value" },
		{name="Move Encoder"            , input="delta",    output="value" , min=0,max=127},
		{name="Move Click"              , input="button" ,  output="value" },

		{name="Sequencer Button 1"      , input="button" ,  output="value" },
		{name="Sequencer Button 2"      , input="button" ,  output="value" },
		{name="Sequencer Button 3"      , input="button" ,  output="value" },
		{name="Sequencer Button 4"      , input="button" ,  output="value" },
		{name="Sequencer Button 5"      , input="button" ,  output="value" },
		{name="Sequencer Button 6"      , input="button" ,  output="value" },
		{name="Sequencer Button 7"      , input="button" ,  output="value" },
		{name="Sequencer Button 8"      , input="button" ,  output="value" },
		{name="Sequencer Button 9"      , input="button" ,  output="value" },
		{name="Sequencer Button 10"     , input="button" ,  output="value" },
		{name="Sequencer Button 11"     , input="button" ,  output="value" },
		{name="Sequencer Button 12"     , input="button" ,  output="value" },
		{name="Sequencer Button 13"     , input="button" ,  output="value" },
		{name="Sequencer Button 14"     , input="button" ,  output="value" },
		{name="Sequencer Button 15"     , input="button" ,  output="value" },
		{name="Sequencer Button 16"     , input="button" ,  output="value" },

	{name="Sequencer Button 1 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 2 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 3 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 4 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 5 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 6 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 7 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 8 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 9 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 10 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 11 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 12 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 13 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 14 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 15 Release"      , input="button" ,  output="value" },
	{name="Sequencer Button 16 Release"      , input="button" ,  output="value" },

--		{name="Sequencer Button 1 Light",   input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 2 Light",   input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 3 Light",   input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 4 Light",   input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 5 Light",   input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 6 Light",   input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 7 Light",   input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 8 Light",   input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 9 Light",   input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 10 Light",  input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 11 Light",  input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 12 Light",  input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 13 Light",  input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 14 Light",  input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 15 Light",  input="noinput",  output="value", min=0,max=1},
--		{name="Sequencer Button 16 Light",  input="noinput",  output="value", min=0,max=1},

		{name="Song"      , input="button" ,  output="value" },

		{name="Bank A"      , input="button" ,  output="value" },
		{name="Bank B"      , input="button" ,  output="value" },
		{name="Bank C"      , input="button" ,  output="value" },
		{name="Bank D"      , input="button" ,  output="value" },
		
		{name="Pattern 1"      , input="button" ,  output="value" },
		{name="Pattern 2"      , input="button" ,  output="value" },
		{name="Pattern 3"      , input="button" ,  output="value" },
		{name="Pattern 4"      , input="button" ,  output="value" },
		{name="Pattern 5"      , input="button" ,  output="value" },
		{name="Pattern 6"      , input="button" ,  output="value" },
		{name="Pattern 7"      , input="button" ,  output="value" },
		{name="Pattern 8"      , input="button" ,  output="value" },
		{name="Pattern 9"      , input="button" ,  output="value" },
		{name="Pattern 10"     , input="button" ,  output="value" },
		{name="Pattern 11"     , input="button" ,  output="value" },
		{name="Pattern 12"     , input="button" ,  output="value" },
		{name="Pattern 13"     , input="button" ,  output="value" },
		{name="Pattern 14"     , input="button" ,  output="value" },
		{name="Pattern 15"     , input="button" ,  output="value" },
		{name="Pattern 16"     , input="button" ,  output="value" },
		
		{name="Pad 1"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 2"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 3"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 4"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 5"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 6"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 7"           , input="button" ,  output="value" , min=0,max=1},
		{name="Pad 8"           , input="button" ,  output="value" , min=0,max=1},
	
		{name="Pad 1 Light"             , input="noinput" , output="value" , min=0,max=1},
		{name="Pad 2 Light"             , input="noinput" , output="value" , min=0,max=1},
		{name="Pad 3 Light"             , input="noinput" , output="value" , min=0,max=1},
		{name="Pad 4 Light"             , input="noinput" , output="value" , min=0,max=1},
		{name="Pad 5 Light"             , input="noinput" , output="value" , min=0,max=1},
		{name="Pad 6 Light"             , input="noinput" , output="value" , min=0,max=1},
		{name="Pad 7 Light"             , input="noinput" , output="value" , min=0,max=1},
		{name="Pad 8 Light"             , input="noinput" , output="value" , min=0,max=1},

--		{name="Pad 1 Pressure"          , input="value"  ,  output="value" , min=0,max=127},
--		{name="Pad 2 Pressure"          , input="value"  ,  output="value" , min=0,max=127},
--		{name="Pad 3 Pressure"          , input="value"  ,  output="value" , min=0,max=127},
--		{name="Pad 4 Pressure"          , input="value"  ,  output="value" , min=0,max=127},
--		{name="Pad 5 Pressure"          , input="value"  ,  output="value" , min=0,max=127},
--		{name="Pad 6 Pressure"          , input="value"  ,  output="value" , min=0,max=127},
--		{name="Pad 7 Pressure"          , input="value"  ,  output="value" , min=0,max=127},
--		{name="Pad 8 Pressure"          , input="value"  ,  output="value" , min=0,max=127},

		{name="Track Select LED 1"      , input="noinput",  output="value" , min=0,max=1},
		{name="Track Select LED 2"      , input="noinput",  output="value" , min=0,max=1},
		{name="Track Select LED 3"      , input="noinput",  output="value" , min=0,max=1},
		{name="Track Select LED 4"      , input="noinput",  output="value" , min=0,max=1},
		{name="Track Select LED 5"      , input="noinput",  output="value" , min=0,max=1},
		{name="Track Select LED 6"      , input="noinput",  output="value" , min=0,max=1},
		{name="Track Select LED 7"      , input="noinput",  output="value" , min=0,max=1},
		{name="Track Select LED 8"      , input="noinput",  output="value" , min=0,max=1},
	}
	
	table.insert(items, { name="Bars Display", input="noinput", output="text" })
	g_bars_display_index = table.getn(items)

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

		{pattern="90 11 34", name="Record Button", value="1"},
		{pattern="90 11 33", name="Stop Button", value="1"},
		{pattern="80 11 33", name="Stop Release", value="1"},
		{pattern="90 11 32", name="PausePlay Button", value="1"},

		{pattern="90 11 31", name="Tap", value="1"},
		{pattern="b0 23 xx"     , name="Tempo Encoder",           value="x-64"},

		{pattern="90 11 25", name="Pattern Previous Button", value="1"},
		{pattern="90 11 24", name="Pattern Next Button", value="1"},		
		{pattern="90 11 2F", name="Accent Button", value="1"},
		{pattern="90 11 30", name="Erase Button", value="1"},
		
		{pattern="b0 22 xx"     , name="Divide Encoder",          value="x-64"},
		{pattern="b0 21 xx"     , name="Move Encoder",            value="x-64"},

		{pattern="90 11 2E", name="Loop Button", value="1"},
		{pattern="90 11 36", name="Move Click", value="1"},
		
		{pattern="b0 20 xx"     , name="Shuffle Encoder",          value="x-64"},
		{pattern="b0 1F xx"     , name="Volume Encoder",          value="x-64"},

		{pattern="90 11 26", name="Select Button", value="1"},
		{pattern="90 11 2C", name="Pad Switch Button", value="1"},
		{pattern="90 11 28", name="Mute Button", value="1"},
		{pattern="90 11 27", name="Solo Button", value="1"},

		{pattern="<100x>0 39 40", name="Touchpad",                value="x"},
		{pattern="b0 3B xx"     , name="Touchpad X",              value="x"},
		{pattern="b0 3A xx"     , name="Touchpad Y",              value="x"},

		{pattern="90 11 29", name="Filter Button", value="1"},
		{pattern="90 11 2A", name="Slicer Button", value="1"},
		{pattern="90 11 2B", name="Roller Button", value="1"},

		{pattern="b0 1E xx"     , name="Dial",                    value="x-64"},
		{pattern="80 11 35", name="Dial Click", value="1"},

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

		{pattern="90 00 xx", name="Pad 1", value="1"},
		{pattern="90 01 xx", name="Pad 2", value="1"},
		{pattern="90 02 xx", name="Pad 3", value="1"},
		{pattern="90 03 xx", name="Pad 4", value="1"},
		{pattern="90 04 xx", name="Pad 5", value="1"},
		{pattern="90 05 xx", name="Pad 6", value="1"},
		{pattern="90 06 xx", name="Pad 7", value="1"},
		{pattern="90 07 xx", name="Pad 8", value="1"},

		{pattern="90 11 00", name="Sequencer Button 1", value="1"},
		{pattern="90 11 01", name="Sequencer Button 2", value="1"},
		{pattern="90 11 02", name="Sequencer Button 3", value="1"},
		{pattern="90 11 03", name="Sequencer Button 4", value="1"},
		{pattern="90 11 04", name="Sequencer Button 5", value="1"},
		{pattern="90 11 05", name="Sequencer Button 6", value="1"},
		{pattern="90 11 06", name="Sequencer Button 7", value="1"},
		{pattern="90 11 07", name="Sequencer Button 8", value="1"},
		{pattern="90 11 08", name="Sequencer Button 9", value="1"},
		{pattern="90 11 09", name="Sequencer Button 10", value="1"},
		{pattern="90 11 0A", name="Sequencer Button 11", value="1"},
		{pattern="90 11 0B", name="Sequencer Button 12", value="1"},
		{pattern="90 11 0C", name="Sequencer Button 13", value="1"},
		{pattern="90 11 0D", name="Sequencer Button 14", value="1"},
		{pattern="90 11 0E", name="Sequencer Button 15", value="1"},
		{pattern="90 11 0F", name="Sequencer Button 16", value="1"},
		
	{pattern="80 11 00", name="Sequencer Button 1 Release", value="1"},
	{pattern="80 11 01", name="Sequencer Button 2 Release", value="1"},
	{pattern="80 11 02", name="Sequencer Button 3 Release", value="1"},
	{pattern="80 11 03", name="Sequencer Button 4 Release", value="1"},
	{pattern="80 11 04", name="Sequencer Button 5 Release", value="1"},
	{pattern="80 11 05", name="Sequencer Button 6 Release", value="1"},
	{pattern="80 11 06", name="Sequencer Button 7 Release", value="1"},
	{pattern="80 11 07", name="Sequencer Button 8 Release", value="1"},
	{pattern="80 11 08", name="Sequencer Button 9 Release", value="1"},
	{pattern="80 11 09", name="Sequencer Button 10 Release", value="1"},
	{pattern="80 11 0A", name="Sequencer Button 11 Release", value="1"},
	{pattern="80 11 0B", name="Sequencer Button 12 Release", value="1"},
	{pattern="80 11 0C", name="Sequencer Button 13 Release", value="1"},
	{pattern="80 11 0D", name="Sequencer Button 14 Release", value="1"},
	{pattern="80 11 0E", name="Sequencer Button 15 Release", value="1"},
	{pattern="80 11 0F", name="Sequencer Button 16 Release", value="1"},

		{pattern="90 11 2D", name="Song", value="1"},
		{pattern="90 11 20", name="Bank A", value="1"},
		{pattern="90 11 21", name="Bank B", value="1"},
		{pattern="90 11 22", name="Bank C", value="1"},
		{pattern="90 11 23", name="Bank D", value="1"},

		{pattern="90 11 10", name="Pattern 1", value="1"},
		{pattern="90 11 11", name="Pattern 2", value="1"},
		{pattern="90 11 12", name="Pattern 3", value="1"},
		{pattern="90 11 13", name="Pattern 4", value="1"},
		{pattern="90 11 14", name="Pattern 5", value="1"},
		{pattern="90 11 15", name="Pattern 6", value="1"},
		{pattern="90 11 16", name="Pattern 7", value="1"},
		{pattern="90 11 17", name="Pattern 8", value="1"},
		{pattern="90 11 18", name="Pattern 9", value="1"},
		{pattern="90 11 19", name="Pattern 10", value="1"},
		{pattern="90 11 1A", name="Pattern 11", value="1"},
		{pattern="90 11 1B", name="Pattern 12", value="1"},
		{pattern="90 11 1C", name="Pattern 13", value="1"},
		{pattern="90 11 1D", name="Pattern 14", value="1"},
		{pattern="90 11 1E", name="Pattern 15", value="1"},
		{pattern="90 11 1F", name="Pattern 16", value="1"},


--		{pattern="A0 3C xx", name="Pad 1 Pressure"},
--		{pattern="A0 3D xx", name="Pad 2 Pressure"},
--		{pattern="A0 3E xx", name="Pad 3 Pressure"},
--		{pattern="A0 3F xx", name="Pad 4 Pressure"},
--		{pattern="A0 40 xx", name="Pad 5 Pressure"},
--		{pattern="A0 41 xx", name="Pad 6 Pressure"},
--		{pattern="A0 42 xx", name="Pad 7 Pressure"},
--		{pattern="A0 43 xx", name="Pad 8 Pressure"},

--		{pattern="<100x>0 yy zz", name="Pads",                    value="x",    note="y-24", velocity="z"},
--		{pattern="90 yy 00",      name="Pads",                    value="0",    note="y-24", velocity="64"},
	}
	remote.define_auto_inputs(inputs)
end

function init_outputs()

	local outputs={
		{name="Record Button",            pattern="<100x>0 10 34"},
		{name="Stop Button",              pattern="<100x>0 10 33"},
		{name="PausePlay Button",         pattern="<100x>0 10 32"},
		{name="Tap",         pattern="<100x>0 10 31"},
		
		{name="Select Button",            pattern="<100x>0 10 26"},
		{name="Pad Switch Button",        pattern="<100x>0 10 2C"},
		{name="Mute Button",              pattern="<100x>0 10 28"},
		{name="Solo Button",              pattern="<100x>0 10 27"},

		{name="Filter Button",     pattern="<100x>0 1E 40"},
		{name="Slicer Button",     pattern="<100x>0 1F 40"},
		{name="Roller Button",     pattern="<100x>0 20 40"},

		{name="Pattern Previous Button",  pattern="<100x>0 10 25"},
		{name="Pattern Next Button",      pattern="<100x>0 10 24"},
		{name="Accent Button",            pattern="<100x>0 10 2F"},
		{name="Erase Button",             pattern="<100x>0 10 30"},

		{name="Loop Button",              pattern="<100x>0 10 2E"},

		{name="Pad 1",                    pattern="<100x>0 10 35"},
		{name="Pad 2",                    pattern="<100x>0 10 36 "},
		{name="Pad 3",                    pattern="<100x>0 10 37"},
		{name="Pad 4",                    pattern="<100x>0 10 38"},
		{name="Pad 5",                    pattern="<100x>0 10 39"},
		{name="Pad 6",                    pattern="<100x>0 10 3A"},
		{name="Pad 7",                    pattern="<100x>0 10 3B"},
		{name="Pad 8",                    pattern="<100x>0 10 3C"},

--		{name="Pad 1 Light",                    pattern="<100x>0 10 35"},
--		{name="Pad 2 Light",                    pattern="<100x>0 10 36 "},
--		{name="Pad 3 Light",                    pattern="<100x>0 10 37"},
--		{name="Pad 4 Light",                    pattern="<100x>0 10 38"},
--		{name="Pad 5 Light",                    pattern="<100x>0 10 39"},
--		{name="Pad 6 Light",                    pattern="<100x>0 10 3A"},
--		{name="Pad 7 Light",                    pattern="<100x>0 10 3B"},
--		{name="Pad 8 Light",                    pattern="<100x>0 10 3C"},
	
		{name="Song",       pattern="<100x>0 10 2D"},
		{name="Bank A",       pattern="<100x>0 10 20"},
		{name="Bank B",       pattern="<100x>0 10 21"},
		{name="Bank C",       pattern="<100x>0 10 22"},
		{name="Bank D",       pattern="<100x>0 10 23"},
		
		{name="Pattern 1",       pattern="<100x>0 10 10"},
		{name="Pattern 2",       pattern="<100x>0 10 11"},
		{name="Pattern 3",       pattern="<100x>0 10 12"},
		{name="Pattern 4",       pattern="<100x>0 10 13"},
		{name="Pattern 5",       pattern="<100x>0 10 14"},
		{name="Pattern 6",       pattern="<100x>0 10 15"},
		{name="Pattern 7",       pattern="<100x>0 10 16"},
		{name="Pattern 8",       pattern="<100x>0 10 17"},
		{name="Pattern 9",       pattern="<100x>0 10 18"},
		{name="Pattern 10",      pattern="<100x>0 10 19"},
		{name="Pattern 11",      pattern="<100x>0 10 1A"},
		{name="Pattern 12",      pattern="<100x>0 10 1B"},
		{name="Pattern 13",      pattern="<100x>0 10 1C"},
		{name="Pattern 14",      pattern="<100x>0 10 1D"},
		{name="Pattern 15",      pattern="<100x>0 10 1E"},
		{name="Pattern 16",      pattern="<100x>0 10 1F"},
		
		{name="Sequencer Button 1",       pattern="<100x>0 10 00"},
		{name="Sequencer Button 2",       pattern="<100x>0 10 01"},
		{name="Sequencer Button 3",       pattern="<100x>0 10 02"},
		{name="Sequencer Button 4",       pattern="<100x>0 10 03"},
		{name="Sequencer Button 5",       pattern="<100x>0 10 04"},
		{name="Sequencer Button 6",       pattern="<100x>0 10 05"},
		{name="Sequencer Button 7",       pattern="<100x>0 10 06"},
		{name="Sequencer Button 8",       pattern="<100x>0 10 07"},
		{name="Sequencer Button 9",       pattern="<100x>0 10 08"},
		{name="Sequencer Button 10",      pattern="<100x>0 10 09"},
		{name="Sequencer Button 11",      pattern="<100x>0 10 0A"},
		{name="Sequencer Button 12",      pattern="<100x>0 10 0B"},
		{name="Sequencer Button 13",      pattern="<100x>0 10 0C"},
		{name="Sequencer Button 14",      pattern="<100x>0 10 0D"},
		{name="Sequencer Button 15",      pattern="<100x>0 10 0E"},
		{name="Sequencer Button 16",      pattern="<100x>0 10 0F"},
		
		{name="Sequencer Button 1 Release",       pattern="<100x>0 10 00"},
		{name="Sequencer Button 2 Release",       pattern="<100x>0 10 01"},
		{name="Sequencer Button 3 Release",       pattern="<100x>0 10 02"},
		{name="Sequencer Button 4 Release",       pattern="<100x>0 10 03"},
		{name="Sequencer Button 5 Release",       pattern="<100x>0 10 04"},
		{name="Sequencer Button 6 Release",       pattern="<100x>0 10 05"},
		{name="Sequencer Button 7 Release",       pattern="<100x>0 10 06"},
		{name="Sequencer Button 8 Release",       pattern="<100x>0 10 07"},
		{name="Sequencer Button 9 Release",       pattern="<100x>0 10 08"},
		{name="Sequencer Button 10 Release",      pattern="<100x>0 10 09"},
		{name="Sequencer Button 11 Release",      pattern="<100x>0 10 0A"},
		{name="Sequencer Button 12 Release",      pattern="<100x>0 10 0B"},
		{name="Sequencer Button 13 Release",      pattern="<100x>0 10 0C"},
		{name="Sequencer Button 14 Release",      pattern="<100x>0 10 0D"},
		{name="Sequencer Button 15 Release",      pattern="<100x>0 10 0E"},
		{name="Sequencer Button 16 Release",      pattern="<100x>0 10 0F"},

--		{name="Sequencer Button 1 Light",       pattern="<100x>0 11 00"},
--		{name="Sequencer Button 2 Light",       pattern="<100x>0 01 40"},
--		{name="Sequencer Button 3 Light",       pattern="<100x>0 02 40"},
--		{name="Sequencer Button 4 Light",       pattern="<100x>0 03 40"},
--		{name="Sequencer Button 5 Light",       pattern="<100x>0 04 40"},
--		{name="Sequencer Button 6 Light",       pattern="<100x>0 05 40"},
--		{name="Sequencer Button 7 Light",       pattern="<100x>0 06 40"},
--		{name="Sequencer Button 8 Light",       pattern="<100x>0 07 40"},
--		{name="Sequencer Button 9 Light",       pattern="<100x>0 08 40"},
--		{name="Sequencer Button 10 Light",      pattern="<100x>0 09 40"},
--		{name="Sequencer Button 11 Light",      pattern="<100x>0 0A 40"},
--		{name="Sequencer Button 12 Light",      pattern="<100x>0 0B 40"},
--		{name="Sequencer Button 13 Light",      pattern="<100x>0 0C 40"},
--		{name="Sequencer Button 14 Light",      pattern="<100x>0 0D 40"},
--		{name="Sequencer Button 15 Light",      pattern="<100x>0 0E 40"},
--		{name="Sequencer Button 16 Light",      pattern="<100x>0 0F 40"},

		{name="Track Select LED 1",       pattern="<100x>0 10 3D"},
		{name="Track Select LED 2",       pattern="<100x>0 10 3E"},
		{name="Track Select LED 3",       pattern="<100x>0 10 3F"},
		{name="Track Select LED 4",       pattern="<100x>0 10 40"},
		{name="Track Select LED 5",       pattern="<100x>0 10 41"},
		{name="Track Select LED 6",       pattern="<100x>0 10 42"},
		{name="Track Select LED 7",       pattern="<100x>0 10 43"},
		{name="Track Select LED 8",       pattern="<100x>0 10 44"},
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