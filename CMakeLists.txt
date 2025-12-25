cmake_minimum_required(VERSION 3.10)
project(NightWatcher VERSION 1.0 LANGUAGES C)

# Install helper script (copied into the build directory for convenience)
# Usage after configure: ./install_dependencies.sh (run with sudo)
configure_file(
    ${PROJECT_SOURCE_DIR}/scripts/install_dependencies.sh
    ${PROJECT_BINARY_DIR}/install_dependencies.sh
    COPYONLY
)

# Set default build type to Debug if not specified
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Debug CACHE STRING "Build type" FORCE)
endif()

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)

# Debugging compiler flags
set(CMAKE_C_FLAGS_DEBUG "-g -O0 -Wall -Wextra" CACHE STRING "Debug C flags" FORCE)

# Include subdirectories
include_directories(
    ${PROJECT_SOURCE_DIR}
    ${PROJECT_SOURCE_DIR}/sqm-le
    ${PROJECT_SOURCE_DIR}/parser
    ${PROJECT_SOURCE_DIR}/config_file_handler
    ${PROJECT_SOURCE_DIR}/db_handler
    ${PROJECT_SOURCE_DIR}/command_handler
    ${PROJECT_SOURCE_DIR}/weather/AmbientWeather
    ${PROJECT_SOURCE_DIR}/send_data/GilinskyResearch
)


# Gather all source files
file(GLOB NIGHTWATCHER_SOURCES
    ${PROJECT_SOURCE_DIR}/main.c
    ${PROJECT_SOURCE_DIR}/sqm-le/*.c
    ${PROJECT_SOURCE_DIR}/parser/*.c
    ${PROJECT_SOURCE_DIR}/config_file_handler/*.c
    ${PROJECT_SOURCE_DIR}/db_handler/*.c
    ${PROJECT_SOURCE_DIR}/command_handler/*.c
    ${PROJECT_SOURCE_DIR}/weather/AmbientWeather/*.c
    ${PROJECT_SOURCE_DIR}/send_data/GilinskyResearch/*.c
)

add_executable(nightwatcher ${NIGHTWATCHER_SOURCES})

target_link_libraries(nightwatcher rrd pthread cjson curl)

# Convenience target to install system dependencies (Ubuntu/Debian).
# Example: cmake --build . --target install_deps
add_custom_target(install_deps
    COMMAND sudo bash ${PROJECT_BINARY_DIR}/install_dependencies.sh
    COMMENT "Installing NightWatcher system dependencies"
    VERBATIM
)

