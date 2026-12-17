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
mount_gap = 30;

glass_shoulder_min_diameter = 1;

plate_thickness = 10;

translate([0,0,0])difference() {
    union() {
        translate([mount_gap/2,0,0])hull() {
            translate([(-10/2),-50/2,0])cube([10,50,10]);
            translate([(-15/2),-45/2,0])cube([15,45,10]);
        }
        translate([-mount_gap/2,0,0])hull() {
            translate([(-10/2),-50/2,0])cube([10,50,10]);
            translate([(-15/2),-45/2,0])cube([15,45,10]);
        }
        hull() {
            translate([-flow_cell_width/2,-flow_cell_height/2,0])cylinder(plate_thickness,5,5);
            translate([-flow_cell_width/2,flow_cell_height/2,0])cylinder(plate_thickness,5,5);
            translate([flow_cell_width/2,-flow_cell_height/2,0])cylinder(plate_thickness,5,5);
            translate([flow_cell_width/2,flow_cell_height/2,0])cylinder(plate_thickness,5,5);

            translate([-slide_width/2,-slide_height/2,0])cylinder(plate_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
            translate([slide_width/2,-slide_height/2,0])cylinder(plate_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
            translate([-slide_width/2,slide_height/2,0])cylinder(plate_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
            translate([slide_width/2,slide_height/2,0])cylinder(plate_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
        }

        hull() {
            translate([(-10/2) - 15,-50/2,0])cube([10,50,10]);
            translate([(-15/2) - 15,-45/2,0])cube([15,45,10]);
        }

        hull() {
            translate([(-10/2) + 15,-50/2,0])cube([10,50,10]);
            translate([(-15/2) + 15,-45/2,0])cube([15,45,10]);
        }
    }
    
    optical_hole_clearance = 1;
    optical_hole_dia = 11;
    optical_hole_height = 3;
    optical_hole_chamfer_1_start_dia = 17;
    optical_hole_chamfer_1_dia = 22;
    optical_hole_chamfer_1_height = 5;
    optical_hole_chamfer_2_dia = optical_hole_chamfer_1_dia; // Set to =optical_hole_chamfer_1_dia if you do not need another chamfer
    optical_hole_chamfer_2_height = 50; // Set to 100 if you do not need another chamfer

    optical_hole_dia_int = optical_hole_dia + optical_hole_clearance;
    optical_hole_height_int = optical_hole_height - optical_hole_clearance;
    optical_hole_chamfer_1_start_dia_int = optical_hole_chamfer_1_start_dia + optical_hole_clearance;
    optical_hole_chamfer_1_dia_int = optical_hole_chamfer_1_dia + optical_hole_clearance;
    optical_hole_chamfer_2_dia_int = optical_hole_chamfer_2_dia + optical_hole_clearance;

    // optical hole
    translate([0,0,-1])cylinder(100, optical_hole_dia_int/2, optical_hole_dia_int/2);
    hull() {
        translate([0,0,optical_hole_height_int])cylinder(optical_hole_chamfer_1_height, optical_hole_chamfer_1_start_dia_int/2, optical_hole_chamfer_1_dia_int/2);
        translate([0,0,optical_hole_height_int+optical_hole_chamfer_1_height])cylinder(100, optical_hole_chamfer_1_dia_int/2, optical_hole_chamfer_1_dia_int/2);
    }
    hull() {
        translate([0,0,optical_hole_height_int+optical_hole_chamfer_1_height])cylinder(optical_hole_chamfer_2_height, optical_hole_chamfer_1_dia_int/2, optical_hole_chamfer_2_dia_int/2);
        translate([0,0,optical_hole_height_int+optical_hole_chamfer_1_height + optical_hole_chamfer_2_height])cylinder(100, optical_hole_chamfer_2_dia_int/2, optical_hole_chamfer_2_dia_int/2);
    }
    
    
    
    
    //translate([-60/2,-25/2,5])cube([60,25,100]);
    

    translate([0,flow_cell_height / 2,-1])cylinder(30, sh_thread/2, sh_thread/2);
    translate([0,-flow_cell_height / 2,-1])cylinder(30, sh_thread/2, sh_thread/2);
    translate([-clamp_gap/2,flow_cell_height / 2,-1])cylinder(30, sh_thread/2, sh_thread/2);
    translate([-clamp_gap/2,-flow_cell_height / 2,-1])cylinder(30, sh_thread/2, sh_thread/2);
    translate([clamp_gap/2,flow_cell_height / 2,-1])cylinder(30, sh_thread/2, sh_thread/2);
    translate([clamp_gap/2,-flow_cell_height / 2,-1])cylinder(30, sh_thread/2, sh_thread/2);


    translate([-mount_gap/2,flow_cell_height / 2 + 10,5])rotate([90,0,0])cylinder(15, sh_thread/2, sh_thread/2);
    translate([-mount_gap/2,-flow_cell_height / 2 - 10,5])rotate([-90,0,0])cylinder(15, sh_thread/2, sh_thread/2);
    translate([mount_gap/2,flow_cell_height / 2 + 10,5])rotate([90,0,0])cylinder(15, sh_thread/2, sh_thread/2);
    translate([mount_gap/2,-flow_cell_height / 2 - 10,5])rotate([-90,0,0])cylinder(15, sh_thread/2, sh_thread/2);
    //translate([-mount_gap/2,flow_cell_height / 2 - 5,5])rotate([90,0,0])cylinder(20, sh_through_wide/2, sh_through_wide/2);
    //translate([-mount_gap/2,-flow_cell_height / 2 + 5,5])rotate([-90,0,0])cylinder(20, sh_through_wide/2, sh_through_wide/2);
    //translate([mount_gap/2,flow_cell_height / 2 - 5,5])rotate([90,0,0])cylinder(20, sh_through_wide/2, sh_through_wide/2);
    //translate([mount_gap/2,-flow_cell_height / 2 + 5,5])rotate([-90,0,0])cylinder(20, sh_through_wide/2, sh_through_wide/2);
}
