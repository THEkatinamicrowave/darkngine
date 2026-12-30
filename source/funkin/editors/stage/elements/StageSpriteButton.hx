package funkin.editors.stage.elements;

import funkin.editors.stage.StageEditor.StageXMLEditScreen;
import funkin.editors.stage.elements.StageElementButton;
import funkin.editors.ui.UISoftcodedWindow;
import haxe.xml.Access;

class StageSpriteButton extends StageElementButton {
	public var sprite:FunkinSprite;

	public function new(x:Float,y:Float, sprite:FunkinSprite, xml:Access) {
		this.sprite = sprite;
		super(x,y, xml);

		//color = 0xFFD9FF50;

		hasAdvancedEdit = true;

		updateInfo();
	}

	override public function update(elapsed:Float) {
		super.update(elapsed);
	}

	override public function updateInfo() {
		sprite.visible = !isHidden;
		super.updateInfo();
	}

	override public function getSprite():FunkinSprite {
		return sprite;
	}

	override public function getDefaults():Map<String, Dynamic> {
		return [
			"scale" => 1,
			"scroll" => 1,
			"zoomfactor" => 1,
			"updateHitbox" => false,
			"antialiasing" => true,
			"alpha" => 1,
			"angle" => 0,
			"skew" => 0,
			"type" => "loop",
			"beatOffset" => 0,
			"beatInterval" => 2,
			"interval" => 2,
			"flipX" => false,
			"flipY" => false
		];
	}

	override public function getPointAttributes():Array<String> {
		return ["scale", "scroll", "skew"];
	}

	override public function getAttributeOrder():Array<String> {
		return [
			"name",
			"sprite",
			"x",
			"y",
			"scale",
			"scalex",
			"scaley",
			"updateHitbox",
			"scroll",
			"scrollx",
			"scrolly",
			"zoomfactor",
			"antialiasing",
			"alpha",
			"blend",
			"angle",
			"skewx",
			"skewy",
			"color",
			"flipX",
			"flipY",
			"width",
			"height",
			"graphicSize",
			"graphicSizex",
			"graphicSizey",
			"beatInterval",
			"interval",
			"beatOffset",
			"playOnCountdown"
		];
	}

	override public function onSelect() {
		StageEditor.instance.selectSprite(sprite);
	}

	override public function onVisiblityToggle() {
		isHidden = !isHidden;
		updateInfo();
	}

	override public function onEdit() {
		if (!FlxG.keys.pressed.SHIFT) {
			FlxG.state.openSubState(new StageSpriteEditScreen(this));
		} else {
			FlxG.state.openSubState(new StageXMLEditScreen(this.xml, updateInfo, "Sprite"));
		}
	}

	override public function onDelete() {
		sprite.destroy();
		xml.x.parent.removeChild(xml.x);
		StageEditor.instance.stage.stageSprites.remove(sprite.name);
		StageEditor.instance.xmlMap.remove(sprite);
		StageEditor.instance.stageSpritesWindow.remove(this);
	}

	override public function getName():String {
		return xml.att.name;
	}

	override public function getPos():FlxPoint {
		return FlxPoint.get(sprite.x, sprite.y);
	}

	override public function updatePos() {
		super.updatePos();
	}
}

class StageSpriteEditScreen extends UISoftcodedWindow {
	public var newSprite:Bool = false;
	public var button:StageSpriteButton;
	public var sprite:FunkinSprite;
	var isSaving:Bool = false;

	inline function translate(id:String, ?args:Array<Dynamic>)
		return TU.translate("stageElementEditScreen." + id, args);

	public function new(button:StageSpriteButton, ?windowPath:String = "layouts/stage/spriteEditScreen") {
		this.button = button;
		this.sprite = button.getSprite();
		super(windowPath, [
			"stage" => StageEditor.instance.stage,
			"sprite" => sprite,
			"button" => button,
			"xml" => button.xml,
			"exID" => StageEditor.exID,
			"getEx" => function(name:String):Dynamic {
				return sprite.extra.get(StageEditor.exID(name));
			},
			"setEx" => function(name:String, value:Dynamic) {
				sprite.extra.set(StageEditor.exID(name), value);
			},
			"translate" => translate,
		]);
	}

	override public function create() {
		super.create();
	}

	override public function saveData() {
		isSaving = true;
		super.saveData();
		button.updateInfo();
	}

	override public function close() {
		if (!isSaving && newSprite) {
			button.onDelete();
			trace("deleting sprite");
		}
		super.close();
	}
}
