# 📊 Total Average Grade Calculator  
### 8086 Assembly | EMU8086 Compatible

<p align="center">
  <img src="https://img.shields.io/badge/Language-8086%20Assembly-orange?style=for-the-badge" alt="Assembly Badge"/>
  <img src="https://img.shields.io/badge/Architecture-16--bit-blue?style=for-the-badge" alt="Architecture Badge"/>
  <img src="https://img.shields.io/badge/Platform-DOS-lightgrey?style=for-the-badge" alt="DOS Badge"/>
  <img src="https://img.shields.io/badge/Emulator-EMU8086-green?style=for-the-badge" alt="EMU8086 Badge"/>
</p>

---

## 📖 Overview
The **Total Average Grade Calculator** is a DOS-based 8086 Assembly program that computes the average of four user-entered grades.

The application utilizes BIOS and DOS interrupts for screen handling and user input operations.

---

## ✨ Features
- Accepts four 2-digit numeric grades (00–99)
- Performs ASCII-to-integer conversion
- Computes average using integer division
- Converts numeric results back to ASCII for display
- Allows user to restart or exit the program
- Structured console interface with formatted borders

---

## ⚙️ Technical Specifications
- **Architecture:** Intel 8086 (16-bit)
- **Memory Model:** `.model tiny`
- **Interrupts Used:**
  - `int 21h` – DOS input/output services
  - `int 10h` – BIOS video services

---

## 📦 Requirements
- EMU8086 Emulator (recommended)
- DOS-compatible execution environment

---

## 🚀 How to Run
1. Open EMU8086.
2. Create a new assembly file.
3. Paste the source code.
4. Assemble and run the program.
5. Enter four two-digit grades when prompted.

---

## ⚠️ Limitations
- Only supports two-digit numeric input.
- No validation for non-numeric characters.
- Displays integer average only (no decimal precision).

---

## 🎓 Purpose
This project demonstrates:
- Register manipulation
- Arithmetic operations in Assembly
- ASCII conversion techniques
- DOS interrupt handling
- Program flow control in 8086 Assembly

---
