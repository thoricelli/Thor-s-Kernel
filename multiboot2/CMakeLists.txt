project(multiboot2 LANGUAGES C CXX)

set(
    SOURCES
    src/multiboot2_info.cpp
)

add_library(multiboot2 STATIC ${SOURCES})

target_include_directories(multiboot2 PUBLIC ${PROJECT_SOURCE_DIR}/include)

target_compile_options(multiboot2 PRIVATE -ffreestanding -nostdlib -g)