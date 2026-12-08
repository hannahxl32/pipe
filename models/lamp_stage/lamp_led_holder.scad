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

led_chip_width = 20;
led_chip_height = 20;
led_chip_thickness = 3.5;

led_chip_center_depth = 25;

led_chip_grip_width = led_chip_width - 10; // 10 is width of actual cob

led_chip_lead_width = 30; // total width of led chip including lead pads

led_chip_lead_thickness = 2;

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
        translate([0,0,0])translate([(-30+(clearance*2))/2,(-10+(clearance*2))/2,0])cube([30-(clearance*2),10-(clearance*2),2]);

        translate([0,0,0])translate([-35/2,-15/2,-3])cube([35,15,3]);
        hull() {
            translate([0,-10,-3])cylinder(3,5,5);
            translate([0,10,-3])cylinder(3,5,5);
        }

        hull() {
            translate([0,0,led_chip_center_depth])translate([-(led_chip_width+8)/2,-8/2,-(led_chip_height+8)/2])cube([(led_chip_width + 8),8,(led_chip_height + 4)]);
            translate([0,0,0])translate([-(led_chip_width+8)/2,-8/2,0])cube([(led_chip_width + 8),8,1]);
        }
    }

    // Clearance for led chip
    translate([0,0,led_chip_center_depth])translate([-(led_chip_width + (clearance*2))/2,-led_chip_thickness/2-clearance,-(led_chip_height + (clearance*2))/2])cube([(led_chip_width + (clearance*2)),(led_chip_thickness + (clearance*2)),(led_chip_height + (clearance*2))]);

    // Clearance for optical path of led chip
    translate([0,0,led_chip_center_depth])translate([-(led_chip_width-led_chip_grip_width)/2,-10,-(led_chip_height-led_chip_grip_width)/2])cube([led_chip_width - led_chip_grip_width,20,led_chip_height + 5]);

    // Clearance for leads of led chip
    translate([0,0,led_chip_center_depth])translate([-(led_chip_lead_width + (clearance*2))/2,-led_chip_lead_thickness/2-clearance,-(led_chip_height + (clearance*2))/2])cube([(led_chip_lead_width + (clearance*2)),(led_chip_lead_thickness + (clearance*2)),(led_chip_height + (clearance*2))]);

    // Holes for wires
    translate([(led_chip_lead_width-5)/2,0,-5])cylinder(100,2.5/2,2.5/2);
    translate([-(led_chip_lead_width-5)/2,0,-5])cylinder(100,2.5/2,2.5/2);

    translate([0,-10,-3])rotate([0,180,0])countersink_cyl();
    translate([0,10,-3])rotate([0,180,0])countersink_cyl();
}