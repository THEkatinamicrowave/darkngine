package funkin.backend.scripting;

import hscript.utils.UnsafeReflect;

/**
 * Simple class for empty scripts or scripts whose language isn't imported yet.
 */
class DummyScript extends Script {
	public var variables:Map<String, Dynamic> = [];

	override public function get(v:String) {return variables.get(v);}
	override public function set(v:String, v2:Dynamic) {return variables.set(v, v2);}
	override public function onCall(method:String, parameters:Array<Dynamic>):Dynamic {
		var func = variables.get(method);
		if (Reflect.isFunction(func))
			return (parameters != null && parameters.length > 0) ? UnsafeReflect.callMethodSafe(null, func, parameters) : func();

		return null;
	}
}
