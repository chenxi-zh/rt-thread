# groups.cmake

# group Applications
add_library(Group_Applications OBJECT
  "${SOLUTION_ROOT}/applications/main.c"
)
target_include_directories(Group_Applications PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Applications PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_Applications_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_Applications_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_Applications PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)
target_link_libraries(Group_Applications PUBLIC
  Group_Applications_ABSTRACTIONS
)

# group Compiler
add_library(Group_Compiler OBJECT
  "${SOLUTION_ROOT}/../../../components/libc/compilers/armlibc/syscall_mem.c"
  "${SOLUTION_ROOT}/../../../components/libc/compilers/armlibc/syscalls.c"
  "${SOLUTION_ROOT}/../../../components/libc/compilers/common/cctype.c"
  "${SOLUTION_ROOT}/../../../components/libc/compilers/common/cstdlib.c"
  "${SOLUTION_ROOT}/../../../components/libc/compilers/common/cstring.c"
  "${SOLUTION_ROOT}/../../../components/libc/compilers/common/ctime.c"
  "${SOLUTION_ROOT}/../../../components/libc/compilers/common/cunistd.c"
  "${SOLUTION_ROOT}/../../../components/libc/compilers/common/cwchar.c"
)
target_include_directories(Group_Compiler PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Compiler PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_Compiler_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_Compiler_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_Compiler PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)
target_link_libraries(Group_Compiler PUBLIC
  Group_Compiler_ABSTRACTIONS
)

# group DeviceDrivers
add_library(Group_DeviceDrivers INTERFACE)
target_include_directories(Group_DeviceDrivers INTERFACE
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers INTERFACE
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_DeviceDrivers_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_DeviceDrivers_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_DeviceDrivers INTERFACE
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)

# file ../../../../../../components/drivers/core/device.c
add_library(Group_DeviceDrivers___________________components_drivers_core_device_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/core/device.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_core_device_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_core_device_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_core_device_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/core/device.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/ipc/completion_comm.c
add_library(Group_DeviceDrivers___________________components_drivers_ipc_completion_comm_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/ipc/completion_comm.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_ipc_completion_comm_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_ipc_completion_comm_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_ipc_completion_comm_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/ipc/completion_comm.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/ipc/completion_up.c
add_library(Group_DeviceDrivers___________________components_drivers_ipc_completion_up_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/ipc/completion_up.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_ipc_completion_up_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_ipc_completion_up_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_ipc_completion_up_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/ipc/completion_up.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/ipc/condvar.c
add_library(Group_DeviceDrivers___________________components_drivers_ipc_condvar_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/ipc/condvar.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_ipc_condvar_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_ipc_condvar_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_ipc_condvar_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/ipc/condvar.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/ipc/dataqueue.c
add_library(Group_DeviceDrivers___________________components_drivers_ipc_dataqueue_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/ipc/dataqueue.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_ipc_dataqueue_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_ipc_dataqueue_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_ipc_dataqueue_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/ipc/dataqueue.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/ipc/pipe.c
add_library(Group_DeviceDrivers___________________components_drivers_ipc_pipe_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/ipc/pipe.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_ipc_pipe_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_ipc_pipe_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_ipc_pipe_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/ipc/pipe.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/ipc/ringblk_buf.c
add_library(Group_DeviceDrivers___________________components_drivers_ipc_ringblk_buf_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/ipc/ringblk_buf.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_ipc_ringblk_buf_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_ipc_ringblk_buf_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_ipc_ringblk_buf_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/ipc/ringblk_buf.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/ipc/ringbuffer.c
add_library(Group_DeviceDrivers___________________components_drivers_ipc_ringbuffer_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/ipc/ringbuffer.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_ipc_ringbuffer_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_ipc_ringbuffer_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_ipc_ringbuffer_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/ipc/ringbuffer.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/ipc/waitqueue.c
add_library(Group_DeviceDrivers___________________components_drivers_ipc_waitqueue_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/ipc/waitqueue.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_ipc_waitqueue_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_ipc_waitqueue_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_ipc_waitqueue_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/ipc/waitqueue.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/ipc/workqueue.c
add_library(Group_DeviceDrivers___________________components_drivers_ipc_workqueue_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/ipc/workqueue.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_ipc_workqueue_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_ipc_workqueue_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_ipc_workqueue_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/ipc/workqueue.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/pin/dev_pin.c
add_library(Group_DeviceDrivers___________________components_drivers_pin_dev_pin_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/pin/dev_pin.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_pin_dev_pin_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_pin_dev_pin_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_pin_dev_pin_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/pin/dev_pin.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../components/drivers/serial/dev_serial.c
add_library(Group_DeviceDrivers___________________components_drivers_serial_dev_serial_c OBJECT
  "${SOLUTION_ROOT}/../../../components/drivers/serial/dev_serial.c"
)
target_include_directories(Group_DeviceDrivers___________________components_drivers_serial_dev_serial_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_DeviceDrivers___________________components_drivers_serial_dev_serial_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_IPC_SOURCE__
  >
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_DeviceDrivers___________________components_drivers_serial_dev_serial_c PUBLIC
  $<TARGET_PROPERTY:Group_DeviceDrivers,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../components/drivers/serial/dev_serial.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# group Drivers
add_library(Group_Drivers OBJECT
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/CMSIS/Device/ST/STM32H7xx/Source/Templates/arm/startup_stm32h743xx.s"
  "${SOLUTION_ROOT}/board/CubeMX_Config/Src/stm32h7xx_hal_msp.c"
  "${SOLUTION_ROOT}/board/board.c"
  "${SOLUTION_ROOT}/../libraries/HAL_Drivers/drivers/drv_gpio.c"
  "${SOLUTION_ROOT}/../libraries/HAL_Drivers/drivers/drv_usart.c"
  "${SOLUTION_ROOT}/../libraries/HAL_Drivers/drv_common.c"
)
target_include_directories(Group_Drivers PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Drivers PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_Drivers_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_Drivers_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_Drivers PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)
target_link_libraries(Group_Drivers PUBLIC
  Group_Drivers_ABSTRACTIONS
)
set(COMPILE_DEFINITIONS
  STM32H743xx
)
cbuild_set_defines(AS_ARM COMPILE_DEFINITIONS)
set_source_files_properties("${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/CMSIS/Device/ST/STM32H7xx/Source/Templates/arm/startup_stm32h743xx.s" PROPERTIES
  COMPILE_FLAGS "${COMPILE_DEFINITIONS}"
)

# group Finsh
add_library(Group_Finsh OBJECT
  "${SOLUTION_ROOT}/../../../components/finsh/shell.c"
  "${SOLUTION_ROOT}/../../../components/finsh/cmd.c"
  "${SOLUTION_ROOT}/../../../components/finsh/msh.c"
  "${SOLUTION_ROOT}/../../../components/finsh/msh_parse.c"
)
target_include_directories(Group_Finsh PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Finsh PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_Finsh_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_Finsh_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_Finsh PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)
target_link_libraries(Group_Finsh PUBLIC
  Group_Finsh_ABSTRACTIONS
)

# group Kernel
add_library(Group_Kernel INTERFACE)
target_include_directories(Group_Kernel INTERFACE
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel INTERFACE
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_Kernel_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_Kernel_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_Kernel INTERFACE
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)

# file ../../../../../../src/clock.c
add_library(Group_Kernel___________________src_clock_c OBJECT
  "${SOLUTION_ROOT}/../../../src/clock.c"
)
target_include_directories(Group_Kernel___________________src_clock_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_clock_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_clock_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/clock.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/components.c
add_library(Group_Kernel___________________src_components_c OBJECT
  "${SOLUTION_ROOT}/../../../src/components.c"
)
target_include_directories(Group_Kernel___________________src_components_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_components_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_components_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/components.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/cpu_up.c
add_library(Group_Kernel___________________src_cpu_up_c OBJECT
  "${SOLUTION_ROOT}/../../../src/cpu_up.c"
)
target_include_directories(Group_Kernel___________________src_cpu_up_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_cpu_up_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_cpu_up_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/cpu_up.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/defunct.c
add_library(Group_Kernel___________________src_defunct_c OBJECT
  "${SOLUTION_ROOT}/../../../src/defunct.c"
)
target_include_directories(Group_Kernel___________________src_defunct_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_defunct_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_defunct_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/defunct.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/idle.c
add_library(Group_Kernel___________________src_idle_c OBJECT
  "${SOLUTION_ROOT}/../../../src/idle.c"
)
target_include_directories(Group_Kernel___________________src_idle_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_idle_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_idle_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/idle.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/ipc.c
add_library(Group_Kernel___________________src_ipc_c OBJECT
  "${SOLUTION_ROOT}/../../../src/ipc.c"
)
target_include_directories(Group_Kernel___________________src_ipc_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_ipc_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_ipc_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/ipc.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/irq.c
add_library(Group_Kernel___________________src_irq_c OBJECT
  "${SOLUTION_ROOT}/../../../src/irq.c"
)
target_include_directories(Group_Kernel___________________src_irq_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_irq_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_irq_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/irq.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/kservice.c
add_library(Group_Kernel___________________src_kservice_c OBJECT
  "${SOLUTION_ROOT}/../../../src/kservice.c"
)
target_include_directories(Group_Kernel___________________src_kservice_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_kservice_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_kservice_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/kservice.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/mem.c
add_library(Group_Kernel___________________src_mem_c OBJECT
  "${SOLUTION_ROOT}/../../../src/mem.c"
)
target_include_directories(Group_Kernel___________________src_mem_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_mem_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_mem_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/mem.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/mempool.c
add_library(Group_Kernel___________________src_mempool_c OBJECT
  "${SOLUTION_ROOT}/../../../src/mempool.c"
)
target_include_directories(Group_Kernel___________________src_mempool_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_mempool_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_mempool_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/mempool.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/object.c
add_library(Group_Kernel___________________src_object_c OBJECT
  "${SOLUTION_ROOT}/../../../src/object.c"
)
target_include_directories(Group_Kernel___________________src_object_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_object_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_object_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/object.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/scheduler_comm.c
add_library(Group_Kernel___________________src_scheduler_comm_c OBJECT
  "${SOLUTION_ROOT}/../../../src/scheduler_comm.c"
)
target_include_directories(Group_Kernel___________________src_scheduler_comm_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_scheduler_comm_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_scheduler_comm_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/scheduler_comm.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/scheduler_up.c
add_library(Group_Kernel___________________src_scheduler_up_c OBJECT
  "${SOLUTION_ROOT}/../../../src/scheduler_up.c"
)
target_include_directories(Group_Kernel___________________src_scheduler_up_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_scheduler_up_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_scheduler_up_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/scheduler_up.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/thread.c
add_library(Group_Kernel___________________src_thread_c OBJECT
  "${SOLUTION_ROOT}/../../../src/thread.c"
)
target_include_directories(Group_Kernel___________________src_thread_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_thread_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_thread_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/thread.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# file ../../../../../../src/timer.c
add_library(Group_Kernel___________________src_timer_c OBJECT
  "${SOLUTION_ROOT}/../../../src/timer.c"
)
target_include_directories(Group_Kernel___________________src_timer_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Kernel___________________src_timer_c PUBLIC
  $<$<COMPILE_LANGUAGE:C,CXX>:
    __RT_KERNEL_SOURCE__
  >
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_DEFINITIONS>
)
target_compile_options(Group_Kernel___________________src_timer_c PUBLIC
  $<TARGET_PROPERTY:Group_Kernel,INTERFACE_COMPILE_OPTIONS>
)
set_source_files_properties("${SOLUTION_ROOT}/../../../src/timer.c" PROPERTIES
  COMPILE_OPTIONS ""
)

# group klibc
add_library(Group_klibc OBJECT
  "${SOLUTION_ROOT}/../../../src/klibc/kstring.c"
  "${SOLUTION_ROOT}/../../../src/klibc/kerrno.c"
  "${SOLUTION_ROOT}/../../../src/klibc/kstdio.c"
  "${SOLUTION_ROOT}/../../../src/klibc/rt_vsscanf.c"
  "${SOLUTION_ROOT}/../../../src/klibc/rt_vsnprintf_tiny.c"
)
target_include_directories(Group_klibc PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_klibc PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_klibc_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_klibc_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_klibc PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)
target_link_libraries(Group_klibc PUBLIC
  Group_klibc_ABSTRACTIONS
)

# group libcpu
add_library(Group_libcpu OBJECT
  "${SOLUTION_ROOT}/../../../libcpu/arm/cortex-m7/context_rvds.S"
  "${SOLUTION_ROOT}/../../../libcpu/arm/common/atomic_arm.c"
  "${SOLUTION_ROOT}/../../../libcpu/arm/common/div0.c"
  "${SOLUTION_ROOT}/../../../libcpu/arm/common/showmem.c"
  "${SOLUTION_ROOT}/../../../libcpu/arm/cortex-m7/cpu_cache.c"
  "${SOLUTION_ROOT}/../../../libcpu/arm/cortex-m7/cpuport.c"
)
target_include_directories(Group_libcpu PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_libcpu PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_libcpu_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_libcpu_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_libcpu PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)
target_link_libraries(Group_libcpu PUBLIC
  Group_libcpu_ABSTRACTIONS
)
set_source_files_properties("${SOLUTION_ROOT}/../../../libcpu/arm/cortex-m7/context_rvds.S" PROPERTIES
  COMPILE_DEFINITIONS "STM32H743xx"
)

# group Libraries
add_library(Group_Libraries OBJECT
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_uart.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_rcc.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_usart.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_rcc_ex.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_gpio.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_crc.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_cryp_ex.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_pwr.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_sram.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/CMSIS/Device/ST/STM32H7xx/Source/Templates/system_stm32h7xx.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_uart_ex.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_dma.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_cortex.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_usart_ex.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_pwr_ex.c"
  "${SOLUTION_ROOT}/../libraries/STM32H7xx_HAL/STM32H7xx_HAL_Driver/Src/stm32h7xx_hal_cryp.c"
)
target_include_directories(Group_Libraries PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_Libraries PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_Libraries_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_Libraries_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_Libraries PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)
target_link_libraries(Group_Libraries PUBLIC
  Group_Libraries_ABSTRACTIONS
)
