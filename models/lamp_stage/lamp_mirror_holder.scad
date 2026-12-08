$fn=64;

sh_through = 4;
sh_countersink = 3;
sh_thread = 4.5; // 2.7 for tapping, 4.5 for brass insert
sh_thread_depth = 6;

shell_thickness = 2;
shell_thread_hole_thickness = 10;
shell_thread_hole_diameter = 8;

slop_adjust = 0.25;
rails_gap = 0.5;
shell_height = 50/2 - slop_adjust;

mirror_width = 35;
mirror_height = 35;
mirror_thickness = 1.2;

mirror_center_depth = 25;

mirror_grip_width = 2;

clearance = 0.5;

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

difference(){
    union() {
        translate([0,0,0])translate([(-45+(clearance*2))/2,(-10+(clearance*2))/2,0])cube([45-(clearance*2),10-(clearance*2),2]);

        translate([0,0,0])translate([-50/2,-15/2,-3])cube([50,15,3]);
        hull() {
            translate([0,-10,-3])cylinder(3,5,5);
            translate([0,10,-3])cylinder(3,5,5);
        }

        hull() {
            translate([0,0,mirror_center_depth])translate([-(mirror_width+8)/2,-8/2,-(mirror_height+8)/2])cube([(mirror_width + 8),8,(mirror_height + 4)]);
            translate([0,0,0])translate([-(mirror_width+8)/2,-8/2,0])cube([(mirror_width + 8),8,1]);
        }
    }

    // Clearance for mirror
    translate([0,0,mirror_center_depth])translate([-(mirror_width + (clearance*2))/2,-clearance,-(mirror_height + (clearance*2))/2])cube([(mirror_width + (clearance*2)),(mirror_thickness + (clearance*2)),(mirror_height + (clearance*2))]);

    // Clearance for optical path of mirror
    translate([0,0,mirror_center_depth])translate([-(mirror_width-mirror_grip_width)/2,-10,-(mirror_height-mirror_grip_width)/2])cube([mirror_width - mirror_grip_width,20,mirror_height + 5]);

    translate([0,-10,-3])rotate([0,180,0])countersink_cyl();
    translate([0,10,-3])rotate([0,180,0])countersink_cyl();

    // Clearance for front of lamp section
    translate([0,0,-50])rotate([0,0,180+45])translate([-50,20,0])cube([100,100,100]);
}