/* Doc gio tu Tiny RTC (DS1307). Block Design: DIV = 250 (100 kHz). Terminal 9600. */
#include "i2cm_ip.h"
#include "xil_printf.h"
#include "sleep.h"
#include "xparameters.h"

#define I2C_BASE    XPAR_I2CM_IP_0_BASEADDR
#define DS1307_ADDR 0x68

/* Dat 1 de ghi gio moi, nap chay 1 lan, roi tra ve 0 va nap lai */
#define SET_TIME    0

/* giay, phut, gio (24h), thu, ngay, thang, nam - dang BCD */
static const u8 default_time[7] = { 0x00, 0x30, 0x14, 0x03, 0x29, 0x12, 0x26 };

static int bcd2dec(u8 v)
{
    return (v >> 4) * 10 + (v & 0x0F);
}

int main(void)
{
    u8 t[7];
    int r, hour;

    xil_printf("\r\nTiny RTC demo\r\n");

    i2c_init(I2C_BASE);    /* bat buoc goi truoc i2c_read / i2c_write */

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
        sleep(1);    /* cho 1 giay */
    }
}