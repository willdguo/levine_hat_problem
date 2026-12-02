import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part672 : Holds entry 672 680 := @tile entry 672 8 (by kernel_check_true)
private theorem part680 : Holds entry 680 688 := @tile entry 680 8 (by kernel_check_true)
private theorem part688 : Holds entry 688 696 := @tile entry 688 8 (by kernel_check_true)
private theorem part696 : Holds entry 696 704 := @tile entry 696 8 (by kernel_check_true)
private theorem part704 : Holds entry 704 712 := @tile entry 704 8 (by kernel_check_true)
private theorem part712 : Holds entry 712 720 := @tile entry 712 8 (by kernel_check_true)
private theorem part720 : Holds entry 720 728 := @tile entry 720 8 (by kernel_check_true)
private theorem part728 : Holds entry 728 736 := @tile entry 728 8 (by kernel_check_true)
private theorem part736 : Holds entry 736 744 := @tile entry 736 8 (by kernel_check_true)
private theorem part744 : Holds entry 744 752 := @tile entry 744 8 (by kernel_check_true)
private theorem part752 : Holds entry 752 760 := @tile entry 752 8 (by kernel_check_true)
private theorem part760 : Holds entry 760 768 := @tile entry 760 8 (by kernel_check_true)

theorem check672 : Holds entry 672 768 := (join (join (join part672 (join part680 part688)) (join part696 (join part704 part712))) (join (join part720 (join part728 part736)) (join part744 (join part752 part760))))

end Levine.RawPhysical
