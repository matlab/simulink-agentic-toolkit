---
type: Simulink Block Category
title: Raspberry pi
description: Raspberry Pi hardware peripheral and sensor access (82 blocks)
tags: [toolbox-kb, raspberry-pi-blockset, raspberry, pi, gpio, sensor, iot]
status: stable
sources:
  - resource: matlab:raspberrypilib
source: toolbox_kb
managed_by: satk
library: Raspberry Pi Blockset
kb_folder: raspberry-pi-blockset
category: raspberry-pi
block_count: 82
generated: { by: satk-toolbox-build/1, at: "2026-12-14T13:24:11Z" }
---

# Raspberry pi

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Audio and Video | raspberrypilib/Audio and Video | R2023a+ | Access camera and audio peripherals on Raspberry Pi — use for video capture, image processing, or audio recording/playback on Pi hardware |
| Basic | raspberrypilib/Basic | R2023a+ | Access basic I/O on Raspberry Pi — use for GPIO read/write, PWM output, or general-purpose digital interfacing on Pi boards |
| Communication | raspberrypilib/Communication | R2023a+ | Access communication interfaces on Raspberry Pi — use for I2C, SPI, UART, or serial communication with external devices |
| Internet Of Things | raspberrypilib/Internet Of Things | R2023a+ | Access IoT connectivity on Raspberry Pi — use for MQTT, ThingSpeak, or cloud-based data exchange in IoT applications |
| Network  | raspberrypilib/Network  | R2023a+ | Access network interfaces on Raspberry Pi — use for TCP/IP, UDP, or Ethernet communication in networked embedded systems |
| Sense HAT | raspberrypilib/Sense HAT | R2023a+ | Access the Raspberry Pi Sense HAT add-on board — use for reading environmental sensors, IMU data, or controlling the 8x8 LED matrix |
| Sensors | raspberrypilib/Sensors | R2023a+ | Access external sensor modules on Raspberry Pi — use for reading temperature, humidity, distance, or other sensor data from connected peripherals |
| Utilities | raspberrypilib/Utilities | R2023a+ | Access utility functions on Raspberry Pi — use for system control, timing, file operations, or shell command execution on the Pi |
| 8x8 RGB LED Matrix | sensehatlib/8x8 RGB LED Matrix  | R2026a+ | Control pixel colors of the Sense HAT 8x8 RGB LED Matrix by writing individual pixels or displaying an 8x8 image. |
| ADS1x15 | raspberrypiBasiclib/ADS1x15 | R2026a+ | Read digital output data from the ADC result registers of ADS1015 and ADS1115 ADCs on Raspberry Pi. |
| BME280 Pressure Sensor | raspberrypienvironmentalsensorslib/BME280 Pressure Sensor | R2026a+ | Measure barometric air pressure, relative humidity, and ambient temperature from a BME280 sensor, with a data-freshness status output. |
| BMM150 Magnetometer | raspberrypiIMUsensorslib/BMM150 Magnetometer | R2026a+ | Measure magnetic field along X, Y, and Z axes in microtesla from a BMM150 sensor, with a data-freshness status output. |
| BMP280 Pressure Sensor | raspberrypienvironmentalsensorslib/BMP280 Pressure Sensor | R2026a+ | Measure barometric air pressure and ambient temperature from a BMP280 sensor, with a data-freshness status output. |
| eSpeak Text to Speech | raspberrypiAVlib/eSpeak Text to Speech | R2026a+ | Convert ASCII text input into speech with the eSpeak synthesizer and play it on the default audio device. |
| Joystick | sensehatlib/Joystick | R2026a+ | Read the current position of the Sense HAT five-position joystick as a uint8 value from 0 to 5. |
| LPS25H Pressure Sensor | sensehatlib/LPS25H Pressure Sensor | R2026a+ | Measure barometric air pressure in hectopascal and ambient temperature in degrees Celsius from the Sense HAT LPS25H sensor. |
| LSM9DS1 IMU Sensor | sensehatlib/LSM9DS1 IMU Sensor | R2026a+ | Measure linear acceleration, angular rate, and magnetic field along X, Y, and Z axes from the Sense HAT LSM9DS1 IMU. |
| NNG Receive | raspberrypiCommlib/NNG Receive | R2026a+ | Receive data through nanomsg-next-gen (NNG) using the publish/subscribe protocol and output it as an Nx1 array. |
| NNG Send | raspberrypiCommlib/NNG Send | R2026a+ | Send scalar or vector data through nanomsg-next-gen (NNG) using the publish/subscribe protocol. |
| Pan Tilt Hat | raspberrypiBasiclib/Pan Tilt Hat | R2026a+ | Control pan and tilt motions of a Pan Tilt HAT using the PCA9685-based PWM driver, with angles from -90 to 90 degrees. |
| Raspberry Pi Camera Video Capture | raspberrypiAVlib/Raspberry Pi Camera Video Capture | R2026b+ | Capture live video from a Raspberry Pi CSI camera module using the libcamera driver framework. |
| RTSP Video Stream Receive | raspberrypiAVlib/RTSP Video Stream Receive | R2026a+ | Receive video frames from a network RTSP stream on Raspberry Pi and output one image frame per sample time. |
| RTSP Video Stream Transmit | raspberrypiAVlib/RTSP Video Stream Transmit | R2026a+ | Stream image data from Raspberry Pi to the network over an RTSP video stream. |
| Serial Read | raspberrypiCommlib/Serial Read | R2026a+ | Read data from a serial device on Raspberry Pi and output the received values as an Nx1 array. |
| Serial Write | raspberrypiCommlib/Serial Write | R2026a+ | Write an Nx1 or 1xN array of data to a serial device from Raspberry Pi. |
| SSD1306 OLED Display | raspberrypiBasiclib/SSD1306 OLED Display | R2026a+ | Display text or an image buffer at a specified position on an SSD1306 OLED display connected to Raspberry Pi. |
| Standard Servo Write | raspberrypiBasiclib/Standard Servo Write | R2026a+ | Set the shaft position of a standard servo motor to an angle between 0 and 180 degrees from Raspberry Pi. |
| TMP102 Temperature Sensor | raspberrypienvironmentalsensorslib/TMP102 Temperature Sensor | R2026a+ | Read ambient temperature in degrees Celsius from a TMP102 sensor, with optional alert-pin threshold limits. |
| WebSocket Publish | raspberrypiNetworklib/WebSocket Publish | R2026a+ | Publish up to 10 one-dimensional data arrays in JSON format from a WebSocket server hosted on Raspberry Pi. |
| WebSocket Subscribe | raspberrypiNetworklib/WebSocket Subscribe | R2026a+ | Subscribe to JSON data received by a WebSocket server and output up to 10 signals with a validity status. |
| ADXL34x Accelerometer | raspberrypiIMUsensorslib/ADXL34x Accelerometer | R2026a+ | Measure linear acceleration along X, Y, and Z axes from an ADXL34x family accelerometer as a 1x3 vector in m/s^2. |
| ALSA Audio Capture | raspberrypiAVlib/ALSA Audio Capture | R2026a+ | Capture audio from the sound card using the ALSA driver framework, outputting an NxC array of samples per channel. |
| ALSA Audio Playback | raspberrypiAVlib/ALSA Audio Playback | R2026a+ | Send NxC int8, int16, or int32 audio data to the sound card for playback using the ALSA driver framework. |
| Audio File Read | raspberrypiAVlib/Audio File Read | R2026a+ | Read audio frames from an audio file selected on the host PC, outputting an NxC int16 array per channel. |
| BMI160 IMU Sensor | raspberrypiIMUsensorslib/BMI160 IMU Sensor | R2026a+ | Measure linear acceleration, angular rate, and temperature from a BMI160 sensor, plus magnetic field via a secondary BMM150 sensor. |
| CAN FD Receive | raspberrypiCommlib/CAN FD Receive | R2026b+ | Receive CAN FD messages from a CAN interface as a raw uint8 array or as a Simulink CAN Msg bus signal. |
| CAN FD Transmit | raspberrypiCommlib/CAN FD Transmit | R2026b+ | Transmit CAN FD messages over a CAN interface from a raw uint8 array or a CAN FD Pack bus signal, with optional bit rate switching. |
| CAN Receive | raspberrypiCommlib/CAN Receive | R2026a+ | Receive CAN messages from a CAN network as a raw uint8 array or as a Simulink CAN Msg bus signal. |
| CAN Transmit | raspberrypiCommlib/CAN Transmit | R2026a+ | Transmit CAN messages to a CAN network from a raw uint8 array or a bus signal from a CAN Pack block. |
| CCS811 Air Quality Sensor | raspberrypienvironmentalsensorslib/CCS811 Air Quality Sensor | R2026a+ | Measure equivalent CO2 (eCO2) and equivalent total volatile organic compound (eTVOC) concentration from a CCS811 air quality sensor. |
| Encoder | raspberrypiBasiclib/Encoder | R2026a+ | Measure the rotation of a motor as an int32 encoder tick count, with reset each sample or on a non-zero input. |
| External Interrupt | raspberrypiBasiclib/External Interrupt | R2026a+ | Trigger a downstream function-call subsystem from an interrupt service routine when the selected external interrupt occurs. |
| GPIO Read | raspberrypiBasiclib/GPIO Read | R2026a+ | Read the logical value of a Raspberry Pi GPIO pin configured as an input. |
| GPIO Write | raspberrypiBasiclib/GPIO Write | R2026a+ | Set the logical value of a Raspberry Pi GPIO pin configured as an output. |
| HTS221 Humidity Sensor | sensehatlib/HTS221 Humidity Sensor | R2026a+ | Measure relative humidity in percent and ambient temperature in degrees Celsius from the Sense HAT HTS221 humidity sensor. |
| HTTP Client | raspberrypiNetworklib/HTTP Client | R2026a+ | Send and receive data to and from an HTTP server over an HTTP(S) connection, with status, error, and response outputs. |
| I2C Controller Read | raspberrypiCommlib/I2C Controller Read | R2026a+ | Read data from an I2C peripheral device or an I2C peripheral device register, outputting an Nx1 array. |
| I2C Controller Write | raspberrypiCommlib/I2C Controller Write | R2026a+ | Write an array of data to an I2C peripheral device or an I2C peripheral device register. |
| ICM20948 IMU Sensor | raspberrypiIMUsensorslib/ICM20948 IMU Sensor | R2026a+ | Measure linear acceleration, angular velocity, magnetic field along X, Y, and Z axes, and temperature from an ICM20948 IMU sensor. |
| LED | raspberrypiBasiclib/LED | R2026a+ | Turn a built-in LED on the Raspberry Pi board on or off. |
| LPS22HB Pressure Sensor | raspberrypienvironmentalsensorslib/LPS22HB Pressure Sensor | R2026a+ | Measure barometric air pressure in Pascal and ambient temperature in degrees Celsius from an LPS22HB pressure sensor. |
| LSM303C IMU Sensor | raspberrypiIMUsensorslib/LSM303C IMU Sensor | R2026a+ | Measure linear acceleration, magnetic field along X, Y, and Z axes, and temperature from an LSM303C IMU sensor. |
| LSM6DS3 IMU Sensor | raspberrypiIMUsensorslib/LSM6DS3 IMU Sensor | R2026a+ | Measure linear acceleration and angular velocity along X, Y, and Z axes, and temperature from an LSM6DS3 IMU sensor. |
| LSM6DS3H IMU Sensor | raspberrypiIMUsensorslib/LSM6DS3H IMU Sensor | R2026a+ | Measure linear acceleration and angular velocity along X, Y, and Z axes, and temperature from an LSM6DS3H IMU sensor. |
| LSM6DSL IMU Sensor | raspberrypiIMUsensorslib/LSM6DSL IMU Sensor | R2026a+ | Measure linear acceleration and angular velocity along X, Y, and Z axes, and temperature from an LSM6DSL IMU sensor. |
| LSM6DSM IMU Sensor | raspberrypiIMUsensorslib/LSM6DSM IMU Sensor | R2026a+ | Measure linear acceleration and angular velocity along X, Y, and Z axes, and temperature from an LSM6DSM IMU sensor. |
| LSM6DSO IMU Sensor | raspberrypiIMUsensorslib/LSM6DSO IMU Sensor | R2026a+ | Measure linear acceleration and angular velocity along X, Y, and Z axes, and temperature from an LSM6DSO IMU sensor. |
| LSM6DSR IMU Sensor | raspberrypiIMUsensorslib/LSM6DSR IMU Sensor | R2026a+ | Measure linear acceleration and angular velocity along X, Y, and Z axes, and temperature from an LSM6DSR IMU sensor. |
| MQTT Publish | raspberrypiIOTlib/MQTT Publish | R2026a+ | Publish a string or uint8 ASCII payload to an MQTT broker on a specified topic, with optional retain flag. |
| MQTT Subscribe | raspberrypiIOTlib/MQTT Subscribe | R2026a+ | Subscribe to an MQTT topic and receive messages from the broker as an ASCII uint8 array, with selectable QoS. |
| Modbus TCP/IP Client Read | raspberrypiNetworklib/Modbus TCP//IP Client Read | R2026a+ | Read boolean or uint16 data from register(s) of a Modbus server device on the network as a Modbus TCP/IP client. |
| Modbus TCP/IP Client Write | raspberrypiNetworklib/Modbus TCP//IP Client Write | R2026a+ | Write boolean or uint16 data to specific register(s) of a Modbus server device over TCP/IP as a Modbus client. |
| Modbus TCP/IP Server Read | raspberrypiNetworklib/Modbus TCP//IP Server Read | R2026a+ | Read a register on the Raspberry Pi acting as a Modbus TCP/IP server device, outputting data and read status. |
| Modbus TCP/IP Server Write | raspberrypiNetworklib/Modbus TCP//IP Server Write | R2026a+ | Write boolean or uint16 data to specific register(s) of the Raspberry Pi acting as a Modbus TCP/IP server device. |
| PWM | raspberrypiBasiclib/PWM | R2026a+ | Generate a PWM square waveform on a specified output pin, with block input setting the duty cycle from 0 to 1. |
| Protocol Decoder | raspberrypiutilitieslib/Protocol Decoder | R2026a+ | Decode a uint8 byte stream into signals for specified packet fields, with header, terminator, and optional checksum validation. |
| Protocol Encoder | raspberrypiutilitieslib/Protocol Encoder | R2026a+ | Encode input data into a uint8 byte stream using a specified packet structure, header, terminator, and optional checksum. |
| SDL Video Display | raspberrypiAVlib/SDL Video Display | R2026a+ | Display a video stream on the Raspberry Pi using the Simple DirectMedia Layer (SDL) multimedia library. |
| SPI Controller Transfer | raspberrypiCommlib/SPI Controller Transfer | R2026a+ | Write data to and read data from an SPI peripheral device, outputting an array of the same size and type as the input. |
| SPI Register Read | raspberrypiCommlib/SPI Register Read | R2026a+ | Read data of specified type and length from registers of an SPI peripheral device, outputting an Nx1 array. |
| SPI Register Write | raspberrypiCommlib/SPI Register Write | R2026a+ | Write block input data to registers of an SPI peripheral device starting at a specified register address. |
| TCP/IP Receive | raspberrypiNetworklib/TCP//IP Receive | R2026a+ | Receive TCP/IP packets from another TCP/IP host on a network in server or client connection mode. |
| TCP/IP Send | raspberrypiNetworklib/TCP//IP Send | R2026a+ | Send TCP/IP packets to another TCP/IP host on a network in server or client connection mode. |
| TalkBack Read | raspberrypiIOTlib/TalkBack Read | R2026a+ | Read commands from a TalkBack ID queue on the ThingSpeak IoT analytics platform as a string or ASCII vector. |
| TalkBack Write | raspberrypiIOTlib/TalkBack Write | R2026a+ | Write commands to a TalkBack ID on the ThingSpeak IoT analytics platform, executed when the trigger input is non-zero. |
| ThingSpeak Read | raspberrypiIOTlib/ThingSpeak Read | R2026a+ | Read data stored in a ThingSpeak channel on the MathWorks IoT analytics platform. |
| ThingSpeak Write | raspberrypiIOTlib/ThingSpeak Write | R2026a+ | Send numeric scalar data to fields of a ThingSpeak channel on the MathWorks IoT analytics platform at a set update interval. |
| UDP Receive | raspberrypiNetworklib/UDP Receive | R2026a+ | Receive UDP packets from another UDP host on a network at the specified local IP port. |
| UDP Send | raspberrypiNetworklib/UDP Send | R2026a+ | Send UDP packets to another UDP host on a network at a specified remote IP address and port. |
| Ultrasonic Sensor | raspberrypisensorlib/Ultrasonic Sensor | R2026a+ | Measure the distance to an object in meters using an ultrasonic sensor, outputting 0 when out of range. |
| V4L2 Video Capture | raspberrypiAVlib/V4L2 Video Capture | R2026a+ | Capture video from a USB camera using the V4L2 driver framework, with configurable image size and pixel format. |
| VL53L0X Time Of Flight Sensor | raspberrypisensorlib/VL53L0X Time Of Flight Sensor | R2026a+ | Measure distance to a target in millimeters over a 25-degree field of view using a VL53L0X time-of-flight sensor. |
