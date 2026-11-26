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
tray_depth = 15;

// Corner Rounding
tray_corner_rounding = 10;

// Thickness of the walls
wall_thickness = 2;

// Thickness of the bottom.  Needs to be thick enough to handle screws going in to the bottom, but not protruding.
bottom_thickness = 10;

// Width of Phone Pocket.  The remainder of the tray will be for the remote.
phone_cutout_width = 90;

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
  translate([x_offset, wall_thickness, wall_thickness])
    cuboid([phone_cutout_width, tray_height, tray_depth], rounding=tray_corner_rounding, edges=[FRONT + LEFT, FRONT + RIGHT]);
}

//
// Remote Cutout .. uses remaining space.
//
module remote_cutout() {
  remote_width = tray_width - phone_cutout_width - (wall_thickness * 3);
  x_offset = (tray_width / 2) + -(remote_width / 2) - wall_thickness;
  translate([x_offset, wall_thickness, wall_thickness])
    cuboid([remote_width, tray_height, tray_depth], rounding=tray_corner_rounding, edges=[FRONT + LEFT, FRONT + RIGHT]);
}

//
// Builds the entire model
//
module build_model() {

  difference() {
    tray();

    phone_cutout();
      remote_cutout();

  }


}
build_model();
