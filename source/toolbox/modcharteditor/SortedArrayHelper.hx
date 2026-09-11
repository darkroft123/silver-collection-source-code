package toolbox.modcharteditor;

class SortedArrayHelper {
	public static function addSorted<T>(arr:Array<T>, item:T, sortFunc:T->Float):Void {
		var lo = 0;
		var hi = arr.length;
		while (lo < hi) {
			var mid = (lo + hi) >> 1;
			if (sortFunc(arr[mid]) < sortFunc(item))
				lo = mid + 1;
			else
				hi = mid;
		}
		arr.insert(lo, item);
	}

	public static function binarySearch<T>(arr:Array<T>, target:Float, getVar:T->Float):Int {
		var lo = 0;
		var hi = arr.length;
		while (lo < hi) {
			var mid = (lo + hi) >> 1;
			if (getVar(arr[mid]) < target)
				lo = mid + 1;
			else
				hi = mid;
		}
		return lo;
	}
}
