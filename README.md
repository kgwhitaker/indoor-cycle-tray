# Tray for Phone and Remote on Indoor Cycle

This is to replace the LCD screen on the XTerra MBX2500 Indoor Cycle Trainer with a tray that holds a phone and a remote. This is a basic indoor cycle and the LCD screen is very basic. Since I use Apple Fitness+ I am always just matching the pace of the coach and my Apple Watch is capturing other stats on my ride. Rather than have a useless screen in front of me, I wanted to have this tray to hold my phone and the remote; more than once I have had to pause a workout for these items.

## Dependencies and Customization

This model is built using the tools listed below. Install these tools and you can open up the SCAD file in this repo to customize as needed.

- [OpenSCAD](https://openscad.org)
- [The Belfry OpenScad Library, v2.0.](https://github.com/BelfrySCAD/BOSL2)

The `*.3mf` file in this repo is a [Orca Slicer](https://orcaslicer.com) project files used to print the models.

## Model Parameters

You can modify the following parameters in [OpenSCAD Customizer](https://en.wikibooks.org/wiki/OpenSCAD_User_Manual/Customizer) to meet your specific needs.

| Parameter               | Description                                                                                                                                                                                   |
| ----------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `tray_width`            | Overall width of the tray.                                                                                                                                                                    |
| `tray_height`           | Overall height of the tray.                                                                                                                                                                   |
| `tray_depth`            | Overall depth of the tray.                                                                                                                                                                    |
| `tray_corner_rounding`  | Radius of the tray's corner rounding.                                                                                                                                                         |
| `wall_thickness`        | Thickness of the walls.                                                                                                                                                                       |
| `phone_cutout_width`    | Width of the phone pocket. The rest of the tray is used for the remote pocket.                                                                                                                |
| `bottom_thickness`      | Thickness of the bottom. It must be thick enough to take the mounting screws without them poking through.                                                                                     |
| `mount_hole_diam`       | Diameter of the mounting holes.                                                                                                                                                               |
| `mount_hole_depth`      | Depth of the mounting holes.                                                                                                                                                                  |
| `mount_hole_sep_x`      | Spacing between the mounting holes in the X direction.                                                                                                                                        |
| `mount_hole_sep_y`      | Spacing between the mounting holes in the Y direction.                                                                                                                                        |
| `mount_hole_bottom_pos` | Distance of the mounting holes from the bottom edge of the tray. `0` centers them on the tray.                                                                                                |
| `template_tol`          | Amount removed from each felt cutout so it fits comfortably in the tray.                                                                                                                      |
| `felt_thickness`        | Thickness of the felt. The rim strip sits on the floor felt, so this is subtracted from the strip height.                                                                                     |
| `felt_max_length`       | Maximum usable length of the felt stock (default 266.7 mm, i.e. 10.5 in). Each rim piece must fit within it.                                                                                  |
| `render_object`         | Chooses what to render. `tray` renders the tray for 3D printing. `phone_template`, `phone_rim_template`, `remote_template` and `remote_rim_template` render the felt lining cutout templates. |

## Tray Felt Lining

In addition to the 3D printed tray, I lined the inside of the tray with felt. This is to keep things from rattling and give a soft place for the phone and remote to sit. I used [adhesive backed felt](https://a.co/d/0gKstifX) so I could just stick it on the tray. To have the felt cut perfectly for lining the tray, I used a [Cricut Maker](https://cricut.com/en-us/) using the generated SVG files.  In one piece, the rim templates are longer than the felt sheet. To accommodate this, it two pieces that are identical, but mirrored when cut.  The number of cuts for a piece are noted below.

### Creating the SVG Files and Cutting Felt in Cricut Design Space

The felt lining is made of six pieces. Each SVG file comes from the same SCAD file by changing the `render_object` parameter:

| `render_object`       | SVG File                  | Felt Piece                              | Cut |
| --------------------- | ------------------------- | --------------------------------------- | --- |
| `phone_template`      | `phone-template.svg`      | Floor of the phone pocket               | 1   |
| `phone_rim_template`  | `phone-rim-template.svg`  | Wall lining strip for the phone pocket  | 2   |
| `remote_template`     | `remote-template.svg`     | Floor of the remote pocket              | 1   |
| `remote_rim_template` | `remote-rim-template.svg` | Wall lining strip for the remote pocket | 2   |

The SVG files in this repo were made with the default parameters. If you change any tray or felt parameters, make new SVG files so the felt still fits.

#### Creating Each SVG File in OpenSCAD

1. Open `indoor-cycle-tray.scad` in OpenSCAD and open the Customizer (**Window > Customizer**).
2. Under **Felt Cutout Templates**, set `template_tol` and `felt_thickness` for your felt. For the rim strips, set `felt_max_length` to the longest piece your felt stock can hold.
3. Under **Render Options**, set `render_object` to the template you want (for example `phone_template`).
4. Render the model with **Design > Render** (F6). You can only export to SVG after a full render.
5. For the rim templates, look in the console for the `Rim piece (cut 2): length = ..., height = ...` line. It gives the size of the strip. If the piece is longer than `felt_max_length`, the render stops with an error.
6. Export with **File > Export > Export as SVG...** and save it using the matching file name from the table above.
7. Do steps 3–6 again for each of the other three templates.

OpenSCAD writes the SVG files in millimeters, so they load into Cricut Design Space at their real size.

#### Loading the SVG Files into Cricut Design Space

1. Choose **Cardstock Cutout** as the project type selecting a **Custom Cardstock Cut-out**.
1. Select **Upload > Upload Image** from the left panel.
1. Select **Browse**, choose one of the SVG files and select **Upload**. Do this for each of the four files.
1. Select the uploaded images under **Recent Uploads** and select **Add to Canvas**.
1. Make sure each shape's **Operation** is set to **Basic Cut**.
1. Check each shape's size in the **Size** fields at the top of the canvas against the expected sizes below. Don't resize the shapes, or the felt will not fit the pocket.
1. Select each rim strip and **Duplicate** it so there are two of each, for six pieces in all.
1. **Note that when you load the rim templates into Design Space, one of each size will need to be mirrored so that the curve matches the adhesive side of the tray.**

#### Cutting the Felt

1. Select **Make It** and choose **On Mat** as the load type. On the mat preview, pick the mat size and move the pieces so they all fit inside your felt sheet. Make sure **Mirror** is off.
2. Select **Felt** as the material type and follow the on-screen prompts to cut out the felt pieces.

## Example Output

### Felt-Lined Tray

The printed tray with the felt floor and rim strips fitted in both pockets.

![Top view of the felt-lined tray showing the phone and remote pockets](images/IMG_6761.jpeg)

![Angled view of the felt-lined tray](images/IMG_6762.jpeg)

### Mounting Holes

The bottom of the tray, showing the four mounting holes for the screws that attach it to the cycle.

![Bottom of the tray with four mounting holes](images/IMG_6763.jpeg)

### Phone and Remote in the Tray

![Tray holding a phone and a TV remote](images/IMG_0009.jpeg)

### Installed on the Indoor Cycle

The tray mounted on the cycle's handlebars in place of the LCD screen.

![Tray installed on the indoor cycle handlebars holding a phone and remote](images/IMG_0010.jpeg)


