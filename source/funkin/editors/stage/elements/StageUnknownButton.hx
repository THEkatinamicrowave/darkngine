package funkin.editors.stage.elements;

import funkin.game.Character;
import funkin.game.Stage.StageCharPos;
import haxe.xml.Access;

class StageUnknownButton extends StageElementButton {
	public var lowMemory:Bool = false;
	public var highMemory:Bool = false;
	public var basic:FlxBasic;
	var dummy:FunkinSprite; // to allow it to be saved

	public function new(x:Float,y:Float, basic:FlxBasic, xml:Access) {
		this.basic = basic;
		super(x, y, xml);

		if (xml.x.parent != null) {
			lowMemory = xml.x.parent.nodeName == "low-memory";
			highMemory = xml.x.parent.nodeName == "high-memory";
		}

		color = 0xff000000;

		visibilityButton.exists = false;
		members.remove(visibilityButton);

		visibilityIcon.exists = false;
		members.remove(visibilityIcon);

		setEditAdvanced();
		updateInfo();

		dummy = new FunkinSprite();
		dummy.extra.set(StageEditor.exID("lowMemory"), lowMemory);
		dummy.extra.set(StageEditor.exID("highMemory"), highMemory);
		dummy.extra.set(StageEditor.exID("button"), this);
	}

	override public function update(elapsed:Float) {
		super.update(elapsed);
	}

	override public function updateInfo() {
		super.updateInfo();
	}

	override public function getSprite():FunkinSprite {
		return dummy;
	}

	override public function canRender() {
		return false;
	}

	override public function onSelect() {
	}

	override public function onEdit() {
		FlxG.state.openSubState(new StageUnknownEditScreen(this));
	}

	override public function onDelete() {
		basic.destroy();
		dummy.destroy();
		xml.x.parent.removeChild(xml.x);
		StageEditor.instance.stageSpritesWindow.remove(this);
	}

	override public function onVisiblityToggle() {
	}

	override public function getName():String {
		return xml.name;
	}

	override public function getPos():FlxPoint {
		return FlxPoint.get(0, 0);
	}

	override public function getInfoText():String {
		return TU.translate("stageElement.unknown", [getName()]);
	}

	override public function updatePos() {
		super.updatePos();
	}
}

class StageUnknownEditScreen extends UISoftcodedWindow {
	public var button:StageUnknownButton;

	inline function translate(id:String, ?args:Array<Dynamic>)
		return TU.translate("stageElementEditScreen." + id, args);

	public function new(button:StageUnknownButton) {
		this.button = button;
		super("layouts/stage/unknownEditScreen", [
			"stage" => StageEditor.instance.stage,
			"button" => button,
			"xml" => button.xml,
			"exID" => StageEditor.exID,
			"translate" => translate,
		]);
	}

	override public function create() {
		super.create();
	}

	override public function saveData() {
		super.saveData();
		button.updateInfo();
	}
}
