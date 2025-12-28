# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/project+rtthread")
  file(MAKE_DIRECTORY "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/project+rtthread")
endif()
file(MAKE_DIRECTORY
  "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/1"
  "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/project+rtthread"
  "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/project+rtthread/tmp"
  "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/project+rtthread/src/project+rtthread-stamp"
  "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/project+rtthread/src"
  "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/project+rtthread/src/project+rtthread-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/project+rtthread/src/project+rtthread-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "D:/opensource/rt-thread-v5.2.2/bsp/stm32/stm32h743-fire-H743XIH6pro/tmp/project+rtthread/src/project+rtthread-stamp${cfgdir}") # cfgdir has leading slash
endif()
