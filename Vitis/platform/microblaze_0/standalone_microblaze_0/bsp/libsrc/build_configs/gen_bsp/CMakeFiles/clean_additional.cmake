# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "F:\\KMA\\TKHTN\\i2c_ip\\Vitis\\platform\\microblaze_0\\standalone_microblaze_0\\bsp\\include\\sleep.h"
  "F:\\KMA\\TKHTN\\i2c_ip\\Vitis\\platform\\microblaze_0\\standalone_microblaze_0\\bsp\\include\\xiltimer.h"
  "F:\\KMA\\TKHTN\\i2c_ip\\Vitis\\platform\\microblaze_0\\standalone_microblaze_0\\bsp\\include\\xtimer_config.h"
  "F:\\KMA\\TKHTN\\i2c_ip\\Vitis\\platform\\microblaze_0\\standalone_microblaze_0\\bsp\\lib\\libxiltimer.a"
  )
endif()
