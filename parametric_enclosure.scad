// ==========================================
// Parametric Electronic Enclosure Generator
// ==========================================

// --- User Parameters ---
box_length = 100;    
box_width = 60;      
box_height = 40;     
wall_thickness = 2;  
corner_radius = 4;   

// Global curve resolution
$fn = 60; 

// --- Modules ---

// Reusable module to create a rounded rectangular base using the hull() function
module rounded_box(l, w, h, r) {
    hull() {
        translate([r, r, 0]) cylinder(h=h, r=r);
        translate([l-r, r, 0]) cylinder(h=h, r=r);
        translate([r, w-r, 0]) cylinder(h=h, r=r);
        translate([l-r, w-r, 0]) cylinder(h=h, r=r);
    }
}

// Main enclosure module
module enclosure_bottom() {
    difference() {
        // 1. Base solid outer shell
        rounded_box(box_length, box_width, box_height, corner_radius);
        
        // 2. Hollow out the inside using Boolean difference
        translate([wall_thickness, wall_thickness, wall_thickness])
            rounded_box(
                box_length - (2 * wall_thickness), 
                box_width - (2 * wall_thickness), 
                box_height, 
                // Adjust inner radius to maintain uniform wall thickness
                max(0.1, corner_radius - wall_thickness) 
            );
            
        // 3. Generate ventilation grills automatically using a loop
        for(i = [15 : 10 : box_length - 15]) {
            // Cutouts offset from the bottom
            translate([i, box_width / 2, -1])
                cube([4, box_width - 20, wall_thickness + 2], center=true);
        }
    }
    
    // 4. Add PCB Mounting Standoffs using Vectors/Arrays
    standoff_positions = [
        [corner_radius + 5, corner_radius + 5],
        [box_length - corner_radius - 5, corner_radius + 5],
        [corner_radius + 5, box_width - corner_radius - 5],
        [box_length - corner_radius - 5, box_width - corner_radius - 5]
    ];
    
    // Loop through vector array to place standoffs
    for(pos = standoff_positions) {
        translate([pos[0], pos[1], wall_thickness])
            difference() {
                cylinder(h=8, r=3.5); // Outer standoff pillar
                translate([0, 0, 2]) 
                    cylinder(h=7, r=1.5); // Inner pilot hole for tapping screws
            }
    }
}

// --- Execution ---
// Render the bottom half of the enclosure
enclosure_bottom();
