# OpenSCAD Parametric Enclosure Generator

This repository contains a highly customizable, script-based 3D modeling project built using **OpenSCAD**. It automatically generates electronic enclosures tailored to specific dimensions.

## Features
- **Fully Parametric:** Adjust the length, width, height, and wall thickness by simply changing top-level variables.
- **Procedural Generation:** Automatically calculates and generates the appropriate number of ventilation grills based on the length of the box.
- **Boolean Logic & Modularity:** Utilizes advanced Boolean operations (`difference`, `hull`) to construct hollow shells and precise screw-hole cutouts.
- **Ready for Manufacturing:** Designed specifically for 3D printing and rapid hardware prototyping.

## Usage
1. Open `parametric_enclosure.scad` in [OpenSCAD](https://openscad.org/).
2. Modify the variables under the `// --- User Parameters ---` section to fit your PCB or electronic components:
   ```openscad
   box_length = 100;    
   box_width = 60;      
   box_height = 40;     
   wall_thickness = 2;  
   corner_radius = 4;
   ```
3. Press **F5** to preview the geometry.
4. Press **F6** to render the final model, then export it as an `.stl` file for 3D printing.

## Example Render
This script generates the bottom half of an enclosure, complete with:
- Rounded corners for a sleek aesthetic.
- A hollow inner cavity maintaining uniform wall thickness.
- 4 internal mounting standoffs with pilot holes for tapping screws.
- Automatically spaced ventilation grills along the length of the enclosure.

---
*Created by [udaykiranreddy23](https://github.com/udaykiranreddy23).*
