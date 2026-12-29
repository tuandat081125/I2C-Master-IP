/* Doc gio tu Tiny RTC (DS1307). Block Design: DIV = 250 (100 kHz). Terminal 9600. */
#include "xil_io.h"
#include "xil_printf.h"
#include "sleep.h"
#include "xparameters.h"

#define I2C_BASE    0x44A00000u     /* i2cm_ip_0 */
#define CTRL        (I2C_BASE + 0x00)
#define STATUS      (I2C_BASE + 0x04)
#define TXD         (I2C_BASE + 0x08)
#define RXD         (I2C_BASE + 0x0C)

#define ST_BUSY     0x1
#define ST_DONE     0x2
#define ST_NACK     0x4

#define DS1307_ADDR 0x68
#define TIMEOUT     200000

#define I2C_OK      0
#define I2C_NACK    (-1)
#define I2C_HANG    (-2)

/* Dat 1 de ghi gio moi, nap chay 1 lan, roi tra ve 0 va nap lai */
#define SET_TIME    0

enum { CMD_START = 0, CMD_STOP = 1, CMD_WRITE = 2, CMD_READ = 3 };

/* giay, phut, gio (24h), thu, ngay, thang, nam - dang BCD */
static const u8 default_time[7] = { 0x00, 0x30, 0x14, 0x03, 0x29, 0x12, 0x26 };

static int i2c_cmd(u32 cmd, u32 nack)
{
    u32 n;

    for (n = 0; (Xil_In32(STATUS) & ST_BUSY) && n < TIMEOUT; n++) ;
    if (Xil_In32(STATUS) & ST_BUSY) return I2C_HANG;

    Xil_Out32(CTRL, (cmd << 1) | (nack << 3) | 1);

    for (n = 0; n < TIMEOUT; n++)
        if (Xil_In32(STATUS) & ST_DONE) return I2C_OK;
    return I2C_HANG;
}

static int i2c_send(u8 b)
{
    int r;

    Xil_Out32(TXD, b);
    r = i2c_cmd(CMD_WRITE, 0);
    if (r != I2C_OK) return r;
    return (Xil_In32(STATUS) & ST_NACK) ? I2C_NACK : I2C_OK;
}

/* START + dia chi ghi + dia chi thanh ghi */
static int i2c_begin(u8 dev, u8 reg)
{
    int r = i2c_cmd(CMD_START, 0);
    if (r == I2C_OK) r = i2c_send((u8)(dev << 1));
    if (r == I2C_OK) r = i2c_send(reg);
    return r;
}

static int i2c_write(u8 dev, u8 reg, const u8 *data, int len)
{
    int i, r, s;

    r = i2c_begin(dev, reg);
    for (i = 0; r == I2C_OK && i < len; i++)
        r = i2c_send(data[i]);

    s = i2c_cmd(CMD_STOP, 0);
    return r != I2C_OK ? r : s;
}

static int i2c_read(u8 dev, u8 reg, u8 *data, int len)
{
    int i, r, s;

    r = i2c_begin(dev, reg);
    if (r == I2C_OK) r = i2c_cmd(CMD_START, 0);              /* repeated START */
    if (r == I2C_OK) r = i2c_send((u8)((dev << 1) | 1));

    for (i = 0; r == I2C_OK && i < len; i++) {
        r = i2c_cmd(CMD_READ, i == len - 1);                 /* NACK byte cuoi */
        if (r == I2C_OK) data[i] = (u8)Xil_In32(RXD);
    }

    s = i2c_cmd(CMD_STOP, 0);
    return r != I2C_OK ? r : s;
}

static int bcd2dec(u8 v)
{
    return (v >> 4) * 10 + (v & 0x0F);
}

int main(void)
{
    u8 t[7];
    int r, hour;

    xil_printf("\r\nTiny RTC demo\r\n");

    r = i2c_read(DS1307_ADDR, 0x00, t, 1);
    if (r != I2C_OK) {
        xil_printf("Khong doc duoc DS1307, loi %d\r\n", r);
        return -1;
    }

    /* bit 7 cua thanh ghi giay (CH) = 1: dong ho dang dung */
    if (SET_TIME || (t[0] & 0x80)) {
        r = i2c_write(DS1307_ADDR, 0x00, default_time, 7);
        xil_printf("Cai dat gio: %s\r\n", r == I2C_OK ? "OK" : "LOI");
    }

    while (1) {
        r = i2c_read(DS1307_ADDR, 0x00, t, 7);
        if (r != I2C_OK) {
            xil_printf("Loi doc I2C: %d\r\n", r);
        } else {
            if (t[2] & 0x40)    /* che do 12h */
                hour = bcd2dec(t[2] & 0x1F) % 12 + ((t[2] & 0x20) ? 12 : 0);
            else
                hour = bcd2dec(t[2] & 0x3F);

            xil_printf("%02d:%02d:%02d  %02d/%02d/20%02d\r\n",
                       hour, bcd2dec(t[1]), bcd2dec(t[0] & 0x7F),
                       bcd2dec(t[4]), bcd2dec(t[5]), bcd2dec(t[6]));
        }
        sleep(1);
    }
}