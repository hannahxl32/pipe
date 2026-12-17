$fn=64;

sh_through = 4;
sh_countersink = 3;
sh_thread = 4.75; // 2.7 for tapping, 4.75 for brass insert
sh_thread_depth = 6;
sh_through_wide = 5;


flow_cell_width = 68;
flow_cell_height = 35;

slide_height = 26.5;
slide_width = 77;

clamp_gap = 60;
fluidics_gap = 45;
mount_gap = 30;

plate_thickness = 5;

glass_shoulder_thickness = 2; 
glass_shoulder_min_diameter = 1;

// V3
module countersink_cyl() {
    translate([0,0,-50])cylinder(100, sh_through/2, sh_through/2);
    hull () {
        translate([0,0,50])cylinder(1, (sh_countersink-1) + (sh_through/2), (sh_countersink-1) + (sh_through/2));
        translate([0,0,-2.5])cylinder(sh_countersink-0.5, sh_through/2, (sh_countersink-1) + (sh_through/2));
    }
}

module thread_cyl() {
    translate([0,0,-50])cylinder(100, sh_thread/2, sh_thread/2);
    hull () {
        translate([0,0,50])cylinder(1, (sh_countersink-1) + (sh_thread/2), (sh_countersink-1) + (sh_thread/2));
        translate([0,0,0])cylinder(sh_countersink+2, sh_thread/2, (sh_countersink-1) + (sh_thread/2));
    }
}

translate([0,0,0])difference() {
    union() {
        translate([mount_gap/2,0,0])hull() {
            translate([(-10/2),-50/2,0])cube([10,50,plate_thickness]);
            translate([(-15/2),-45/2,0])cube([15,45,plate_thickness]);
        }
        translate([-mount_gap/2,0,0])hull() {
            translate([(-10/2),-50/2,0])cube([10,50,plate_thickness]);
            translate([(-15/2),-45/2,0])cube([15,45,plate_thickness]);
        }
        hull() {
            translate([-flow_cell_width/2,-flow_cell_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,5,5);
            translate([-flow_cell_width/2,flow_cell_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,5,5);
            translate([flow_cell_width/2,-flow_cell_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,5,5);
            translate([flow_cell_width/2,flow_cell_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,5,5);

            translate([-slide_width/2,-slide_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
            translate([slide_width/2,-slide_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
            translate([-slide_width/2,slide_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
            translate([slide_width/2,slide_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
        }

        hull() {
            translate([(-10/2) - 15,-50/2,0])cube([10,50,plate_thickness]);
            translate([(-15/2) - 15,-45/2,0])cube([15,45,plate_thickness]);
        }

        hull() {
            translate([(-10/2) + 15,-50/2,0])cube([10,50,plate_thickness]);
            translate([(-15/2) + 15,-45/2,0])cube([15,45,plate_thickness]);
        }
    }

    // plate hole
    translate([-slide_width/2, -slide_height/2, plate_thickness])cube([slide_width, slide_height, 20]);
    
    // optical hole
    translate([0,0,0])cylinder(20, 18/2, 18/2);
    hull() {
        translate([0,0,0])cylinder(3, 18/2, 18/2);
        translate([0,0,-1])cylinder(1, (18/2) + 3, (18/2) + 3);
    }
    
    // fluidics holes
    translate([-fluidics_gap/2,0,-1])cylinder(20, 11/2, 11/2);
    translate([fluidics_gap/2,0,-1])cylinder(20, 11/2, 11/2);
    
    
    //translate([-60/2,-25/2,5])cube([60,25,100]);
    

    translate([0,flow_cell_height / 2,0])mirror([0,0,1])countersink_cyl();
    translate([0,-flow_cell_height / 2,0])mirror([0,0,1])countersink_cyl();
    translate([-clamp_gap/2,flow_cell_height / 2,0])mirror([0,0,1])countersink_cyl();
    translate([-clamp_gap/2,-flow_cell_height / 2,0])mirror([0,0,1])countersink_cyl();
    translate([clamp_gap/2,flow_cell_height / 2,0])mirror([0,0,1])countersink_cyl();
    translate([clamp_gap/2,-flow_cell_height / 2,0])mirror([0,0,1])countersink_cyl();

}
