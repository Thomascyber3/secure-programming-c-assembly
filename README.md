
# Secure Programming — C & x86-64 Assembly

**Author:** Thomas R. Taylor Jr.  
**Institution:** University of Maryland Global Campus (UMGC)  
**Course:** CYOP 635 — Computing and Mathematics for Cyber Operations  
**Completed:** November–December 2026  
**Environment:** Authorized academic Kali Linux laboratory

## Project Overview

This project demonstrates practical experience with secure software development, low-level programming, Linux system calls, memory safety, network communication, and software security testing.

Through multiple graduate-level laboratory exercises, I implemented, compiled, modified, analyzed, and tested programs written in C and Assembly.

## Cybersecurity Skills Demonstrated

- Secure software development
- C programming
- 32-bit x86 and 64-bit x86-64 Assembly programming
- Input validation and bounded memory handling
- Buffer overflow prevention techniques
- Bitwise operations and conditional branching
- Linux system calls
- TCP client-server communication
- Software compilation, linking, and debugging
- Boundary testing and error handling
- Security evaluation of AI-generated source code

## Tools and Technologies

| Tool | Application |
|---|---|
| Kali Linux | Programming and testing environment |
| C | Secure input-handling application |
| NASM | Assembly language development |
| GNU Assembler (GAS) | x86-64 Assembly compilation |
| GCC | C compilation and warning enforcement |
| GNU ld | Executable linking |
| Nano | Source code editing |
| Netcat | Local TCP communication testing |
| Bash | Program execution and verification |
| ChatGPT | AI-assisted code generation and analysis |

## Project 1 — Assembly Language Calculator

Developed and tested a 32-bit Assembly program that accepts two integers and calculates their sum.

The exercise demonstrated:

- Register manipulation
- Arithmetic operations
- User input and output
- Numeric conversion
- Linux system calls

### Documented Result

| Input | Value |
|---|---:|
| First integer | 12 |
| Second integer | 6 |
| Calculated result | 18 |

## Project 2 — Assembly File Reader

Developed and tested a NASM program that prompts the user for a filename and displays the contents of the selected text file.

The program demonstrated:

- File descriptor management
- File-opening operations
- Reading and displaying file contents
- Closing file descriptors
- Error-handling concepts

## Project 3 — TCP Client-Server Programming

Analyzed, compiled, and tested Assembly-based TCP client and server examples within Kali Linux.

The exercises demonstrated:

- Socket creation
- TCP connection establishment
- Client-server data exchange
- Listening port configuration
- Network byte order
- Local network communication testing

### Documented Results

| Exercise | TCP Port | Result |
|---|---:|---|
| TCP client and server | 4444 | Bidirectional communication |
| NASM TCP server | 8080 | Message received |
| Modified TCP server | 8081 | Message received |

Communication was tested using the local loopback interface.

The port modification demonstrated configuration of network services at the Assembly language level.

TCP communication alone does not provide authentication or encryption.

## Project 4 — Secure C Input Validation

Evaluated an AI-assisted C program designed to accept bounded user input using a 16-byte character buffer.

The program implemented:

- Bounded input using fgets
- Input-length validation
- End-of-file handling
- Error handling
- Exit-status verification

### Compilation

The program was compiled using GCC with the following security-oriented warning options:

    gcc -m64 -Wall -Wextra -Werror secure_input.c -o secure_input

The documented compilation completed without reported warnings.

### Documented Security Test Results

| Test Case | Result | Exit Status |
|---|---|---:|
| Normal input | Accepted | 0 |
| 15-character input | Accepted | 0 |
| 16-character input | Rejected | 1 |
| Excessively long input | Rejected | 1 |
| End-of-file input | Rejected safely | 1 |

These results demonstrate bounded input handling and verification of expected error conditions.

## Project 5 — Assembly Permission Checking

Evaluated an AI-assisted x86-64 Assembly program that uses bitwise operations and conditional branching to determine whether a simulated write permission is enabled.

The write-permission bit was evaluated using a bitmask with a value of 2.

### Documented Results

| Permission Value | Binary | Write Permission | Exit Status |
|---|---|---|---:|
| 4 | 100 | Disabled | 1 |
| 6 | 110 | Enabled | 0 |

This exercise demonstrated:

- Bitwise AND operations
- Register manipulation
- Conditional branching
- Permission logic
- Linux exit-status verification

The program simulates permission checking and does not modify actual operating-system file permissions.

## AI-Assisted Software Security Evaluation

As part of CYOP 635, I researched and compared five AI coding assistants:

- GitHub Copilot
- Amazon Q Developer
- Gemini Code Assist
- ChatGPT
- JetBrains AI Assistant

ChatGPT was used in the practical C and Assembly programming experiments. The generated programs were independently compiled, executed, and tested.

The research emphasized:

- Human review of generated source code
- Secure coding standards
- Compiler warning enforcement
- Boundary testing
- Protection of sensitive information
- Responsible AI adoption
- Software development accountability

## Findings and Limitations

- The C program successfully rejected the documented oversized inputs.
- Assembly permission tests produced the expected results.
- TCP client-server communication was successfully demonstrated in a laboratory environment.
- The modified NASM server produced an assembler warning but successfully linked and executed.
- Successful laboratory testing does not establish that a program is free of all vulnerabilities.
- Production software would require additional security testing, static analysis, authentication, encryption, and code review.

## Professional Applications

The skills demonstrated in this project are relevant to:

- Cybersecurity Analyst
- Application Security Analyst
- Secure Software Developer
- Security Engineer
- Vulnerability Analyst
- Cyber Operations Analyst
- DevSecOps Analyst

## Source Attribution

The TCP programming exercises used assigned open-source examples:

- [Assembly-x64 TCP Client and Server — m4n3dw0lf](https://github.com/m4n3dw0lf/Assembly-x64)
- [ServerNasm — IslaMukheef](https://github.com/IslaMukheef/ServerNasm)

The secure C and Assembly permission-checking exercises used AI-assisted code generation, followed by independent compilation and testing.

## Conclusion

These exercises strengthened my understanding of secure programming, low-level system operations, software security testing, memory handling, and network communication.

They demonstrate my ability to evaluate program behavior, verify technical results, identify security considerations, and document findings.

## Professional Portfolio

[View my cybersecurity portfolio website](https://thomascyber3.github.io)

---

All exercises were conducted within authorized academic laboratory environments for educational and defensive cybersecurity purposes.



## Supporting Source Code

The following files contain transcriptions of the AI-assisted programs evaluated, compiled, and independently tested during my CYOP 635 graduate coursework.

| Source Code | Purpose |
|---|---|
| [Secure C Input Validation](secure_input.c) | Bounded input, length validation, and error handling |
| [Assembly Permission Checker](permission.s) | Bitwise operations, conditional branching, and simulated permission validation |

## Supporting Laboratory Evidence

### 1. Assembly Calculator

Successful compilation and execution of a 32-bit Assembly calculator, demonstrating integer addition and user input processing.

![Assembly Calculator](assembly-calculator-result.png)

### 2. Assembly File Reader

Successful execution of a NASM program that reads and displays the contents of a selected text file.

![Assembly File Reader](assembly-file-reader.png)

### 3. TCP Server Port Modification

Verified the modified TCP server listening on port 8081 and successfully receiving a message.

![TCP Server Communication](tcp-server-port-8081.png)

### 4. Secure C Compilation and Runtime Testing

Compiled the C program using strict GCC warning options and tested valid and oversized inputs.

![C Compilation and Runtime Testing](c-compilation-runtime-tests.png)

### 5. C Boundary and End-of-File Testing

Verified input-length restrictions, oversized input rejection, and safe handling of end-of-file conditions.

![C Boundary Testing](c-boundary-eof-tests.png)

### 6. Assembly Write Permission Disabled

Verified that permission value 4 produces a disabled write-permission result and exit status 1.

![Assembly Permission Disabled](assembly-permission-disabled.png)

### 7. Assembly Write Permission Enabled

Verified that permission value 6 produces an enabled write-permission result and exit status 0.

![Assembly Permission Enabled](assembly-permission-enabled.png)

---

These screenshots represent original academic laboratory evidence. The source code files are tested transcriptions of the AI-assisted programming examples. The permission exercise simulates permission logic rather than modifying actual operating-system permissions.
