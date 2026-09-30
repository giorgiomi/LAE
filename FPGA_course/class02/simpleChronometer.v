`define		defaultHalfPeriod	30'd62500000
`define		halfPeriod_100_Hz	30'd625000


module simpleChronometer	(	CLK_125M,
					SW,

					LED);

input		CLK_125M;
input		SW;

output	[7:0]	LED;

/****************************************/
/*** ... and hereafter what's left... ***/
/****************************************/

endmodule
