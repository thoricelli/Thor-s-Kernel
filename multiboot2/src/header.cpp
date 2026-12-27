/**
 * This file contains and embeds the multiboot header that GNU grub multiboot requires into the `.multiboot` section.
 */

#include <stdint.h>

// TODO: Move
#define MULTIBOOT2_HEADER_MAGIC 0xE85250D6

enum multiboot2_architecture
{
    PROTECTED_I386,
    MIPS = 4,
};

typedef struct multiboot2_header
{
    uint32_t magic;
    uint32_t architecture;
    uint32_t header_length;
    uint32_t checksum;
} multiboot2_header_t;

__attribute__((section(".multiboot"), used))
const multiboot2_header header = {
    .magic = MULTIBOOT2_HEADER_MAGIC,
    .architecture = multiboot2_architecture::PROTECTED_I386,
    .header_length = sizeof(header),
    .checksum = -(MULTIBOOT2_HEADER_MAGIC + multiboot2_architecture::PROTECTED_I386 + sizeof(header)),
};