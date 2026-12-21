package funkin.backend.system;

import flixel.FlxState;
import flixel.sound.FlxSound;
import funkin.backend.FunkinSprite;

class DarkenOrbPreloader extends MusicBeatState
{
	public var preloaderAnim:FunkinSprite;
	public var preloaderSound:FlxSound;
	public var nextState:Class<FlxState>;

	public function new(nextState:Class<FlxState>)
	{
		super();
		this.nextState = nextState;
	}

	override public function create():Void
	{
		super.create();

		preloaderAnim = new FunkinSprite(495.9, 73.75, Paths.image('preloaderAnim'));
		preloaderAnim.anim.addByTimeline('preloaderAnim', preloaderAnim.anim.getDefaultTimeline(), 26, false);
		add(preloaderAnim);

		preloaderSound = FlxG.sound.load(Paths.sound('preloaderSound'));

		preloaderAnim.playAnim('preloaderAnim');
		preloaderSound.onComplete = () -> FlxG.switchState(cast Type.createInstance(nextState, []));
		preloaderSound.play();
	}
}
