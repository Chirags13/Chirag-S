#include <stdbool.h>

bool should_trigger_fallback_mode(float sensor_temp, bool watchdog_timeout) {
  const float max_temp = 95.0f;
  return watchdog_timeout || sensor_temp > max_temp;
}
