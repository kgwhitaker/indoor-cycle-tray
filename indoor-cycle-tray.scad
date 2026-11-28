//
// Phone/ TV Remote Tray for an XTerra MBX2500 Indoor Cycle Trainer
//
// MIT License
//
// Copyright (c) 2026 Ken Whitaker
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.
//

// The Belfry OpenScad Library, v2:  https://github.com/BelfrySCAD/BOSL2
// This library must be installed in your instance of OpenScad to use this model.
include <BOSL2/std.scad>

// *** Render Parameters ***
/* [Render Options] */

// Chooses what to render.  "tray" renders the tray for 3D printing. Other options are for felt backing cutout templates.
render_object = "tray"; // [tray, phone_template, phone_rim_template, remote_template, remote_rim_template]

// *** Model Parameters ***
/* [Tray Parameters] */

// Overall width of the tray
tray_width = 140;

// Overall height of the tray
tray_height = 125;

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

// *** Mounting Hole Parameters ***
/* [Mounting Holes] */

// Mounting hole diameter
mount_hole_diam = 5;

// Mounting depth 
mount_hole_depth = 8;

// Mounting hole separation x direction
mount_hole_sep_x = 40;

// Mounting hole separation in y direction
mount_hole_sep_y = 50;

// Position of the mounting holes from the edge bottom of the tray.  0 will center them on the tray.
mount_hole_bottom_pos = 20;

// *** Felt Template Parameters ***
/* [Felt Cutout Templates] */

// Tolerance to remove from the cutout size to allow it to fit comfortably in the tray.
template_tol = 0.5;

// Thickness of the felt. The rim strip sits on the floor felt, so this comes off the strip height.
felt_thickness = 1;

// Maximum usable length of the felt stock (10.5 in). Each rim piece must fit.
felt_max_length = 266.7;

// *** "Private" variables ***
/* [Hidden] */

// OpenSCAD System Settings - Smooth curves.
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
// Creates the bottom template for the phone side of the tray.
//
module phone_cutout_template() {

  cutout_width = phone_cutout_width - template_tol;
  cutout_height = tray_height - template_tol - wall_thickness;
  rect([cutout_width, cutout_height], rounding=[0, 0, tray_corner_rounding, tray_corner_rounding]);
}

// 
// Creates the bottom template for the remote side of the tray.
//
module remote_cutout_template() {
  cutout_width = tray_width - phone_cutout_width - (wall_thickness * 3) - template_tol;
  cutout_height = tray_height - template_tol - wall_thickness;
  rect([cutout_width, cutout_height], rounding=[0, 0, tray_corner_rounding, tray_corner_rounding]);
}

//
// Creates one of two identical rim (wall lining) pieces for one pocket.
// The full wall path (side, front corner arc, front, front corner arc, side) is
// split at the centre of the front wall. Each piece covers one side wall, one
// corner arc and half the front wall. The back end's top corner is rounded to
// follow the tray's TOP+BACK edge rounding. Cut 2.
//
// Parameters:
//   pocket_width - Inside width of the pocket (X direction) whose walls the rim lines.
//
module rim_template(pocket_width) {
  r = tray_corner_rounding;
  pocket_len = tray_height - wall_thickness;
  full_len = 2 * (pocket_len - r) + (pocket_width - 2 * r) + PI * r;
  piece_len = (full_len - template_tol) / 2;
  piece_height = tray_depth - bottom_thickness - felt_thickness - template_tol;

  assert(pocket_width > 2 * r, str("Pocket width ", pocket_width, " must exceed 2 * tray_corner_rounding so the seam lands on the straight front wall."));
  assert(piece_len <= felt_max_length, str("Rim piece length ", piece_len, " exceeds felt_max_length ", felt_max_length, "."));
  echo(str("Rim piece (cut 2): length = ", piece_len, " mm, height = ", piece_height, " mm"));

  rect([piece_len, piece_height], rounding=[0, min(r, piece_height), 0, 0]);
}

//
// Rim pieces for the phone pocket.
//
module phone_rim_template() {
  rim_template(phone_cutout_width);
}

//
// Rim pieces for the remote pocket.
//
module remote_rim_template() {
  rim_template(tray_width - phone_cutout_width - (wall_thickness * 3));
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

  // Calc the y offset for the mounting holes if variable is set to align as configured with the bottom edge.
  // The margin is from the bottom of the mounting hole to the bottom edge of the tray.
  y_offset = mount_hole_bottom_pos > 0 ? (tray_height / 2) - (mount_hole_sep_y / 2) - mount_hole_bottom_pos - (mount_hole_diam / 2) : 0;

  //   echo("y_offset = ", y_offset);

  for (i = corners) {
    for (j = corners) {
      translate([i * (mount_hole_sep_x / 2), j * ( (mount_hole_sep_y / 2) ) - y_offset, -(mount_hole_depth / 2) - (bottom_thickness / 2)])
        cyl(l=mount_hole_depth, d=mount_hole_diam);
    }
  }
}

//
// Builds the entire model
//
module build_model() {

  if (render_object == "tray") {
    difference() {
      tray();
      phone_cutout();
      remote_cutout();
      mounting_holes();
    }
  } else if (render_object == "phone_template") {
    phone_cutout_template();
  } else if (render_object == "remote_template") {
    remote_cutout_template();
  } else if (render_object == "phone_rim_template") {
    phone_rim_template();
  } else if (render_object == "remote_rim_template") {
    remote_rim_template();
  }
}
build_model();
