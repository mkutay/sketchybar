// Prints the chip temperature in °C, read from the SMC (System Management Controller).
//
// TCMb is the SMC's own figure for the hottest CPU/GPU block, including a fixed margin of ~6°
// (checked on an M4 Pro; keys are undocumented and vary by chip). Averaging the per-core keys
// (Tp*) doesn't work: they return a dummy 40.0 while their cluster sleeps. Neither do the
// "PMU tdie" HID sensors: they sit in the power management chips and barely react to load.

#include <IOKit/IOKitLib.h>
#include <stdio.h>

enum { SMC_HANDLE_MESSAGE = 2, SMC_READ_KEY = 5 };

typedef struct {
    uint32_t key;
    uint8_t unused1[24];
    uint32_t size, type, attributes;
    uint8_t result, status, command;
    uint32_t index;
    float value;
    uint8_t unused2[28];
} SMCMessage;
_Static_assert(sizeof(SMCMessage) == 80, "AppleSMC only accepts 80-byte messages");

int main(void) {
    io_service_t service = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("AppleSMC"));
    io_connect_t smc;
    if (IOServiceOpen(service, mach_task_self(), 0, &smc) != KERN_SUCCESS) return 1;

    SMCMessage in = {.key = 'TCMb', .size = sizeof in.value, .command = SMC_READ_KEY}, out;
    size_t out_size = sizeof out;
    if (IOConnectCallStructMethod(smc, SMC_HANDLE_MESSAGE, &in, sizeof in, &out, &out_size) != KERN_SUCCESS) return 1;
    if (out.result != 0) return 1;

    printf("%.0f\n", out.value);
}
