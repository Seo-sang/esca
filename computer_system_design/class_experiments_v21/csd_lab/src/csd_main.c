
#define csd_SW_ADDR 0x41210000

int csd_main()
{
	unsigned char* sw = (unsigned char*) csd_SW_ADDR;
	int time = 0, cnt;

	switch(*sw) {
	case 0x80:
		time = 1e7;
		break;
	case 0x40:
		time = 2e7;
		break;
	case 0x20:
		time = 3e7;
		break;
	case 0x10:
		time = 4e7;
		break;
	case 0x8:
		time = 5e7;
		break;
	case 0x4:
		time = 6e7;
		break;
	case 0x2:
		time = 7e7;
		break;
	case 0x1:
		time = 8e7;
		break;
	default:
		time = 1e8;
	}

	for(int i = 0; i < time; i++) {
		cnt++;
	}

	return 0;
}
