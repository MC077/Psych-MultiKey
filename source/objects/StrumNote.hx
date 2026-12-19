package objects;

import backend.animation.PsychAnimationController;

import shaders.RGBPalette;
import shaders.RGBPalette.RGBShaderReference;

class StrumNote extends FlxSprite
{
	public var rgbShader:RGBShaderReference;
	public var resetAnim:Float = 0;
	private var noteData:Int = 0;
	
	public var texture(default, set):String = null;
	private function set_texture(value:String):String {
		if(texture != value) {
			texture = value;
			reloadNote();
		}
		return value;
	}

	public var useRGBShader:Bool = true;
	public function new(x:Float, y:Float, leData:Int, player:Int) {
		animation = new PsychAnimationController(this);

		rgbShader = new RGBShaderReference(this, Note.initializeGlobalRGBShader(leData));
		rgbShader.enabled = false;
		
		var arr:Array<FlxColor> = ClientPrefs.data.arrowRGB[leData];
		
		if(leData <= arr.length)
		{
			@:bypassAccessor
			{
				rgbShader.r = arr[0];
				rgbShader.g = arr[1];
				rgbShader.b = arr[2];
			}
		}

		this.noteData = leData;
		this.ID = noteData;
		super(x, y);

		texture = 'noteSkins/NOTE_assets'; //Load texture and anims
		scrollFactor.set();
		playAnim('static');
	}

	public function reloadNote()
	{
		var lastAnim:String = null;
		if(animation.curAnim != null) lastAnim = animation.curAnim.name;

		if(states.NoteColorState.onPixel)
		{
			loadGraphic(Paths.image('pixelUI/noteSkins/NOTE_assets', 'embed'));
			width = width / 10;
			height = height / 5;
			loadGraphic(Paths.image('pixelUI/noteSkins/NOTE_assets', 'embed'), true, Math.floor(width), Math.floor(height));

			antialiasing = false;
			setGraphicSize(Std.int(width * 6));
			switch (Math.abs(noteData))
			{
				case 0:
					animation.add('static', [0]);
					animation.add('pressed', [10, 20], 12, false);
					animation.add('confirm', [30, 40], 24, false);
				case 1:
					animation.add('static', [1]);
					animation.add('pressed', [11, 21], 12, false);
					animation.add('confirm', [31, 41], 24, false);
				case 2:
					animation.add('static', [2]);
					animation.add('pressed', [12, 22], 12, false);
					animation.add('confirm', [32, 42], 12, false);
				case 3:
					animation.add('static', [3]);
					animation.add('pressed', [13, 23], 12, false);
					animation.add('confirm', [33, 43], 24, false);
				case 4:
					animation.add('static', [4]);
					animation.add('pressed', [14, 24], 12, false);
					animation.add('confirm', [34, 44], 24, false);
				case 5:
					animation.add('static', [0]);
					animation.add('pressed', [10, 20], 12, false);
					animation.add('confirm', [30, 40], 24, false);
				case 6:
					animation.add('static', [1]);
					animation.add('pressed', [11, 21], 12, false);
					animation.add('confirm', [31, 41], 24, false);
				case 7:
					animation.add('static', [2]);
					animation.add('pressed', [12, 22], 12, false);
					animation.add('confirm', [32, 42], 12, false);
				case 8:
					animation.add('static', [3]);
					animation.add('pressed', [13, 23], 12, false);
					animation.add('confirm', [33, 43], 24, false);
				case 9:
					animation.add('static', [5]);
					animation.add('pressed', [15, 25], 12, false);
					animation.add('confirm', [35, 45], 24, false);
				case 10:
					animation.add('static', [6]);
					animation.add('pressed', [16, 26], 12, false);
					animation.add('confirm', [36, 46], 24, false);
				case 11:
					animation.add('static', [7]);
					animation.add('pressed', [17, 27], 12, false);
					animation.add('confirm', [37, 47], 12, false);
				case 12:
					animation.add('static', [8]);
					animation.add('pressed', [18, 28], 12, false);
					animation.add('confirm', [38, 48], 24, false);
				case 13:
					animation.add('static', [9]);
					animation.add('pressed', [19, 29], 12, false);
					animation.add('confirm', [39, 49], 24, false);
				case 14:
					animation.add('static', [5]);
					animation.add('pressed', [15, 25], 12, false);
					animation.add('confirm', [35, 45], 24, false);
				case 15:
					animation.add('static', [6]);
					animation.add('pressed', [16, 26], 12, false);
					animation.add('confirm', [36, 46], 24, false);
				case 16:
					animation.add('static', [7]);
					animation.add('pressed', [17, 27], 12, false);
					animation.add('confirm', [37, 47], 12, false);
				case 17:
					animation.add('static', [8]);
					animation.add('pressed', [18, 28], 12, false);
					animation.add('confirm', [38, 48], 24, false);
			}
		}
		else
		{
			frames = Paths.getSparrowAtlas('noteSkins/NOTE_assets', 'embed');

			antialiasing = ClientPrefs.data.antialiasing;
			setGraphicSize(Std.int(width * 0.7));

			switch (Math.abs(noteData))
			{
				case 0:
					animation.addByPrefix('static', 'arrowLEFT 1');
					animation.addByPrefix('pressed', 'left press 1', 24, false);
					animation.addByPrefix('confirm', 'left confirm 1', 24, false);
				case 1:
					animation.addByPrefix('static', 'arrowDOWN 1');
					animation.addByPrefix('pressed', 'down press 1', 24, false);
					animation.addByPrefix('confirm', 'down confirm 1', 24, false);
				case 2:
					animation.addByPrefix('static', 'arrowUP 1');
					animation.addByPrefix('pressed', 'up press 1', 24, false);
					animation.addByPrefix('confirm', 'up confirm 1', 24, false);
				case 3:
					animation.addByPrefix('static', 'arrowRIGHT 1');
					animation.addByPrefix('pressed', 'right press 1', 24, false);
					animation.addByPrefix('confirm', 'right confirm 1', 24, false);
				case 4:
					animation.addByPrefix('static', 'arrowSPACE 1');
					animation.addByPrefix('pressed', 'middle press 1', 24, false);
					animation.addByPrefix('confirm', 'middle confirm 1', 24, false);
				case 5:
					animation.addByPrefix('static', 'arrowLEFT 1');
					animation.addByPrefix('pressed', 'left press 1', 24, false);
					animation.addByPrefix('confirm', 'left confirm 1', 24, false);
				case 6:
					animation.addByPrefix('static', 'arrowDOWN 1');
					animation.addByPrefix('pressed', 'down press 1', 24, false);
					animation.addByPrefix('confirm', 'down confirm 1', 24, false);
				case 7:
					animation.addByPrefix('static', 'arrowUP 1');
					animation.addByPrefix('pressed', 'up press 1', 24, false);
					animation.addByPrefix('confirm', 'up confirm 1', 24, false);
				case 8:
					animation.addByPrefix('static', 'arrowRIGHT 1');
					animation.addByPrefix('pressed', 'right press 1', 24, false);
					animation.addByPrefix('confirm', 'right confirm 1', 24, false);
				case 9:
					animation.addByPrefix('static', 'arrowLEFT 2');
					animation.addByPrefix('pressed', 'left press 2', 24, false);
					animation.addByPrefix('confirm', 'left confirm 2', 24, false);
				case 10:
					animation.addByPrefix('static', 'arrowDOWN 2');
					animation.addByPrefix('pressed', 'down press 2', 24, false);
					animation.addByPrefix('confirm', 'down confirm 2', 24, false);
				case 11:
					animation.addByPrefix('static', 'arrowUP 2');
					animation.addByPrefix('pressed', 'up press 2', 24, false);
					animation.addByPrefix('confirm', 'up confirm 2', 24, false);
				case 12:
					animation.addByPrefix('static', 'arrowRIGHT 2');
					animation.addByPrefix('pressed', 'right press 2', 24, false);
					animation.addByPrefix('confirm', 'right confirm 2', 24, false);
				case 13:
					animation.addByPrefix('static', 'arrowSPACE 2');
					animation.addByPrefix('pressed', 'middle press 2', 24, false);
					animation.addByPrefix('confirm', 'middle confirm 2', 24, false);
				case 14:
					animation.addByPrefix('static', 'arrowLEFT 2');
					animation.addByPrefix('pressed', 'left press 2', 24, false);
					animation.addByPrefix('confirm', 'left confirm 2', 24, false);
				case 15:
					animation.addByPrefix('static', 'arrowDOWN 2');
					animation.addByPrefix('pressed', 'down press 2', 24, false);
					animation.addByPrefix('confirm', 'down confirm 2', 24, false);
				case 16:
					animation.addByPrefix('static', 'arrowUP 2');
					animation.addByPrefix('pressed', 'up press 2', 24, false);
					animation.addByPrefix('confirm', 'up confirm 2', 24, false);
				case 17:
					animation.addByPrefix('static', 'arrowRIGHT 2');
					animation.addByPrefix('pressed', 'right press 2', 24, false);
					animation.addByPrefix('confirm', 'right confirm 2', 24, false);

			}
		}
		updateHitbox();

		if(lastAnim != null)
		{
			playAnim(lastAnim, true);
		}
	}

	override function update(elapsed:Float) {
		if(resetAnim > 0) {
			resetAnim -= elapsed;
			if(resetAnim <= 0) {
				playAnim('static');
				resetAnim = 0;
			}
		}
		super.update(elapsed);
	}

	public function playAnim(anim:String, ?force:Bool = false) {
		animation.play(anim, force);
		if(animation.curAnim != null)
		{
			centerOffsets();
			centerOrigin();
		}
		if(useRGBShader) rgbShader.enabled = (animation.curAnim != null && animation.curAnim.name != 'static');
	}
}
