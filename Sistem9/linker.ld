OUTPUT_FORMAT(elf32-i386)
ENTRY(start)

PHDRS
{
  text PT_LOAD FLAGS(5); /* PF_R | PF_X  -> 4 + 1 = 5 (read + exec) */
  data PT_LOAD FLAGS(6); /* PF_R | PF_W  -> 4 + 2 = 6 (read + write) */
}

SECTIONS
{
  /* load address (keeps your original 1M) */
  . = 0x00100000;

  /* map .text into the 'text' program header (RX) */
  .text : { *(.text) } :text

  /* map .data into the 'data' program header (RW) */
  .data : { *(.data) } :data

  /* put .bss in the same RW data segment */
  .bss  : { *(.bss) } :data
}
