
#define CHAR_ADDR 0x00100c91

int uart_main()
{
	unsigned char* addr = (unsigned char*) CHAR_ADDR;
	int time = 0, cnt = 0;

	switch(*addr) {
	case '1':
		time = 1e7;
		break;
	case '2':
		time = 2e7;
		break;
	case '3':
		time = 3e7;
		break;
	case '4':
		time = 4e7;
		break;
	case '5':
		time = 5e7;
		break;
	case '6':
		time = 6e7;
		break;
	case '7':
		time = 7e7;
		break;
	default:
		time = 1e8;
	}

	for(int i = 0; i < time; i++) {
		cnt++;
	}

	return 0;
}

