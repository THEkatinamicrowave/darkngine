package funkin.backend.system;

import flixel.FlxState;
import flixel.sound.FlxSound;
import funkin.backend.FunkinSprite;
import funkin.backend.scripting.Script;
import funkin.backend.scripting.events.CancellableEvent;
import funkin.backend.scripting.events.StateEvent;

class CustomSplashScreen extends MusicBeatState
{
	public static var script:String = Flags.DEFAULT_SPLASHSCREEN_SCRIPT;

	public var splashAnim:FunkinSprite;
	public var splashSound:FlxSound;
	public var nextState:Class<FlxState>;

	public var splashScript:Script;

	public function new(nextState:Class<FlxState>)
	{
		super();
		this.nextState = nextState;
	}

	override public function create():Void
	{
		super.create();

		splashScript = Script.create(Paths.script(script));
		splashScript.setParent(this);
		splashScript.load();

		var event = new CancellableEvent();
		splashScript.callOne('create', event);

		if (event.cancelled)
			return;

		splashAnim = new FunkinSprite(FlxG.width * 0.5, FlxG.height * 0.5).loadSprite(Paths.image('splashscreen/splashDefault'));
		// splashAnim.addAnim('fullsequence', 'Splash Screen Full Sequence', 26, false);
		splashAnim.animateAtlas.anim.addByTimeline('fullsequence', splashAnim.animateAtlas.timeline, 26, false); // why
		add(splashAnim);

		splashSound = FlxG.sound.load(Paths.sound('splashSound'));

		splashAnim.playAnim('fullsequence');
		splashSound.onComplete = onEnd;
		splashSound.play();

		splashScript.call('postCreate');
	}

	override public function update(elapsed:Float):Void
	{
		splashScript.callOne('update', elapsed);
		super.update(elapsed);
		splashScript.callOne('postUpdate', elapsed);
	}

	function onEnd():Void
	{
		var event = EventManager.get(StateEvent).recycle(Type.createInstance(nextState, []));
		splashScript.callOne('onEnd', event);

		if (!event.cancelled)
			FlxG.switchState(event.substate); // yeah nex you're right why IS it called that
	}

	override function destroy():Void
	{
		splashScript.call('destroy');
		splashScript.destroy();

		super.destroy();
	}
}
