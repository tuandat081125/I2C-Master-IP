## I2C trên Pmod JA - Arty A7-35
## SCL: JA1 = G13
set_property -dict { PACKAGE_PIN G13 IOSTANDARD LVCMOS33 } [get_ports { scl_0 }]
## SDA: JA2 = B11
set_property -dict { PACKAGE_PIN B11 IOSTANDARD LVCMOS33 } [get_ports { sda_0 }]

## Pull-up nội (yếu), vẫn cần điện trở kéo lên bên ngoài
set_property PULLUP true [get_ports { scl_0 sda_0 }]

## Tín hiệu bất đồng bộ, IP đã có mạch đồng bộ 2 FF
set_false_path -from [get_ports { scl_0 sda_0 }]
set_false_path -to   [get_ports { scl_0 sda_0 }]