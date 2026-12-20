# GameBoy Sokoban (Sharp SM83 Assembly / RGBDS)

A bare-metal, 6-level Sokoban puzzle game written in GameBoy (Sharp SM83) assembly language using the RGBDS toolchain.

## Overview & Key Features
- **11-State Finite State Machine (`state_table` / `jumploop`)**: Manages transitions across the Title screen, Level Select, Instructions, Pause menu, Win screen, and 6 playable levels via a jump-table dispatcher.
- **Collision & Box-Pushing Engine (`UpdateObjects`)**: Implements four-directional collision checks against wall coordinate lookup tables and box arrays, preventing illegal pushes (e.g., pushing a box into a wall or pushing two consecutive boxes).
- **VBlank-Safe VRAM Updates**: Tracks target-point occupancy using precomputed VRAM background addresses (`AddressForPointToDisappear` / `AddressForPointToReappear`) so tile updates (check marks and crosses) execute safely within VBlank without heavy runtime coordinate calculations.
- **Custom Graphics, Animation & Counters**: Includes custom 8×8 tile data for sprites, walls, boxes, and UI fonts, a pause-screen pushing animation loop, and 3-digit step/box-push counters displayed on the victory screen.

## Repository Structure
- `main.asm` — Entry point, 11-state main loops, FSM jump table, collision/pushing algorithms, input handling (`readKeys`), OAM/ShadowOAM management, and VBlank routines.
- `data.inc` — Game constants, custom 8×8 tile bitmaps, background tilemaps for all menus and 6 levels, wall coordinate arrays, VRAM address tables, and animation keyframes.
- `hardware.inc` — Standard GameBoy hardware register and memory-map definitions.
- `DigSys_Report(NewBee).pdf` — Technical report detailing the state-transition architecture, object-update logic, and VRAM target-point algorithm.

## Build & Run
Requires [RGBDS](https://rgbds.gbdev.io/) (`rgbasm`, `rgblink`, `rgbfix`) and a GameBoy emulator (e.g., BGB, SameBoy, or Emulicious):

```bash
rgbasm -o main.o main.asm
rgblink -o sokoban.gb main.o
rgbfix -v -p 0xFF sokoban.gb

> **Note:** Keep `main.asm`, `data.inc`, and `hardware.inc` in the same directory with exact filenames (case-sensitive), as `main.asm` includes them directly.
