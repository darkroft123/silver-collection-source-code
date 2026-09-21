package substates;

import flixel.FlxG;
import states.FreeplayState;
import states.StoryMenuState;
import states.PlayState;
import substates.CustomDialogSubstate.DialogOption;

class ExitChartingSubstate extends CustomDialogSubstate
{
	public function new(
		title:String = "EXIT CHARTING MODE",
		subtitle:String = "Select destination:",
		options:Array<DialogOption> = null
	)
	{
		if (options == null || options.length == 0)
		{
			options = [
				{
					label: "FREEPLAY",
					callback: function() {
						PlayState.chartingMode = PlayState.modchartingMode = false;
						PlayState.botUsed = PlayState.noDeathUsed = PlayState.tooSlow = false;
						FlxG.sound.music.stop();
						FlxG.switchState(
							PlayState.isStoryMode
							? () -> new StoryMenuState()
							: () -> new FreeplayState()
						);
					}
				},
				{
					label: "CHART EDITOR",
					callback: function() {
						PlayState.chartingMode = PlayState.modchartingMode = false;
						PlayState.botUsed = PlayState.noDeathUsed = PlayState.tooSlow = false;
						FlxG.sound.music.stop();
						FlxG.switchState(() -> new toolbox.ChartingState());
					}
				},
				{
					label: "CANCEL",
					callback: null
				}
			];
		}

		super(title, subtitle, options);
	}
}
