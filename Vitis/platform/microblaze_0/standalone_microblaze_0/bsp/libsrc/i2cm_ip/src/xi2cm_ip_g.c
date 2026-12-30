#include "xi2cm_ip.h"

XI2cm_ip_Config XI2cm_ip_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"xlnx,i2cm-ip-1.0", /* compatible */
		0x44a00000 /* reg */
	},
	 {
		 NULL
	}
};