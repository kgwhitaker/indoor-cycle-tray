//
// Phone/ TV Remote Tray for an XTerra MBX2500 Indoor Cycle Trainer
//
//
//
//

// The Belfry OpenScad Library, v2:  https://github.com/BelfrySCAD/BOSL2
// This library must be installed in your instance of OpenScad to use this model.
include <BOSL2/std.scad>

// *** Model Parameters ***
/* [Model Parameters] */

// Overall width of the tray
tray_width = 140;

// Overall height of the tray
tray_height = 175;

// Overall depth of the tray
tray_depth = 25;

// Corner Rounding
tray_corner_rounding = 10;

// Thickness of the walls
wall_thickness = 2;

// Width of Phone Pocket.  The remainder of the tray will be for the remote.
phone_cutout_width = 90;

// Thickness of the bottom.  Needs to be thick enough to handle screws going in to the bottom, but not protruding.
bottom_thickness = 10;

// Mounting hole diameter
mount_hole_diam = 5;

// Mounting depth 
mount_hole_depth = 8;

// Mounting hole separation x direction
mount_hole_sep_x = 40;

// Mounting hole separation in y direction
mount_hole_sep_y = 60;

// *** "Private" variables ***
/* [Hidden] */

// OpenSCAD System Settings
$fa = 1;
$fs = 0.4;

//
// Basic Tray Shape
//
module tray() {
  cuboid([tray_width, tray_height, tray_depth], rounding=tray_corner_rounding, edges=[FRONT + LEFT, FRONT + RIGHT, TOP + BACK]);
}

//
// Phone Cutout
//
module phone_cutout() {
  x_offset = -(tray_width / 2) + (phone_cutout_width / 2) + wall_thickness;
  translate([x_offset, wall_thickness, bottom_thickness])
    cuboid([phone_cutout_width, tray_height, tray_depth], rounding=tray_corner_rounding, edges=[FRONT + LEFT, FRONT + RIGHT]);
}

//
// Remote Cutout .. uses remaining space.
//
module remote_cutout() {
  remote_width = tray_width - phone_cutout_width - (wall_thickness * 3);
  x_offset = (tray_width / 2) + -(remote_width / 2) - wall_thickness;
  translate([x_offset, wall_thickness, bottom_thickness])
    cuboid([remote_width, tray_height, tray_depth], rounding=tray_corner_rounding, edges=[FRONT + LEFT, FRONT + RIGHT]);
}

//
// Mounting holes that are on the bottom with screws coming up from the bottom.
//
module mounting_holes() {
  corners = [-1, 1];

  for (i = corners) {
    for (j = corners) {
      translate([i * (mount_hole_sep_x / 2), j * (mount_hole_sep_y / 2), -(mount_hole_depth / 2) - (bottom_thickness / 2)])
        cyl(l=mount_hole_depth, d=mount_hole_diam);
    }
  }
}

//
// Builds the entire model
//
module build_model() {
  difference() {
    tray();

    phone_cutout();
    remote_cutout();
    mounting_holes();;
  }
}
build_model();
