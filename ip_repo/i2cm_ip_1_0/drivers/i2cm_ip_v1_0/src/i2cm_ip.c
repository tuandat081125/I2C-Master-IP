#include "i2cm_ip.h"
#include "xil_io.h"

/* Thanh ghi cua i2cm_ip */
#define REG_CTRL    0x00
#define REG_STATUS  0x04
#define REG_TXDATA  0x08
#define REG_RXDATA  0x0C

#define CTRL_START  (1u << 0)
#define CTRL_CMD(c) ((u32)(c) << 1)
#define CTRL_NACK   (1u << 3)

#define ST_BUSY     (1u << 0)
#define ST_DONE     (1u << 1)
#define ST_ACK_ERR  (1u << 2)

enum { CMD_START = 0, CMD_STOP = 1, CMD_WRITE = 2, CMD_READ = 3 };

#define TIMEOUT_LOOPS 1000000u

static UINTPTR base;

static int wait_status(u32 mask, u32 value)
{
    u32 n;
    for (n = 0; n < TIMEOUT_LOOPS; n++) {
        if ((Xil_In32(base + REG_STATUS) & mask) == value)
            return I2C_OK;
    }
    return I2C_ERR_TIMEOUT;
}

/* Phat mot lenh va cho xong (polling) */
static int run_cmd(u32 cmd, u32 flags)
{
    if (wait_status(ST_BUSY, 0) != I2C_OK)
        return I2C_ERR_TIMEOUT;
    Xil_Out32(base + REG_CTRL, CTRL_CMD(cmd) | flags | CTRL_START);
    return wait_status(ST_DONE, ST_DONE);
}

static int write_byte(u8 b)
{
    Xil_Out32(base + REG_TXDATA, b);
    if (run_cmd(CMD_WRITE, 0) != I2C_OK)
        return I2C_ERR_TIMEOUT;
    return (Xil_In32(base + REG_STATUS) & ST_ACK_ERR) ? I2C_ERR_NACK : I2C_OK;
}

static int read_byte(u8 *b, int last)
{
    if (run_cmd(CMD_READ, last ? CTRL_NACK : 0) != I2C_OK)
        return I2C_ERR_TIMEOUT;
    *b = (u8)Xil_In32(base + REG_RXDATA);
    return I2C_OK;
}

/* START + dia chi ghi + dia chi thanh ghi */
static int select_reg(u8 dev, u8 reg)
{
    int r = run_cmd(CMD_START, 0);
    if (r == I2C_OK) r = write_byte((u8)(dev << 1));
    if (r == I2C_OK) r = write_byte(reg);
    return r;
}

void i2c_init(UINTPTR base_addr)
{
    base = base_addr;
    Xil_Out32(base + REG_CTRL, 0);   /* tat ngat, dung polling */
}

int i2c_write(u8 dev, u8 reg, const u8 *data, u32 len)
{
    u32 i;
    int r = select_reg(dev, reg);

    for (i = 0; i < len && r == I2C_OK; i++)
        r = write_byte(data[i]);

    if (run_cmd(CMD_STOP, 0) != I2C_OK && r == I2C_OK)
        r = I2C_ERR_TIMEOUT;
    return r;
}

int i2c_read(u8 dev, u8 reg, u8 *data, u32 len)
{
    u32 i;
    int r;

    if (len == 0)
        return I2C_OK;

    r = select_reg(dev, reg);
    if (r == I2C_OK) r = run_cmd(CMD_START, 0);            /* repeated START */
    if (r == I2C_OK) r = write_byte((u8)((dev << 1) | 1));

    for (i = 0; i < len && r == I2C_OK; i++)
        r = read_byte(&data[i], i == len - 1);             /* byte cuoi: NACK */

    if (run_cmd(CMD_STOP, 0) != I2C_OK && r == I2C_OK)
        r = I2C_ERR_TIMEOUT;
    return r;
}
