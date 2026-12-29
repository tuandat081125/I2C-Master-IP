#ifndef I2CM_IP_H
#define I2CM_IP_H

#include "xil_types.h"

/* Ma tra ve */
#define I2C_OK            0
#define I2C_ERR_NACK     -1   /* slave khong tra loi */
#define I2C_ERR_TIMEOUT  -2   /* IP khong hoan thanh lenh */

/* Khoi tao: truyen dia chi goc AXI cua i2cm_ip */
void i2c_init(UINTPTR base_addr);

/* dev: dia chi slave 7 bit (vd 0x68), reg: thanh ghi bat dau */
int i2c_write(u8 dev, u8 reg, const u8 *data, u32 len);
int i2c_read(u8 dev, u8 reg, u8 *data, u32 len);

#endif
