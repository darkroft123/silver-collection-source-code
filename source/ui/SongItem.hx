package ui;

import flixel.FlxSprite;
import flixel.group.FlxGroup;
import flixel.math.FlxMath;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import game.FreeplaySong;
import game.Highscore;
import utilities.Options;

/**
 * A single Freeplay song entry (box, icon, name, composer/charter, stars).
 * Every sprite smoothly lerps toward its target layout, so selection changes,
 * scrolling and entering the menu are animated. The selected item also has
 * an idle float, wobbling stars and a beat pulse.
 */
class SongItem extends FlxGroup {
	public var bg:FlxSprite;
	public var songText:FlxText;
	public var icon:HealthIcon;
	public var compLbl:FlxText;
	public var compVal:FlxText;
	public var chartLbl:FlxText;
	public var chartVal:FlxText;
	public var stars:Array<FlxSprite> = [];

	/** Sprites whose position is animated (icon included if present). */
	var animated:Array<FlxSprite> = [];
	var baseX:Array<Float> = [];
	var baseY:Array<Float> = [];
	var curX:Array<Float> = [];
	var curY:Array<Float> = [];

	var selected:Bool = false;
	var slot:Int = 0;
	var initialized:Bool = false;

	var targetScale:Float = 0.7;
	var curScale:Float = 0.7;
	var targetAlpha:Float = 0.8;
	var curAlpha:Float = 0;

	var time:Float = 0;
	var beatPulse:Float = 0;
	var entranceDelay:Float = 0;
	var lastStarCount:Int = -1;
	var lastSongName:String = null;

	static inline var SLOT_HEIGHT:Float = 200;

	public function new() {
		super();

		bg = new FlxSprite(40, 0, Paths.gpuBitmap("mainmenu/freeplay/SongBox"));
		add(bg);

		if (Options.getData("healthIcons")) {
			icon = new HealthIcon("placeholder");
			add(icon);
		}

		songText = new FlxText(50, 0, 600, "");
		songText.setFormat(Paths.font("Contb___.ttf"), 38, FlxColor.BLACK, LEFT);
		add(songText);

		compLbl = new FlxText(50, 0, 120, "COMPOSER");
		compLbl.setFormat(Paths.font("Contb___.ttf"), 20, FlxColor.WHITE, LEFT);
		add(compLbl);

		compVal = new FlxText(170, 0, 400, "");
		compVal.setFormat(Paths.font("Contb___.ttf"), 20, FlxColor.WHITE, LEFT);
		add(compVal);

		chartLbl = new FlxText(50, 0, 120, "CHARTER");
		chartLbl.setFormat(Paths.font("Contb___.ttf"), 20, FlxColor.WHITE, LEFT);
		add(chartLbl);

		chartVal = new FlxText(170, 0, 400, "");
		chartVal.setFormat(Paths.font("Contb___.ttf"), 20, FlxColor.WHITE, LEFT);
		add(chartVal);

		for (j in 0...3) {
			var star = new FlxSprite(0, 0, Paths.gpuBitmap("mainmenu/freeplay/EmpyStar"));
			add(star);
			stars.push(star);
		}

		animated = [bg, songText, compLbl, compVal, chartLbl, chartVal];
		if (icon != null)
			animated.push(icon);
		for (star in stars)
			animated.push(star);

		for (_ in animated) {
			baseX.push(0);
			baseY.push(0);
			curX.push(0);
			curY.push(0);
		}
	}

	public function updateData(song:FreeplaySong, curDiffString:String):Void {
		var meta = song.metadata;

		songText.text = song.name;
		if (icon != null && lastSongName != song.name) {
			var iconName:String = (song.icon != null && song.icon != "") ? song.icon : "placeholder";
			icon.setupIcon(iconName);
			icon.visible = true;
		}
		lastSongName = song.name;

		compVal.text = (meta != null && meta.composer != null && meta.composer != "") ? meta.composer : "None";
		chartVal.text = (meta != null && meta.charter != null && meta.charter != "") ? meta.charter : "None";

		var starCount:Int = Highscore.getSongStars(song.name, curDiffString);
		if (starCount != lastStarCount) {
			lastStarCount = starCount;
			for (j in 0...stars.length) {
				stars[j].loadGraphic(Paths.gpuBitmap(j < starCount ? "mainmenu/freeplay/Star" : "mainmenu/freeplay/EmpyStar"));
			}
		}
		for (star in stars)
			star.visible = true;
	}

	/**
	 * Computes the target layout.
	 * @param i          visible slot index
	 * @param isSelected whether this slot holds the selected song
	 * @param shift      how many slots the list scrolled (+1 = moved down the list)
	 */
	public function updateLayout(i:Int, isSelected:Bool, shift:Int = 0):Void {
		slot = i;
		var scale:Float = isSelected ? 1 : 0.7;
		var offsetX:Float = isSelected ? 0 : -100;
		var iconExtraX:Float = isSelected ? 0 : 80;
		var selChartLblOff:Float = isSelected ? -30 : 0;
		var selChartValOff:Float = isSelected ? 90 : 0;
		var selCompLblOff:Float = isSelected ? 70 : 0;
		var selCompValOff:Float = isSelected ? 110 : 0;
		var locobots:Float = isSelected ? 20 : 0;
		var baseYPos:Float = 100 + i * SLOT_HEIGHT;

		targetScale = scale;
		targetAlpha = isSelected ? 1 : 0.8;

		// --- target positions (same layout as before) ---
		var bgX = 40 + offsetX;
		var bgY = baseYPos - 50;

		var chartLblX = 50 + 180 + offsetX + 40 + selChartLblOff;
		var rowY = baseYPos + 80 + locobots;
		var chartValX = chartLblX + 50 + selChartValOff;

		var defaultCompLblX:Float = chartLblX + 170 + selCompLblOff;
		var minCompLblX:Float = chartValX + chartVal.textField.textWidth + 16;
		var compLblX = (minCompLblX > defaultCompLblX) ? minCompLblX : defaultCompLblX;
		var compValX = compLblX + 50 + selCompValOff;

		setBase(bg, bgX, bgY);
		setBase(songText, 50 + 160 + offsetX, baseYPos);
		setBase(chartLbl, chartLblX, rowY);
		setBase(chartVal, chartValX, rowY);
		setBase(compLbl, compLblX, rowY);
		setBase(compVal, compValX, rowY);
		if (icon != null)
			setBase(icon, 50 + offsetX + iconExtraX, baseYPos - 10);

		for (j in 0...stars.length) {
			if (isSelected)
				setBase(stars[j], bgX + bg.width - 120 - (j * 50), bgY);
			else
				setBase(stars[j], bgX + bg.width - 200 - (j * 40), bgY + 25);
		}

		if (!initialized) {
			// Entrance: slide in from the left, staggered per slot
			initialized = true;
			entranceDelay = i * 0.08;
			for (k in 0...animated.length) {
				curX[k] = baseX[k] - 700;
				curY[k] = baseY[k];
			}
			curScale = scale;
			curAlpha = 0;
		} else if (shift != 0) {
			// Scrolling: new content comes from the direction we moved
			var dir:Int = shift > 0 ? 1 : -1;
			for (k in 0...animated.length)
				curY[k] += dir * SLOT_HEIGHT * 0.6;
			curAlpha = Math.min(curAlpha, 0.35);
		}

		if (isSelected && !selected)
			beatPulse = 1; // little pop when becoming selected

		selected = isSelected;

		bg.visible = songText.visible = true;
		compLbl.visible = compVal.visible = true;
		chartLbl.visible = chartVal.visible = true;
		if (icon != null)
			icon.visible = true;

		applyTransforms();
	}

	inline function setBase(spr:FlxSprite, x:Float, y:Float):Void {
		var k = animated.indexOf(spr);
		if (k < 0) return;
		baseX[k] = x;
		baseY[k] = y;
	}

	/** Called by FreeplayState on every beat for the selected item. */
	public function beatHit():Void {
		if (selected)
			beatPulse = 1;
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);

		time += elapsed;

		if (entranceDelay > 0) {
			entranceDelay -= elapsed;
			applyTransforms();
			return;
		}

		var posLerp:Float = Math.min(1, elapsed * 11);
		var fadeLerp:Float = Math.min(1, elapsed * 8);

		for (k in 0...animated.length) {
			curX[k] = FlxMath.lerp(curX[k], baseX[k], posLerp);
			curY[k] = FlxMath.lerp(curY[k], baseY[k], posLerp);
		}
		curScale = FlxMath.lerp(curScale, targetScale, posLerp);
		curAlpha = FlxMath.lerp(curAlpha, targetAlpha, fadeLerp);
		beatPulse = Math.max(0, beatPulse - elapsed * 4);

		applyTransforms();
	}

	function applyTransforms():Void {
		// Idle float: stronger on the selected item, subtle on the others
		var amp:Float = selected ? 1 : 0.35;
		var phase:Float = slot * 1.3;
		var floatY:Float = Math.sin(time * 2.2 + phase) * 6 * amp;
		var floatX:Float = Math.sin(time * 1.4 + phase) * 5 * amp;

		var pulse:Float = beatPulse * beatPulse; // ease-out feel
		var boxScale:Float = curScale * (1 + pulse * 0.035);

		for (k in 0...animated.length) {
			var spr = animated[k];
			spr.x = curX[k] + floatX;
			spr.y = curY[k] + floatY;
		}

		bg.scale.set(boxScale, boxScale);
		bg.alpha = curAlpha;

		// Song name: pops on the beat and swings very slightly
		var nameScale:Float = curScale * (1 + pulse * 0.08);
		songText.scale.set(nameScale, nameScale);
		songText.angle = selected ? Math.sin(time * 1.8) * 1.5 : 0;
		songText.alpha = curAlpha;

		for (t in [compLbl, compVal, chartLbl, chartVal]) {
			t.scale.set(curScale, curScale);
			t.alpha = curAlpha;
		}
		// Labels gently breathe on the selected item
		if (selected) {
			var breathe:Float = 0.75 + Math.sin(time * 3) * 0.25;
			compLbl.alpha = chartLbl.alpha = curAlpha * breathe;
		}

		// Stars: wave + rotation, bigger pop on beat when selected
		for (j in 0...stars.length) {
			var star = stars[j];
			var k = animated.indexOf(star);
			var wave:Float = selected ? Math.sin(time * 4 + j * 0.9) * 5 : 0;
			star.y = curY[k] + floatY + wave;
			star.angle = selected ? Math.sin(time * 2.5 + j) * 12 : 0;
			var s:Float = curScale * (1 + pulse * (selected ? 0.25 : 0));
			star.scale.set(s, s);
			star.alpha = curAlpha;
		}
	}

	public function setItemVisible(state:Bool):Void {
		bg.visible = songText.visible = compLbl.visible = compVal.visible = chartLbl.visible = chartVal.visible = state;
		if (icon != null)
			icon.visible = state;
		for (star in stars)
			star.visible = state;
	}
}
