`include "Z80_REG.vh"

////////////////////////////////////////////////////////////////////////////////
// Register Decode. Input argument bits:
// 0-2 = Requested register (0-7 for B-A) except 6 - (HL)
// 3   = EXA - EX AF, AF' status
// 4   = EXX - EXX status
// 5   = IX Prefix
// 6   = IY Prefix

module REG_DECODE ( 

    input					IY,
    input					IX,
    input					EXX,
    input  					EXA,
    input  reg		[ 2: 0]	REG_NUM,

    output reg		[ 4: 0]	REG8_INDEX,                  // Output index for 8 bit reg
    output reg		[ 3: 0]	REG16_INDEX                  // Output index for 16 bit reg
);

`include "..\\Global.vh"

localparam REG_B   = 0;
localparam REG_C   = 1;
localparam REG_D   = 2;
localparam REG_E   = 3;
localparam REG_H   = 4;
localparam REG_L   = 5;
localparam REG_A   = 6;
localparam REG_F   = 7;

localparam REG_B_  = 8;
localparam REG_C_  = 9;
localparam REG_D_  = 10;
localparam REG_E_  = 11;
localparam REG_H_  = 12;
localparam REG_L_  = 13;
localparam REG_A_  = 14;
localparam REG_F_  = 15;

localparam REG_IXH = 16;
localparam REG_IXL = 17;
localparam REG_IYH = 18;
localparam REG_IYL = 19;

localparam REG_I   = 20;
localparam REG_R   = 21;

localparam REG_SPH = 22;
localparam REG_SPL = 23;

localparam REG_BC  = 0;
localparam REG_DE  = 1;
localparam REG_HL  = 2;
localparam REG_AF  = 3;

localparam REG_BC_ = 4;
localparam REG_DE_ = 5;
localparam REG_HL_ = 6;
localparam REG_AF_ = 7;

localparam REG_IX  = 8;
localparam REG_IY  = 9;

localparam REG_IR  = 10;
localparam REG_SP  = 11;


assign REG8_INDEX  = LOOKUP8( { IY, IX, EXX, EXA, REG_NUM });

assign REG16_INDEX = LOOKUP16({ IY, IX, EXX, EXA, REG_NUM });


function automatic	[ 4: 0] LOOKUP8( 			// -1 -1 -1- -1- ---3---
												// IY IX EXX EXA REG_NUM
	input			[ 6: 0] REG_ID
);
    localparam REG_NA = 5'b11111;

	casez(REG_ID)

        'bzz0z000: LOOKUP8 = REG_B;             // B  (IY/IX/EXX/EXA zz0z) 000 gives B

        'bzz1z000: LOOKUP8 = REG_B_;            // B' (IY/IX/EXX/EXA zz1z) 000 gives B'

        'bzz0z001: LOOKUP8 = REG_C;             // C  (IY/IX/EXX/EXA zz0z) 001 gives C

        'bzz1z001: LOOKUP8 = REG_C_;            // C' (IY/IX/EXX/EXA zz1z) 001 gives C'


        'bzz0z010: LOOKUP8 = REG_D;             // D  (IY/IX/EXX/EXA zz0z) 010 gives D

        'bzz1z010: LOOKUP8 = REG_D_;            // D' (IY/IX/EXX/EXA zz1z) 010 gives D'

        'bzz0z011: LOOKUP8 = REG_E;             // E  (IY/IX/EXX/EXA zz0z) 011 gives E

        'bzz1z011: LOOKUP8 = REG_E_;            // E' (IY/IX/EXX/EXA zz1z) 011 gives E'


        'b000z100: LOOKUP8 = REG_H;             // H  (IY/IX/EXX/EXA 000z) 100 gives H

        'b001z100: LOOKUP8 = REG_H_;            // H' (IY/IX/EXX/EXA 001z) 100 gives H'

        'b000z101: LOOKUP8 = REG_L;             // L  (IY/IX/EXX/EXA 000z) 101 gives L

        'b001z101: LOOKUP8 = REG_L_;            // L' (IY/IX/EXX/EXA 001z) 101 gives L'


        'b01zz100: LOOKUP8 = REG_IXH;           // H  (IY/IX/EXX/EXA 01zz) 100 gives IXH

        'b10zz100: LOOKUP8 = REG_IYH;           // H  (IY/IX/EXX/EXA 10zz) 100 gives IYH

        'b01zz101: LOOKUP8 = REG_IXL;           // L  (IY/IX/EXX/EXA 01zz) 101 gives IXL

        'b10zz101: LOOKUP8 = REG_IYL;           // L  (IY/IX/EXX/EXA 10zz) 101 gives IYL


        'bzzz0111: LOOKUP8 = REG_A;             // A  (IY/IX/EXX/EXA zzz0) 111 gives A

        'bzzz1111: LOOKUP8 = REG_A_;            // A' (IY/IX/EXX/EXA zzz1) 111 gives A'


    	default:   LOOKUP8 = REG_NA;            // This should never happen but is here to prevent inferred latches

    endcase

endfunction


function automatic	[ 3: 0] LOOKUP16( 			// -1 -1 -1- -1- ---3---
												// IY IX EXX EXA REG_NUM
	input			[ 6: 0] REG_ID

);
    localparam REG_NA = 4'b1111;

    casez(REG_ID)

        'bzz0zz00: LOOKUP16 = REG_BC;           // BC  (IX/IY/EXX/EXA zz0z) - Both sets - 00 gives BC

        'bzz1zz00: LOOKUP16 = REG_BC_;          // BC' (IY/IX/EXX/EXA zz1z) - Both sets - 00 gives BC'

        'bzz0zz01: LOOKUP16 = REG_DE;           // DE  (IY/IX/EXX/EXA zz0z) - Both sets - 01 gives DE

        'bzz1zz01: LOOKUP16 = REG_DE_;          // DE' (IY/IX/EXX/EXA zz1z) - Both sets - 01 gives DE'

        'b000zz10: LOOKUP16 = REG_HL;           // HL  (IY/IX/EXX/EXA 000z) - Both sets - 10 gives HL

        'b001zz10: LOOKUP16 = REG_HL_;          // HL' (IY/IX/EXX/EXA 001z) - Both sets - 10 gives HL'

        'b01zzz10: LOOKUP16 = REG_IX;           // HL  (IY/IX/EXX/EXA 01zz) - Both sets - 10 gives IX

        'b10zzz10: LOOKUP16 = REG_IY;           // HL  (IY/IX/EXX/EXA 10zz) - Both sets - 10 gives IY

        'bzzzz011: LOOKUP16 = REG_SP;           // SP  (IY/IX/EXX/EXA zzzz) - Set 0     - 11 gives SP

        'bzzz0111: LOOKUP16 = REG_AF;           // AF  (IY/IX/EXX/EXA zzz0) - Set 1     - 11 gives AF

        'bzzz1111: LOOKUP16 = REG_AF_;          // AF' (IY/IX/EXX/EXA zzz1) - Set 1     - 11 gives AF'

        default:   LOOKUP16 = REG_NA;           // This should never happen but is here to prevent inferred latches

    endcase

endfunction

endmodule
