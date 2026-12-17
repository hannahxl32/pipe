$fn=64;

sh_through = 4;
sh_countersink = 3;
sh_thread = 2.7;


mounting_holes_height = 68;
mounting_holes_width = 35;

slide_height = 26.5;
slide_width = 77;

clamp_gap = 60;
fluidics_gap = 45;

washer_thickness = 0.8;
washer_od = 14; // Note washer inner dia must be > 8 & < 10 
// M8x14mmx1mm shim washer reccomended if not printing

oring_od = 16.5;

luer_shoulder_height = 2.5;
luer_o_ring_thickness = 0.8;

luer_shoulder_thickness = luer_shoulder_height + luer_o_ring_thickness;

plate_thickness = 2; // This will end up being the height of the flow-cell volume

glass_shoulder_thickness = 0.8; // NOTE: This should be thinner than your blank slide. 0.8 works well for standard microscope slides, and provides a sufficient lip for locating 2mm acrylic slides.
glass_shoulder_min_diameter = 1;

function nlf(input) = 1 - sin((1-input) * 90);

horiz_oring_segments = 4;
vert_oring_segments = 8;
bulge_add_dia = 1;
module oring_half(ld,sd,t_add,thickness) {
    union() {
        for (i = [0:1:horiz_oring_segments-1]) {
            hull() {
                for (j = [0:1:vert_oring_segments-1]) {
                    c_b_add = cos(((j/vert_oring_segments) - 0.5) * 180) * t_add;
                    c_t_add = cos((((j+1)/vert_oring_segments) - 0.5) * 180) * t_add;
                    iratio_1 = nlf((i/horiz_oring_segments));
                    iratio_2 = nlf(((i+1)/horiz_oring_segments));
                    adia1 = (ld*(iratio_1)) + (sd*(1-iratio_1));
                    tdia1 = adia1 + c_t_add;
                    bdia1 = adia1 + c_b_add;
                    adia2 = (ld*(iratio_2)) + (sd*(1-iratio_2));
                    tdia2 = adia2 + c_t_add;
                    bdia2 = adia2 + c_b_add;
                    disp_prop1 = (i/horiz_oring_segments);
                    disp_prop2 = ((i+1)/horiz_oring_segments);
                    disp1 = disp_prop1 * (fluidics_gap/2);
                    disp2 = disp_prop2 * (fluidics_gap/2);
                    translate([disp1,0,(thickness/vert_oring_segments) * j])cylinder(thickness/vert_oring_segments, bdia1/2, tdia1/2);
                    translate([disp2,0,(thickness/vert_oring_segments) * j])cylinder(thickness/vert_oring_segments, bdia2/2, tdia2/2);
                }
            }
        }
    }
}

module oring(ld=15,sd=5,t_add=0.5,thickness=2) {
    
        oring_half(ld,sd,t_add,thickness);
        mirror([1,0,0])oring_half(ld,sd,t_add,thickness);

}

difference() {
    union() {
        hull() {
            translate([-mounting_holes_height/2,-mounting_holes_width/2,0])cylinder(plate_thickness+glass_shoulder_thickness,5,5);
            translate([-mounting_holes_height/2,mounting_holes_width/2,0])cylinder(plate_thickness+glass_shoulder_thickness,5,5);
            translate([mounting_holes_height/2,-mounting_holes_width/2,0])cylinder(plate_thickness+glass_shoulder_thickness,5,5);
            translate([mounting_holes_height/2,mounting_holes_width/2,0])cylinder(plate_thickness+glass_shoulder_thickness,5,5);

            translate([-slide_width/2,-slide_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
            translate([slide_width/2,-slide_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
            translate([-slide_width/2,slide_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
            translate([slide_width/2,slide_height/2,0])cylinder(plate_thickness+glass_shoulder_thickness,glass_shoulder_min_diameter,glass_shoulder_min_diameter);
        }
    }
        
       
    union() {
        translate([0,0,-0.5])oring(13.25,8,1,plate_thickness + 1);
        
        
        translate([-slide_width/2, -slide_height/2, plate_thickness])cube([slide_width, slide_height, 20]);

        translate([0,-mounting_holes_width / 2,-1])cylinder(30, sh_through/2, sh_through/2);
        translate([0,mounting_holes_width / 2,-1])cylinder(30, sh_through/2, sh_through/2);
        translate([-clamp_gap/2,mounting_holes_width / 2,-1])cylinder(30, sh_through/2, sh_through/2);
        translate([-clamp_gap/2,-mounting_holes_width / 2,-1])cylinder(30, sh_through/2, sh_through/2);
        translate([clamp_gap/2,mounting_holes_width / 2,-1])cylinder(30, sh_through/2, sh_through/2);
        translate([clamp_gap/2,-mounting_holes_width / 2,-1])cylinder(30, sh_through/2, sh_through/2);
    }
    
    

}