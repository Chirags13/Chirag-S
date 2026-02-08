#ifndef CONTROL_LOGIC_H
#define CONTROL_LOGIC_H

#include <stdbool.h>

bool should_trigger_fallback_mode(float sensor_temp, bool watchdog_timeout);

#endif
