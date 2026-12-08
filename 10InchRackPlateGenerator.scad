include <BOSL2/std.scad>
include <BOSL2/walls.scad>

/* [Panel settings] */
// Rack Width 10 inch or 6 inch
rack_width = 254.0; // [ 254.0:10 inch, 152.4:6 inch]
// Height (measured in U)
rack_height = 1.0; // [0.5:0.5:5]
// Thickness of the front plate
front_plate_thickness = 3.0;
half_height_holes = true; // [true:Show partial holes at edges, false:Hide partial holes]
//Adds additional strength
ribs = false; // [true:Show structural ribs, false:Hide structural ribs]
// Lets you see the modle upright while you design it.
preview = false;

//============================================================================================
/* [Custom Text Settings] */
text1_enabled = true;
text1 = "PLATE GEN";
text1_deboss = true;
text1_size = 10;
text1_font = "Nunito:style=Bold"; //[ "URW Gothic L:style=Book", "Nunito:style=Bold"]
//Move text left or right.
text1_side_offset = -40;  // [-95:0.1:95]
//Move text up or down.
text1_up_offset = -2;  // [-100:0.1:100]

//============================================================================================
/* [Vent/Mounting Hole Settings] */
// Choose what type  of vent or holes you would like to store. or turn this off.
vent1_type = 1; // [1: Vertical Vents, 2: Horizontial Vents, 3: Server Mount Holes, 4: Ikea Mount Holes, 5: disable]
vent1_height = 30;
vent1_width = 50;
vent1_size = 5;
//Move text left or right.
vent1_side_offset = -70;  // [-95:0.1:95]
//Move text up or down.
vent1_up_offset = 0;  // [-100:0.1:100]
// make the outside of the holes chamfered.
Chamfer_Skadis_Slots = true;

//============================================================================================
/* [Mount Support Settings] */
// Choose to put this on the front or back of the plate. or turn this off.
sub1_type = 1; // [1: Back Mount Support, 2: Front Mount Support, 3:  disable]
sub1_height = 5;
sub1_width = 25;
sub1_depth = 30;
//control size of bottom fillet giving structure. Input is a percentage.
sub1_fillet = .7; // [.1:0.1:1]
//Move support left or right.
sub1_side_offset = 0;  // [-95:0.1:95]
//Move support up or down. Top of support zeroed to top of plate for easier measurement.
sub1_up_offset = 0;  // [-100:0.1:100]

//============================================================================================
/* [USB/SD card Holder Settings] */
//Choose what device you would like to store. or turn this off.
holder1_type = 1; // [1: USB type A, 2: USB type C, 3:  SD card, 4:  MicroSD card, 5:  disable]
//Rotate the whole holder 90 degrees.
holder1_rotate = false;
holder1_rows = 1;
holder1_columns = 5;
//control space between rows.
holder1_row_spacing = 3;// [1:0.1:10]
//control space between columns.
holder1_column_spacing = 3; // [1:0.1:10]
//Move holder left or right.
holder1_side_offset = 0;  // [-95:0.1:95]
//Move holder up or down.
holder1_up_offset = 0;  // [-100:0.1:100]

//============================================================================================
/* [Keystone group 1] */
// Add keystone jacks to the front panel.
keystones1 = true;    // [true: Place keystone jacks, false: Remove keystone jacks]
//Rotate keystone jacks individually.
keystones1_I_rotate = 0;  // [-90:90:180]
//Move keystone group left or right. When jack is at 90 degrees recommend -91 as max offset
keystones1_side_offset = 70;  // [-95:0.1:95]
//Move keystone group up or down.
keystones1_up_offset = 0;  // [-100:0.1:100]
//increase or decrease the number of keystone jacks in the group.
keystones1_num = 1; // [1:1:10]
//increase or decrease the space between each keystone jacks in the group. When jack is at 90 degrees recommend 6.5 as min spaceing
keystones1_spaceing = 1; // [0:0.1:20]
//Enabling this feature will stack the keystones vertically instead of horazontally
keystones1_vertical = false;

//============================================================================================
/* [Keystone group 2] */
// Add keystone jacks to the front panel.
keystones2 = true;    // [true: Place keystone jacks, false: Remove keystone jacks]
//Rotate keystone jacks individually.
keystones2_I_rotate = 0;  // [-90:90:180]
//Move keystone group left or right. When jack is at 90 degrees recommend -91 as max offset
keystones2_side_offset = 95;  // [-95:0.1:95]
//Move keystone group up or down.
keystones2_up_offset = 0;  // [-100:0.1:100]
//increase or decrease the number of keystone jacks in the group.
keystones2_num = 1; // [1:1:10]
//increase or decrease the space between each keystone jacks in the group.
keystones2_spaceing = 1; // [0:0.1:20]
//Enabling this feature will stack the keystones vertically instead of horazontally
keystones2_vertical = false;

//============================================================================================
/* [Hidden] */
true_rack_height = 44.45 * rack_height;
tolerance = 0.42;
// Keystone jack dementions
keystone_width = 19.9;
keystone_height = 27.5;
keystone_depth = 9.7;
// epsilon for coplanar face fixes, fixes bug where some faces leave a thin sliver of material
e=0.01; 
// Structural rib parameters
rib_thickness = 2.0;
rib_depth = 3.0;
rib_spacing = 15.0; // Distance between ribs
chamfer_size = 0.5; // Size of chamfer on rib edges

//**************************************Helper Modules************************************//
// Builds one keystonejack mounting hole.
module build_keystone(){
    // This module makes one cuboid then cuts it with three more and one cut for the triangle.
    
    hole_width=14.9;
    
    cut_1_height=3;
    cut_1_depth=19.3;
    cut_1_z_offset=-3.36;
    cut_1_y_offset=-.18;
    
    cut_2_height=5.35;
    cut_2_depth=24.4;
    cut_2_z_offset=.8;
    cut_2_y_offset=-.35;
    
    cut_3_height=2.35;
    cut_3_depth=19.8;
    cut_3_z_offset=4.5;
    cut_3_y_offset=-.65;

    
    translate([0, 0, keystone_depth/2])//makes the origin the face 
        difference(){
            //main body cuts are made from
            cuboid([keystone_width, keystone_height, keystone_depth], chamfer=1.25, edges=[TOP], $fn = 10);
            //cut 1
            translate([0, cut_1_y_offset,cut_1_z_offset])
                    cuboid([hole_width, cut_1_depth, cut_1_height], chamfer=3, edges=[FRONT+BOTTOM], $fn = 10);
            //cut 2
            translate([0, cut_2_y_offset, cut_2_z_offset])
                    cuboid([hole_width, cut_2_depth, cut_2_height], $fn = 10);
            //cut  3
            translate([0, cut_3_y_offset, cut_3_z_offset])
                    cuboid([hole_width, cut_3_depth, cut_3_height]);
            // cut for the triangle
            translate([0,(-keystone_height/2)+2.5 , -keystone_depth/2-.01])
                rotate([0,0,90])
                    linear_extrude(1)
                        circle(r=3, $fn=3);
        } 
}

// makes vertical slots
module vertical_vents(height, width, size){
  vent_spacing = 3;
  // number of slots that will fit in the given width with spacing.
  max_count = floor(width / (size+vent_spacing));
  // when calculating the number of slots that will fit you get left over space new_width is the distance between the ends of the first and last slot.
  new_width = width - (width - ((size+vent_spacing)*max_count));
  size = size > height || size < 0 ? height : size;

  translate([-(new_width/2) + (size+vent_spacing)/2, 0, 0]) {
    for (i = [0:max_count-1]) {
      translate([(size+vent_spacing)*i, 0, 0]) 
        cuboid([size, height, front_plate_thickness + e*2], rounding=size/2, edges=["Z"], $fn = 40);
    }
  }
}

// makes horizontial slots
module horizontial_vents(height, width, size){
  vent_spacing = 3;
  // number of slots that will fit in the given width with spacing.
  max_count = floor(height / (size+vent_spacing));
  // when calculating the number of slots that will fit you get left over space new_width is the distance between the ends of the first and last slot.
  new_height = height - (height - ((size+vent_spacing)*max_count));
  size = size > width || size < 0 ? width : size;
  
  translate([0, -(new_height/2) + (size+vent_spacing)/2, 0]) {
    for (i = [0:max_count-1]) {
      translate([0, (size+vent_spacing)*i, 0]) 
        cuboid([width, size, front_plate_thickness + e*2], rounding=size/2, edges=["Z"], $fn = 40);
    }
  }
}

 // Generate Holes with Checkerboard Staggering
module ikea_holes(height, width) {

  // (mm)
  Skadis_Slot_Width = 5;    
  Skadis_Slot_Height = 15;  
  
  //hole spacing used in for loops
  hole_spacing_x = 35 + Skadis_Slot_Width; // Horizontal distance between holes (mm)
  hole_spacing_y = 25 - Skadis_Slot_Width; // Vertical distance between rows (every two rows)
  
  //Calculates the number of columms and rows that will fit in area provided.
  Number_Of_Columns = floor(((width-Skadis_Slot_Width)/(35 + Skadis_Slot_Width))+1);
  Number_Of_Rows = floor(((height-Skadis_Slot_Height)/(25 - Skadis_Slot_Width))+1);
  
  //Calculates the extra space between columms and sides, rows and top/bottom. This is used to center the hole to the area.
  extra_width = (width - ((Skadis_Slot_Width*Number_Of_Columns)+(35*(Number_Of_Columns-1)+Skadis_Slot_Width)));
  extra_height = (height - ((Skadis_Slot_Height*Number_Of_Rows)+(5*(Number_Of_Rows-1))));
  
  //This translate centers the array of holes to the area provided
  translate([-(width/2)+(extra_width/2)+(Skadis_Slot_Width), -(height/2)+(extra_height/2)+(Skadis_Slot_Height/2), 0]){
    for (j = [0:Number_Of_Rows-1]) {
        x_offset = (j % 2 == 0) ? hole_spacing_x / 2 : 0; // Offset every other row
        col_reduction = (j % 2 == 0) ? 2 : 1;

        for (i = [0:Number_Of_Columns-col_reduction]) {
            // Extrude the hole through the board.
          translate([ x_offset + i * hole_spacing_x, j * hole_spacing_y, 0 ])
              cuboid([Skadis_Slot_Width, Skadis_Slot_Height, front_plate_thickness+e], rounding=Skadis_Slot_Width / 2 - 0.01, edges=["Z"], $fn = 30);
          
          //This if statment chamfers the outside of the slots when enabled.
          if( Chamfer_Skadis_Slots ) {
            hull() {
              translate([ x_offset + i * hole_spacing_x, (j * hole_spacing_y) - (Skadis_Slot_Height / 2) + (Skadis_Slot_Width / 2), -front_plate_thickness/2 ]) {
                cylinder(h=front_plate_thickness / 5, r1=Skadis_Slot_Width / 1.25, r2=Skadis_Slot_Width / 2, center=true);
              }
              translate([ x_offset + i * hole_spacing_x, (j * hole_spacing_y) + (Skadis_Slot_Height / 2) - (Skadis_Slot_Width / 2), -front_plate_thickness/2 ]) {
                cylinder(h=front_plate_thickness / 5, r1=Skadis_Slot_Width / 1.25, r2=Skadis_Slot_Width / 2, center=true);
              }
            }
          }
        }
    }
  }
}
/*
// Helper module for simple chamfered rib (much faster)
module build_chamfered_rib(width, thickness, depth, chamfer) {
    difference() {
        // Main rib body
        cube([width, thickness, depth]);
        
        // Large 45° chamfer to remove entire corner
        // Left end chamfer - dynamic positioning based on depth
        translate([depth - depth * 2, -tolerance, depth])
            rotate([0, 45, 0])
                cube([depth * 1.5, thickness + 2*tolerance, depth * 1.5]);
        // Right end chamfer - dynamic positioning based on depth
        translate([width - depth + depth, -tolerance, 0])
            rotate([0, -45, 0])
                cube([depth * 1.5, thickness + 2*tolerance, depth * 1.5]);
    }
}

// Create structural ribs within usable space constraints
module build_structural_ribs() {
    // TODO: verify usable_width is correct
    //6 inch racks (mounts=152.4mm; rails=15.875mm; usable space=120.65mm)
    //10 inch racks (mounts=254.0mm; rails=15.875mm; usable space=221.5mm)
    // Use 90% of the usable width for safety margin
    usable_width = (rack_width == 152.4) ? 120.65 * 0.9 : 221.5 * 0.9;
    
    // Calculate rib positioning within usable space
    rib_start_x = (rack_width - usable_width) / 2;
    
    // Align bars with rack holes - same logic as hole positioning
    // Standard rack hole positions within each 1U (44.45mm) unit:
    // First hole: 6.35mm from top of U
    // Second hole: 22.225mm from top of U (middle)  
    // Third hole: 38.1mm from top of U (6.35mm from bottom)
    u_hole_positions = [6.35, 22.225, 38.1]; // positions within each U
    
    // Calculate maximum U units to consider - use same logic as holes
    max_u = ceil(rack_height);
    
    // Create ribs for each hole position that fits within the actual height
    for (u = [0:max_u-1]) {
        for (hole_pos = u_hole_positions) {
            // Calculate rib position from top of entire rack (same as hole logic)
            bar_y = height - (u * 44.45 + hole_pos);
            
            // Only create rib if the position is within the actual plate height
            // Use same logic as the holes: show if it fits within bounds
            if (bar_y >= rib_thickness/2 && bar_y <= height - rib_thickness/2) {
                translate([rib_start_x, bar_y - rib_thickness/2, front_plate_thickness]) {
                    chamfered_rib(usable_width, rib_thickness, rib_depth, chamfer_size);
                }
            }
        }
    }
}
*/
//**************************************Helper Modules************************************//
//***********************************Main Building Modules*********************************//
//used to create Rack panel with mounting holes
module build_front_panel(){
    // Create all rack holes
    module all_rack_holes() {
        // Rack standard: 3 holes per U, with specific positioning
        // Each U is 44.45mm, holes are at specific positions within each U
        hole_spacing_x = (rack_width == 152.4) ? 136.526 : 236.525; // 6 inch : 10 inch rack
        hole_left_x = (rack_width - hole_spacing_x) / 2;
        hole_right_x = (rack_width + hole_spacing_x) / 2;

        // 10 inch rack = 10x7mm oval
        // 6 inch rack = 3.25 x 6.5mm oval
        slot_len = (rack_width == 152.4) ? 6.5 : 10.0;
        slot_height = (rack_width == 152.4) ? 3.25 : 7.0;

        // Standard rack hole positions within each 1U (44.45mm) unit:
        // First hole: 6.35mm from top of U
        // Second hole: 22.225mm from top of U (middle)
        // Third hole: 38.1mm from top of U (6.35mm from bottom)
        u_hole_positions = [6.35, 22.225, 38.1]; // positions within each U
        
        // Calculate how many full and partial U units we need to consider
        max_u = ceil(rack_height); // Include partial U units
        
        translate([-rack_width/2, -true_rack_height/2, 0]){
            for (side_x = [hole_left_x, hole_right_x]) {
                for (u = [0:max_u-1]) {
                    for (hole_pos = u_hole_positions) {
                        // Calculate hole position from top of entire rack
                        hole_y = true_rack_height - (u * 44.45 + hole_pos);
                        // Always show holes that are at least partially within the rack height
                        // Always show holes fully inside the rack
                        fully_inside = (hole_y >= slot_height/2 && hole_y <= true_rack_height - slot_height/2);
                        // Show partial holes at edge only if half_heighc v v c  t_holes is true
                        partially_inside = (hole_y + slot_height/2 > 0 && hole_y - slot_height/2 < true_rack_height);
                        show_hole = fully_inside || (half_height_holes && partially_inside && !fully_inside);
                        if (show_hole) {
                            translate([side_x, hole_y, front_plate_thickness/2]) {
                                cuboid([slot_len, slot_height, front_plate_thickness + e*2],rounding=slot_height/2,edges=["Z"], $fn = 40);
                            }
                        }
                    }
                }
            }
        }
    }
    // Punch the full keystone footprint through the front face plate
    module keystone_front_cutout(keystone_jack_group, keystone_jack_side_offset, keystone_jack_up_offset, keystone_jack_num, keystone_jack_I_rotate, keystone_jack_spaceing, keystone_jack_vertical) {
        
        // checks if keystones should be made vertically or horazontally
        keystone_x_spacing = (keystone_jack_vertical) ? 0 : keystone_width + keystone_jack_spaceing;
        keystone_y_spacing = (keystone_jack_vertical) ? keystone_width + keystone_jack_spaceing : 0;
        
        if (keystone_jack_group) { //check if Keystone group enabled
            translate([0, 0, front_plate_thickness/2]) {
                for (i = [0:keystone_jack_num-1]) { // loop for making multible jacks
                        translate([keystone_jack_side_offset + i*(keystone_x_spacing), -keystone_jack_up_offset + i*(keystone_y_spacing), 0])
                            rotate([0,0,keystone_jack_I_rotate]) // rotate cuts for jacks individually
                                cube([keystone_width, keystone_height, front_plate_thickness + 2 * tolerance], center=true);
                }
            }
        }
    }
    // Making the plate
    //====================================================================================
    difference(){
        translate([0, 0, front_plate_thickness/2])
        
        cuboid([rack_width, true_rack_height, front_plate_thickness], rounding=4, edges=["Z"], $fn = 20); 
        all_rack_holes(); 
      keystone_front_cutout(keystones1,keystones1_side_offset,keystones1_up_offset,keystones1_num,keystones1_I_rotate,keystones1_spaceing, keystones1_vertical);
      keystone_front_cutout(keystones2,keystones2_side_offset,keystones2_up_offset,keystones2_num,keystones2_I_rotate,keystones2_spaceing, keystones2_vertical);
    }
}

// used to make the ports for holding keystone jacks. lets you put up to 10 jacks per group.
module build_keystone_jack_group(keystone_jack_group, keystone_jack_side_offset, keystone_jack_up_offset, keystone_jack_num, keystone_jack_I_rotate, keystone_jack_spaceing, keystone_jack_vertical){
    
    // checks if keystones should be made vertically or horazontally
    keystone_x_spacing = (keystone_jack_vertical) ? 0 : keystone_width + keystone_jack_spaceing;
    keystone_y_spacing = (keystone_jack_vertical) ? keystone_width + keystone_jack_spaceing : 0;
    
    if (keystone_jack_group){   //check if Keystone group enabled
      for (i = [0:keystone_jack_num-1]) { // loop for making multible jacks
        translate([keystone_jack_side_offset + i*(keystone_x_spacing), -keystone_jack_up_offset + i*(keystone_y_spacing), 0]) 
        rotate([0,0,keystone_jack_I_rotate]){// rotate jacks individually
          build_keystone();  
            }    
        }      
    }
}

// Makes a support structure to hold up the back end of a component mount.
module build_usb_sd(type, cut, yes_rotate, rows, columns, row_spacing, column_spacing, side_offset, up_offset){
  
  //if type 1 store USB A dim. If type 2 store USB C dim. If type 3 store SD card dim. If type 4 Micro SD card dim.
                                   //USB A  :              USB C :               SD card : Micro SD card
  slot_width = type == 1 ? 5.2 : type == 2 ? 3.8 : type == 3 ? 2.8 : 1.6;
  slot_height = type == 1 ? 13.2 : type == 2 ? 9.2 : type == 3 ? 24.5 : 11.5;
  slot_depth = type == 1 ? 16.0 : type == 2 ? 13.0 : type == 3 ? 18.0 : 12.0;
  
  slot_rotate = yes_rotate ? 90 : 0;
  
  magin = 10;
  total_width = (slot_width*columns)+(column_spacing*(columns-1));
  total_height = (slot_height*rows)+(row_spacing*(rows-1));
  
  rotate([0,0,slot_rotate]){
    if(!cut){
      if(type < 5){       
        difference(){
          translate([side_offset, -up_offset, ((slot_depth+2)/2)])//center body
            cube([total_width+(magin/2),total_height+(magin/2),slot_depth+2],center=true);//body
          translate([(-total_width/2)+(slot_width/2), (-total_height/2)+(slot_height/2), 0]){//center rows and columns
            for (i = [0:rows-1]) { // loop for making rows
              for (j = [0:columns-1]) { // loop for making columns
                translate([side_offset + (j*(column_spacing+slot_width)) , -up_offset + (i*(row_spacing+slot_height)), (slot_depth/2)-e])
                  cube([slot_width,slot_height,slot_depth],center=true);//slot cut
              }
            }
          }
        }
      }
    }else{// this case is used to cut a  window out of the plate for the build part.
      translate([side_offset, -up_offset, front_plate_thickness/2])
          cube([ total_width+(magin/2),total_height+(magin/2),front_plate_thickness+e*2],center=true);
    }
  }
}

// Makes a support structure to hold up the back end of a component mount.
module build_mount_support(type, height, width, depth, fillet, sub_side_offset, sub_up_offset){
  if(type==1){
    translate([sub_side_offset, -sub_up_offset+(height/2)-(true_rack_height/2), front_plate_thickness+(depth)/2])
      cuboid([width, height, depth], rounding=-depth*fillet, edges=[BACK+BOTTOM], $fn = 40);
  }else if(type==2){
    translate([sub_side_offset, -sub_up_offset+(height/2)-(true_rack_height/2), -(depth)/2])
      cuboid([width, height, depth], rounding=-depth*fillet, edges=[BACK+TOP], $fn = 40);
  }
}

// Makes embossed texted
module build_text(text_enabled, custom_text, deboss, text_size, text_font, text_side_offset, text_up_offset) {
  if(!deboss && text_enabled){  
    translate([ text_side_offset, -text_up_offset, front_plate_thickness/2])rotate([180,0,0,])
      linear_extrude(front_plate_thickness)
        text(custom_text, size = text_size, font = text_font);
  }
} 

// Make debossed texted
module cut_text(text_enabled, custom_text, deboss, text_size, text_font, text_side_offset, text_up_offset) {
  if(deboss && text_enabled){  
    translate([ text_side_offset, -text_up_offset, front_plate_thickness/2])rotate([180,0,0,])
      linear_extrude(front_plate_thickness)
        text(custom_text, size = text_size, font = text_font);
  }
} 

// Switch cases for which type of vent of mounting holes to cutout.
module cut_vents_or_holes(type, height, width, vent_size, vent_side_offset, vent_up_offset){
  if(type == 1){
    translate([vent_side_offset, - vent_up_offset, front_plate_thickness/2]) 
      vertical_vents(height, width, vent_size);
  }
  if(type == 2){
    translate([vent_side_offset, - vent_up_offset, front_plate_thickness/2]) 
      horizontial_vents(height, width, vent_size);
  }
  if(type == 3){
  
  }
  if(type == 4){
    translate([vent_side_offset, - vent_up_offset, front_plate_thickness/2]){
      ikea_holes(height, width);
      }
  }
}

// The main module for the plate generator
module make_plate() {

    // Main assembly
    difference(){
      union() {
        difference(){
          build_front_panel();
          build_usb_sd(holder1_type, cut=true, holder1_rotate, holder1_rows, holder1_columns, holder1_row_spacing, holder1_column_spacing, holder1_side_offset, holder1_up_offset);
        }
        build_text(text1_enabled, text1, text1_deboss, text1_size, text1_font, text1_side_offset, text1_up_offset);
        build_keystone_jack_group(keystones1,keystones1_side_offset,keystones1_up_offset,keystones1_num,keystones1_I_rotate,keystones1_spaceing, keystones1_vertical);
        build_keystone_jack_group(keystones2,keystones2_side_offset,keystones2_up_offset,keystones2_num,keystones2_I_rotate,keystones2_spaceing, keystones2_vertical); 
        build_mount_support(sub1_type, sub1_height, sub1_width, sub1_depth, sub1_fillet, sub1_side_offset, sub1_up_offset);
        build_usb_sd(holder1_type, cut=false, holder1_rotate, holder1_rows, holder1_columns, holder1_row_spacing, holder1_column_spacing, holder1_side_offset, holder1_up_offset);
      }
      cut_text(text1_enabled, text1, text1_deboss, text1_size, text1_font, text1_side_offset, text1_up_offset);
      cut_vents_or_holes(vent1_type, vent1_height, vent1_width, vent1_size, vent1_side_offset, vent1_up_offset);      
    }
}
//***********************************Main Building Modules*********************************//

if ($preview || preview) {
    rotate([-90,0,0])
        translate([0,-true_rack_height/2, -front_plate_thickness/2])
            make_plate();
            
} else {
    // Full render with details
    make_plate();
}