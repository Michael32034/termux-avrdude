
#include <unistd.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <linux/usbdevice_fs.h>

#define CONTROL_SOCK "/data/data/com.termux/files/home/.ptyserial.sock"


int setup_control_socket();

void set_dtr_rts(int usb_dev_fd, int dtr, int rts);
void set_dtr_rts_ch340(int usb_dev_fd, int dtr, int rts);
void set_dtr_rts_cp210x(int usb_dev_fd, int dtr, int rts);
void set_dtr_rts_ftdi(int usb_dev_fd, int dtr, int rts);
void set_dtr_rts_cdcacm(int usb_dev_fd, int dtr, int rts);
