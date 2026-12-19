package objects;

import backend.animation.PsychAnimationController;

import shaders.RGBPalette;
import shaders.RGBPalette.RGBShaderReference;

import objects.StrumNote;

import flixel.math.FlxRect;

using StringTools;

/**
 * The note object used as a data structure to spawn and manage notes during gameplay.
 * 
 * If you want to make a custom note type, you should search for: "function set_noteType"
**/
class Note extends FlxSprite {

	public var extraData:Map<String, Dynamic> = new Map<String, Dynamic>();

	public var noteData:Int = 0;

	public var rgbShader:RGBShaderReference;
	public static var globalRgbShaders:Array<RGBPalette> = [];

	public static var colArray:Array<String> = ['left 1', 'down 1', 'up 1', 'right 1', 'middle 1', 'left 1', 'down 1', 'up 1', 'right 1', 'left 2', 'down 2', 'up 2', 'right 2', 'middle 2', 'left 2', 'down 2', 'up 2', 'right 2'];

	public var texture(default, set):String = null;

	private function set_texture(value:String):String {
		if(texture != value) reloadNote(value);

		texture = value;
		return value;
	}

	public function defaultRGB()
	{
		var arr:Array<FlxColor> = ClientPrefs.data.arrowRGB[noteData];

		if (arr != null && noteData > -1 && noteData <= 17)
		{
			rgbShader.r = arr[0];
			rgbShader.g = arr[1];
			rgbShader.b = arr[2];
		}
		else
		{
			rgbShader.r = 0xFFFF0000;
			rgbShader.g = 0xFF00FF00;
			rgbShader.b = 0xFF0000FF;
		}
	}

	public function new(strumTime:Float, noteData:Int, ?prevNote:Note, ?sustainNote:Bool = false, ?inEditor:Bool = false, ?createdFrom:Dynamic = null)
	{
		super();

		animation = new PsychAnimationController(this);

		antialiasing = ClientPrefs.data.antialiasing;

		this.noteData = noteData;

		if(noteData > -1)
		{
			rgbShader = new RGBShaderReference(this, initializeGlobalRGBShader(noteData));
			texture = '';
		}
	}

	public static function initializeGlobalRGBShader(noteData:Int)
	{
		if(globalRgbShaders[noteData] == null)
		{
			var newRGB:RGBPalette = new RGBPalette();
			var arr:Array<FlxColor> = ClientPrefs.data.arrowRGB[noteData];
			
			if (arr != null && noteData > -1 && noteData <= 17)
			{
				newRGB.r = arr[0];
				newRGB.g = arr[1];
				newRGB.b = arr[2];
			}
			else
			{
				newRGB.r = 0xFFFF0000;
				newRGB.g = 0xFF00FF00;
				newRGB.b = 0xFF0000FF;
			}
			
			globalRgbShaders[noteData] = newRGB;
		}
		return globalRgbShaders[noteData];
	}

	public function reloadNote(texture:String = '') {
		if(texture == null) texture = '';

		var animName:String = null;
		if(animation.curAnim != null) {
			animName = animation.curAnim.name;
		}

		if (states.NoteColorState.onPixel) {
			var graphic = Paths.image('pixelUI/noteSkins/NOTE_assets', 'embed');
			loadGraphic(graphic, true, Math.floor(graphic.width / 10), Math.floor(graphic.height / 5));
			setGraphicSize(Std.int(width * 6));
			loadPixelNoteAnims();
			antialiasing = false;
		} else {
			frames = Paths.getSparrowAtlas('noteSkins/NOTE_assets', 'embed');
			loadNoteAnims();
			centerOffsets();
			centerOrigin();
		}
		updateHitbox();

		if(animName != null)
			animation.play(animName, true);
	}

	function loadNoteAnims() {
		if (colArray[noteData] == null)
			return;

		else animation.addByPrefix(colArray[noteData] + 'Scroll', colArray[noteData] + '0');

		setGraphicSize(Std.int(width * 0.7));
		updateHitbox();
	}

	function loadPixelNoteAnims() {
		if (colArray[noteData] == null)
			return;
		
		else {
			var anim:Int = noteData;
			if ((noteData > 4 && noteData < 9) || (noteData > 13 && noteData < 18)) {
				trace('Ping!');
				anim = anim - 4;
			}
			animation.add(colArray[noteData] + 'Scroll', [anim + 10], 24, true);
		}
	}

	function attemptToAddAnimationByPrefix(name:String, prefix:String, framerate:Float = 24, doLoop:Bool = true)
	{
		var animFrames = [];
		@:privateAccess
		animation.findByPrefix(animFrames, prefix); // adds valid frames to animFrames
		if(animFrames.length < 1) return;

		animation.addByPrefix(name, prefix, framerate, doLoop);
	}

	override public function destroy()
	{
		super.destroy();
	}
}
