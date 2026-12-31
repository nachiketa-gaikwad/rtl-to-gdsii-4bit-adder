set PDK_PATH ./../ref 

### pre-placement check

check_design -checks pre_placement_stage

### step 1: to remove default mode/corner/scenario

current_mode
current_corner
current_scenario
remove_modes -all; remove_corners -all; remove_scenarios -all

#### mode for placement

set mode1 "func"
set corner1 "nom"
set scenario1 "${mode1}::${corner1}"

create_mode $mode1
create_corner $corner1
create_scenario -name func::nom -mode func -corner nom

current_mode func
current_corner nom
current_scenario func::nom

### to check analyasis status and set it false or true
#report_scenarios
#set_scenario_status -active false func::nom
#set_scenario_status -setup false func::nom

source -echo ./../CONSTRAINTS/full_adder.sdc -verbose

set_dont_use [get_lib_cells */FADD*]
set_dont_use [get_lib_cells */HADD*]
set_dont_use [get_lib_cells */AO*]
set_dont_use [get_lib_cells */OA*]
set_dont_use [get_lib_cells */NAND*]
set_dont_use [get_lib_cells */XOR*]
set_dont_use [get_lib_cells */NOR*]
set_dont_use [get_lib_cells */XNOR*]
set_dont_use [get_lib_cells */MUX*]

### Capacitance worst - Cmax ###

set parasitic1 "p1"
set tluplus_file$parasitic1 "$PDK_PATH/tech/star_rcxt/saed32nm_1p9m_Cmax.tluplus"
set layer_map_file$parasitic1 "$PDK_PATH/tech/star_rcxt/saed32nm_tf_itf_tluplus.map"

### Capacitance best - Cmin ###

set parasitic2 "p2"
set tluplus_file$parasitic2 "$PDK_PATH/tech/star_rcxt/saed32nm_1p9m_Cmin.tluplus"
set layer_map_file$parasitic2 "$PDK_PATH/tech/star_rcxt/saed32nm_tf_itf_tluplus.map"

read_parasitic_tech -tlup $tluplus_filep1 -layermap $layer_map_filep1 -name p1
read_parasitic_tech -tlup $tluplus_filep2 -layermap $layer_map_filep2 -name p2

set_parasitic_parameters -late_spec $parasitic1 -early_spec $parasitic2
set_app_options -name place.coarse.continue_on_missing_scandef -value true

place_pins -self
place_opt
legalize_placement

report_timing
report_qor

save_block -as full_adder_placement
save_lib
