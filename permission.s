# CYOP 635 Project 4 - Thomas R. Taylor Jr.
# AI-assisted example independently compiled and tested in the UMGC lab.
# Transcribed from the project report screenshots for this portfolio.
# Simulated permission byte, not an operating-system file permission.
# Change permission to 6 and rebuild to demonstrate enabled write permission.

.intel_syntax noprefix
.global _start

.section .data
    permission: .byte 4

    disabled_msg: .ascii "Write permission disabled\n"
    disabled_len = . - disabled_msg

    enabled_msg: .ascii "Write permission enabled\n"
    enabled_len = . - enabled_msg

.section .text
_start:
    # Load the stored permission value
    movzx eax, BYTE PTR [rip + permission]

    # Isolate the write permission bit
    and eax, 2

    # Check whether write permission is enabled
    cmp eax, 0
    je write_disabled

write_enabled:
    # Display enabled message
    mov rax, 1
    mov rdi, 1
    lea rsi, [rip + enabled_msg]
    mov rdx, enabled_len
    syscall

    # Exit with status 0
    mov rax, 60
    mov rdi, 0
    syscall

write_disabled:
    # Display disabled message
    mov rax, 1
    mov rdi, 1
    lea rsi, [rip + disabled_msg]
    mov rdx, disabled_len
    syscall

    # Exit with status 1
    mov rax, 60
    mov rdi, 1
    syscall
