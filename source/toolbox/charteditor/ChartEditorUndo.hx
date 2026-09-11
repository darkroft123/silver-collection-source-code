package toolbox.charteditor;

class ChartEditorUndo {
	public static inline final MAX_UNDOS:Int = 100;

	public var undoList:Array<ChartEditorChange> = [];
	public var redoList:Array<ChartEditorChange> = [];
	public var savedLength:Int = 0;

	public function new() {}

	public function addToUndo(change:ChartEditorChange):Void {
		undoList.insert(0, change);
		redoList = [];
		if (undoList.length > MAX_UNDOS)
			undoList.pop();
	}

	public function undo():Null<ChartEditorChange> {
		if (undoList.length == 0)
			return null;
		var change = undoList.shift();
		redoList.insert(0, change);
		return change;
	}

	public function redo():Null<ChartEditorChange> {
		if (redoList.length == 0)
			return null;
		var change = redoList.shift();
		undoList.insert(0, change);
		return change;
	}

	public function save():Void {
		savedLength = undoList.length;
	}

	public var unsaved(get, never):Bool;

	function get_unsaved():Bool {
		return undoList.length != savedLength;
	}
}

enum ChartEditorChange {
	CCreateNotes(notes:Array<NoteCopyData>);
	CDeleteNotes(notes:Array<NoteCopyData>);
	CMoveNotes(notes:Array<NoteCopyData>, oldNotes:Array<NoteCopyData>);
	CEditSustains(notes:Array<NoteCopyData>, oldLengths:Array<Float>);
	CCreateEvents(events:Array<EventCopyData>);
	CDeleteEvents(events:Array<EventCopyData>);
	CMoveEvents(events:Array<EventCopyData>, oldEvents:Array<EventCopyData>);
	CChangeBPM(oldBpm:Float, newBpm:Float);
	CChangeSection(oldNotes:Array<Dynamic>, newNotes:Array<Dynamic>);
	CBundle(changes:Array<ChartEditorChange>);
}

typedef NoteCopyData = {
	var strumTime:Float;
	var noteData:Int;
	var sustainLength:Float;
	var character:Dynamic;
	var ?noteType:String;
	var section:Int;
}

typedef EventCopyData = {
	var name:String;
	var strumTime:Float;
	var value1:String;
	var value2:String;
}
