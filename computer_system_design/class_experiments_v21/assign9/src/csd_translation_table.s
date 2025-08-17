// ------------------------------------------
//  Author: Prof. Taeweon Suh
//          Computer Science & Engineering
//          College of Informatics, Korea Univ.
//  Date:   June 01, 2022
//  
//  It is based on Boot code in Xilinx SDK
// ------------------------------------------

//Second Level Table
.globl	csd_MMUTable_lv2
.section .csd_mmu_tb1_lv2,"a"

csd_MMUTable_lv2:

/*
//-------------------------------
//----------figuare 2------------
//-------------------------------
//	1st 4KB : 0x20_0000 (VA) -> 0x40_0000 (PA)
//	2st 4KB : 0x20_1000 (VA) -> 0x40_1000 (PA)
//	3st 4KB : 0x20_2000 (VA) -> 0x40_2000 (PA)
.set	PAGE, 0x400000
.word	PAGE + 0x002
.set	PAGE, PAGE + 0x1000
.word	PAGE + 0x002
.set	PAGE, PAGE + 0x1000
.word	PAGE + 0x002
*/


//-------------------------------
//----------figuare 3------------
//-------------------------------
//	1st 4KB : 0x20_0000 (VA) -> 0x40_0000 (PA)
//	2st 4KB : 0x20_1000 (VA) -> 0x40_1000 (PA)
//	3st 4KB : 0x20_2000 (VA) -> 0x40_2000 (PA)
.set	PAGE, 0x400000
.word	PAGE + 0x002
.set	PAGE, PAGE + 0x2000
.word	PAGE + 0x002
.set	PAGE, PAGE - 0x2000
.word	PAGE + 0x002



.rept(0x200 - 6)
.word	PAGE + 0x002
.endr

//First Level Table
.globl  csd_MMUTable
.section .csd_mmu_tbl,"a"

csd_MMUTable:
	/* A 32-bit is required for each PTE (Page Table Entry).
	 * Each PTE covers a 1MB section.
	 * There are 4096 PTEs, so 16KB is required for the page table.
	 *
	 *  First 6 PTEs with the following translations
	 *     1st 1MB: 0x0000_0000 (VA) -> 0x0000_0000 (PA)
	 *     2nd 1MB: 0x0010_0000 (VA) -> 0x0010_0000 (PA)
	 *     3rd 1MB: 0x0020_0000 (VA) -> 0x0040_0000 (PA)
	 */
.set 	SECT, 0
.word	SECT + 0x15de6		/* S=b1 TEX=b101 AP=b11, Domain=b1111, C=b0, B=b1 */
.set	SECT, SECT + 0x100000
.word	SECT + 0x15de6		/* S=b1 TEX=b101 AP=b11, Domain=b1111, C=b0, B=b1 */
.set	SECT, SECT + 0x100000
.word	csd_MMUTable_lv2 + 0x1e1
.set	SECT, 0x3000000
.word	SECT + 0x15de6

.rept (0x200 - 6)
.word	SECT + 0x15de6		/* S=b1 TEX=b101 AP=b11, Domain=b1111, C=b0, B=b1 */
.endr

.end
