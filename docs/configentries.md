# Config Entries

This file documents the entries in the config file, explaning what they mean and which values they can take.

---

### fullscreen
* true: Shows the fullscreen dialog, after consent and instruction screens
* false: Disables the fullscreen dialog.

## grid

Defines the potential locations on the screen in form of a stimulus grid with the following properties:

### ``columns``
* Number of colums
###    ``rows``
* Number of rows
### ``hspacing``
* Horizontal distance between the positions in pixels of the reference resolution
### ``vspacing``
* Vertical distance between the positions in pixels of the reference resolution
### ``hjitter``
* Random horizontal jitter in pixels of the reference resolution from -hjitter/2 to +hjitter/2 
### ``vjitter``
* Random vertical jitter in pixels of the reference resolution from -vjitter/2 to +vjitter/2 
### ``hoffset``
* Horizontal offset in pixels of the reference resolution; moves all positions horizontally
### ``voffset``
* Vertical offset in pixels of the reference resolution; moves all positions vertically

## patch
### ``size``
* ``[X, Y]``: ``X`` is the width and ``Y`` is the height; This is the reference resolution. The real resolution might differ as the display is always scaled to the full screen size
### ``point_indicator_html``
* A string that contains placeholder ``%%``, which is replaced by the points of the clicked item. See default config / examples.
* ``null`` disables the display.
### ``points-display-html``
* A string that contains placeholder ``%%``, which is replaced by the current total of points. See default config / examples.

### ``next-patch-click-html``
* A string that contains HTML/Text for a link that leads to the next patch. See default config / examples.
### ``countdown-html``
* A string that contains placeholder ``%%`` which will be replaced with the remaining time in seconds. See [Time Limits](timelimits.md) for how to use the countdown.
 
### ``indicate_points``
* ``"none"``: No point indicators are shown when an item is collected
* ``"both"``: Both positive and negative points are indicated
* ``"negative"``: Only negative points are indicated
* ``"positive"``: Only positive points are 


## patch_types 
(list of items that can have the following entries)

### ``travel_time``
* A time in milliseconds that it taked to change into the next patch

### ``timeout``
* A time in millisconds, after which the trials termiantes automatically; Set to ``null``or delete entry for no timeout.

### ``points_goal``
* Number of points to be reached within a trial after which the trial terminates; Set to ``null``or delete entry for no point goal. 

### ``sound_events``
* List of form ``[{time : 0, sound  : 'tone.mp3', loop: true}, 
                /*more entries of this form*/]``
                ``time`` is time in milliseconds relative to the trial start when the sound is to be played; ``sound`` is the filename of an audio file located in the "stimulus" folder; ``loop`` can be set to true or false to determine whether the sound is looped. See [Audio](audio.md) for more info.

### ``elements``
(list of items with the following entries)

#### ``role``
* ``"target"``
* ``"distractor"``
#### ``amount``
* An integer number that defines how many items of this type will be instantiated
#### ``points``
* An integer number (positive or negative) of points to be added when the item is collected.

#### ``speed``
* An integer for the speed in (virtual) pixels per second with which the stimulus moves.

#### ``rotate_with_movement``
* ``false`` [default]: The image is not rotated.
* ``true``: The image is rotated to align (its vertical axis) with the movement direction.

#### ``images``
* A list of the form ``["disk-green.svg", "disk-yellow.svg", /* potentially more entries */]`` with filenames of image files located in the "stimulus" folder. When an element is instantiated, a images are picked randomly (but in a balanced fashion) from this list.

#### ``click_sounds``
* A list of the form ``["error1.mp3", "error2.mp3", /* potentially more entries */]`` with filenames of audio files located in the "stimulus" folder. When an item is clicked, a random sound of the ones from the list is played. See [Audio](audio.md) for more info.

#### ``collectible``
* ``true`` [default]: The item is removed from the screen when clicked.
* ``false``: The item remains on the screen when clicked.

#### ``trial_ends_when_all_collected``
* ``true``: When all items that have this attribute set to true are collected, the trial is ended.
* ``false`` [default]: Collecting all of these items does not affect trial termination.

#### ``trial_ends_when_one_collected``
* ``true``: When one items that has this attribute set to true is collected, the trial is ended.
* ``false`` [default]: The trial is not ended as soon as one item with this attribute is collected.

#### ``stimulus_positions``
* ``"novel"``: Each trial, stimuli are placed randomly on the grid
* ``"repeated-x"``: The random locations of this type will be generated once per participant. All patches will have the same distribution. ``x``can be 1 to 4, for four different random (but fixed per participant) random positions. [Stimulus Positions](stimulus_positions.md).



## Design
### ``sequences``
* List of the form 
  ```
  [
    "ABAB",
    "BABA"
  ]```
where "A" and "B" refer to patch type IDs. Multiple lines can be used to represent alternative orders for different participants. For more details see [Experimental Design](design.md) for details.

### ``selection_method`` 
* ``"participant"`` [default]: The row from the design sequence is rotated over participants.
* ``"random``: The random row is picked 

## Top-level entries
### ```patch_repetitions```
* Number of repetitions of each trial type. This value is ignored, if blocks.enabled is set to ``true`` (see above).






