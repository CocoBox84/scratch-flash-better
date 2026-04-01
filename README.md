# Scratch 2.0 Editor & Player (Open Source Edition)

This repository contains the open‑source version of the **Scratch 2.0** editor and player.  
It is the same ActionScript‑based engine used on scratch.mit.edu before the transition to Scratch 3.0.

Scratch 2.0 is no longer under active development, but the source remains available for learning,
research, preservation, and experimentation. 
(And it's fun to play around with, and (at least for me) the easiest to learn (I learned about classes
because of me playing around with this code...))

---

## Features

- Full Scratch 2.0 project editor and player  
- 3D‑accelerated rendering mode (Flash Player 11.6+)  
- Compatibility mode for older Flash runtimes (Flash Player 10.2+)  
- Completely offline build system  
- No Gradle, no Ant, no external downloads  
- Only requirement: **Java** (JRE or JDK)

---

## Building Scratch 2.0

This repository includes a **self‑contained Apache Flex SDK** and a simple cross‑platform build script.

### ✔ Requirements
- **Java** (JRE or JDK, version 8 or later)

That’s it.  
No Gradle, no Ant, no installers, no SDK downloads.

---

## Build Commands
Want to build the official repo in 2026? Almost impossible.
This version does not use dead dependencies, so it's better.

From the project root:

### **3D‑accelerated version (Flash Player 11.6+)**
```
./build.sh 3D        # macOS / Linux
build.bat 3D         # Windows
```

Produces:
```
bin/Scratch.swf
```

### **Compatibility version (Flash Player 10.2+)**
```
./build.sh           # macOS / Linux
build.bat            # Windows

```

Produces:
```
bin/ScratchFor10.2.swf
```

Both builds use the same source code but different compiler settings.

---

## How the Build Works

- The included **FlexSDK/** folder contains a complete Apache Flex compiler  
- `config-11.6.xml` and `config-10.2.xml` define shared compiler settings  
- The build scripts pass version‑specific flags (target Flash version, SWF version, etc.)  
- No network access is required  
- All dependencies (framework SWCs, playerglobal SWCs, libraries) are bundled locally

This makes the project fully portable and reproducible.

---

## Debugging & Development

You can debug the generated SWFs using any ActionScript‑capable IDE:

- Visual Studio Code (with the ActionScript & MXML extension)
- IntelliJ IDEA (Flex plugin)
- FlashDevelop (Windows)
- Adobe Flash Builder
- FDT for Eclipse

To debug:

1. Point your IDE to the included `FlexSDK/` directory  
2. Ensure the project root is added as a source folder  
3. Run or debug the SWF normally

---

## Project Structure


`src/                ActionScript source code`  
`libs/               Third‑party SWC libraries`  
`FlexSDK/            Bundled Apache Flex SDK (self‑contained)`  
`config-10.2.xml     Compiler config for compatibility build`  
`config-11.6.xml     Compiler config for 3D build`  
`build.sh            macOS/Linux build script`  
`build.bat           Windows build script`  
`bin/                Output SWFs`  

---

## License

This project is released under the **GNU GPL v2**.  
Forks may be released under GPLv2 or any later version of the GPL.

---

## ™ Trademark Notice

The Scratch name, logo, Scratch Cat, Gobo, and related marks are trademarks of MIT.  
For details, see the Scratch Trademark Policy.
