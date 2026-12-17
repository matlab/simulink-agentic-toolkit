---
type: Simulink Block Category
title: Sensors
description: "Pre-integrated sensor drivers for IMU, accelerometer, environmental, and distance (20 blocks)"
tags: [toolbox-kb, stm32-microcontroller-blockset, IMU, accelerometer, gyroscope, magnetometer, sensor]
status: stable
sources:
  - resource: matlab:stm32Environmentalsensorslib
source: toolbox_kb
managed_by: satk
library: STM32 Microcontroller Blockset
kb_folder: stm32-microcontroller-blockset
category: sensors
block_count: 20
generated: { by: satk-toolbox-build/1, at: "2026-12-14T12:55:52Z" }
---

# Sensors

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| CCS811 Air Quality Sensor | stm32Environmentalsensorslib/CCS811 Air Quality Sensor | R2026a+ | Measure equivalent CO2 and volatile organic compound levels for indoor air quality monitoring |
| HTS221 Humidity Sensor | stm32Environmentalsensorslib/HTS221 Humidity Sensor | R2026a+ | Measure relative humidity and temperature for environmental monitoring |
| LPS22HB Pressure Sensor | stm32Environmentalsensorslib/LPS22HB Pressure Sensor | R2026a+ | Measure barometric pressure for altitude estimation or weather monitoring |
| ADXL34x Accelerometer | stm32IMUsensorslib/ADXL34x Accelerometer | R2026a+ | Measure three-axis acceleration using an ADXL34x sensor for vibration or tilt detection |
| BMI160 IMU Sensor | stm32IMUsensorslib/BMI160 IMU Sensor | R2026a+ | Measure three-axis acceleration and angular rate using a Bosch BMI160 inertial measurement unit |
| BNO055 IMU Sensor | stm32IMUsensorslib/BNO055 IMU Sensor | R2026a+ | Get orientation estimation with onboard sensor fusion from a Bosch BNO055 absolute orientation sensor |
| ICM20948 IMU Sensor | stm32IMUsensorslib/ICM20948 IMU Sensor | R2026a+ | Track nine-axis motion combining accelerometer, gyroscope, and magnetometer from an ICM20948 |
| LIS3DH Accelerometer Sensor   | stm32IMUsensorslib/LIS3DH Accelerometer Sensor   | R2026a+ | Measure three-axis acceleration using an ST LIS3DH sensor for motion detection or inclination |
| LIS3MDL Magnetometer | stm32IMUsensorslib/LIS3MDL Magnetometer | R2026a+ | Measure the three-axis magnetic field for compass heading or magnetic anomaly detection |
| LSM303C IMU Sensor | stm32IMUsensorslib/LSM303C IMU Sensor | R2026a+ | Get combined accelerometer and magnetometer data from an ST LSM303C for tilt-compensated heading |
| LSM6DS3 IMU Sensor | stm32IMUsensorslib/LSM6DS3 IMU Sensor | R2026a+ | Get three-axis accelerometer and gyroscope data from an ST LSM6DS3 for motion tracking |
| LSM6DS3H IMU Sensor | stm32IMUsensorslib/LSM6DS3H IMU Sensor | R2026a+ | Get three-axis accelerometer and gyroscope data from an ST LSM6DS3H for high-performance motion sensing |
| LSM6DSL IMU Sensor | stm32IMUsensorslib/LSM6DSL IMU Sensor | R2026a+ | Get low-power three-axis accelerometer and gyroscope data from an ST LSM6DSL inertial sensor |
| LSM6DSM IMU Sensor | stm32IMUsensorslib/LSM6DSM IMU Sensor | R2026a+ | Get three-axis accelerometer and gyroscope data from an ST LSM6DSM with OIS interface support |
| LSM6DSO IMU Sensor | stm32IMUsensorslib/LSM6DSO IMU Sensor | R2026a+ | Get three-axis accelerometer and gyroscope data from an ST LSM6DSO with machine learning core |
| LSM6DSR IMU Sensor | stm32IMUsensorslib/LSM6DSR IMU Sensor | R2026a+ | Get high-accuracy three-axis accelerometer and gyroscope data from an ST LSM6DSR inertial sensor |
| MPU6050 IMU Sensor | stm32IMUsensorslib/MPU6050 IMU Sensor | R2026a+ | Track six-axis motion combining accelerometer and gyroscope from an InvenSense MPU6050 |
| MPU9250 IMU Sensor | stm32IMUsensorslib/MPU9250 IMU Sensor | R2026a+ | Track nine-axis motion with accelerometer, gyroscope, and magnetometer from an InvenSense MPU9250 |
| VL53L0X Time Of Flight Sensor | stm32IMUsensorslib/VL53L0X Time Of Flight Sensor | R2026a+ | Measure distance using a laser time-of-flight sensor for ranging up to two meters |
| LIS3MDL Magnetometer Sensor | stm32l475vglib/LIS3MDL Magnetometer Sensor | R2026a+ | Measure magnetic field along X, Y, and Z axes and temperature from the LIS3MDL magnetometer, with per-axis data-freshness status. |
