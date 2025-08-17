#define min(x,y) ((x) < (y) ? (x) : (y));

int compare(int x, int y) {
	int a;
	a = min(x, y);
	return a;
}
