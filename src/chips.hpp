/*
 * This code was taken and modified from termux-avrdude
 * <https://github.com/Vivek-Kumar-1907/termux-avrdude/issues>
 */

#include <stdlib.h>
#include <linux/usbdevice_fs.h>
#include <sys/ioctl.h>
#include <termios.h> 
#include <libusb-1.0/libusb.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <asm-generic/termbits-common.h>

typedef enum {
    CHIP_FTDI,    // 0403:6001
    CHIP_CH340,   // 1a86:7523
    CHIP_CP210X,  // 10c4:ea60
    CHIP_CDCACM,  //
    CHIP_UNKNOWN
} chip_type_t;
static chip_type_t g_chip = CHIP_UNKNOWN;

void detect_chip_type(int usb_dev_fd);
