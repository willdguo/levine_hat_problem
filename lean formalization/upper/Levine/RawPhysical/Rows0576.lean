import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part576 : Holds entry 576 584 := @tile entry 576 8 (by kernel_check_true)
private theorem part584 : Holds entry 584 592 := @tile entry 584 8 (by kernel_check_true)
private theorem part592 : Holds entry 592 600 := @tile entry 592 8 (by kernel_check_true)
private theorem part600 : Holds entry 600 608 := @tile entry 600 8 (by kernel_check_true)
private theorem part608 : Holds entry 608 616 := @tile entry 608 8 (by kernel_check_true)
private theorem part616 : Holds entry 616 624 := @tile entry 616 8 (by kernel_check_true)
private theorem part624 : Holds entry 624 632 := @tile entry 624 8 (by kernel_check_true)
private theorem part632 : Holds entry 632 640 := @tile entry 632 8 (by kernel_check_true)
private theorem part640 : Holds entry 640 648 := @tile entry 640 8 (by kernel_check_true)
private theorem part648 : Holds entry 648 656 := @tile entry 648 8 (by kernel_check_true)
private theorem part656 : Holds entry 656 664 := @tile entry 656 8 (by kernel_check_true)
private theorem part664 : Holds entry 664 672 := @tile entry 664 8 (by kernel_check_true)

theorem check576 : Holds entry 576 672 := (join (join (join part576 (join part584 part592)) (join part600 (join part608 part616))) (join (join part624 (join part632 part640)) (join part648 (join part656 part664))))

end Levine.RawPhysical
