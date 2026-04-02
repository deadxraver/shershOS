%define BOOT_ADDR   0x7C00
%define ENDL        0x0D, 0x0A
%define SECTOR_SZ   512
%define BOOT_MAGIC  0xAA55

%define BIOS_VIDEO_TELETYPE 0x0E
%define BIOS_VIDEO_PAGE     0x00

org BOOT_ADDR
bits 16

start:
  jmp   main

puts:
  push  si
  push  ax
.loop:
  lodsb         ; [rsi++] -> al
  test  al, al
  jz    .done

  mov   ah, BIOS_VIDEO_TELETYPE
  mov   bh, BIOS_VIDEO_PAGE
  int   0x10

  jmp   .loop
.done:
  pop   ax
  pop   si
  ret

main:
  xor   ax, ax
  mov   ds, ax  ; data segment

  mov   ss, ax  ; stack segment
  mov   sp, BOOT_ADDR

  mov   si, hello_str
  call  puts

  hlt

.halt:
  jmp   .halt

hello_str: db 'Hello world', ENDL, 0

times (SECTOR_SZ - 2) - ($-$$) db 0
dw BOOT_MAGIC
