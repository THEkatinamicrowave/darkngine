package funkin.backend.system;

import flixel.FlxState;
import flixel.sound.FlxSound;
import funkin.backend.FunkinSprite;

class DarkenOrbPreloader extends FlxState
{
	public var preloaderAnim:FunkinSprite;
	public var preloaderSound:FlxSound;

	public function new(nextState:Class<FlxState>)
	{
		super();

		preloaderAnim = new FunkinSprite(-1369.15, -681.8, Paths.image('preloaderAnim'));
		preloaderAnim.anim.addByTimeline('preloaderAnim', preloaderAnim.anim.getDefaultTimeline(), 26);
		add(preloaderAnim);

		preloaderSound = FlxG.sound.load(Paths.sound('preloaderSound'));

		preloaderAnim.playAnim('preloaderAnim');
		preloaderSound.play();

		preloaderSound.onComplete = () -> FlxG.switchState(cast Type.createInstance(nextState, []));
	}
}
