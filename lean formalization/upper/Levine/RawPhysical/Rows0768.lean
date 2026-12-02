import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part768 : Holds entry 768 776 := @tile entry 768 8 (by kernel_check_true)
private theorem part776 : Holds entry 776 784 := @tile entry 776 8 (by kernel_check_true)
private theorem part784 : Holds entry 784 792 := @tile entry 784 8 (by kernel_check_true)
private theorem part792 : Holds entry 792 800 := @tile entry 792 8 (by kernel_check_true)
private theorem part800 : Holds entry 800 808 := @tile entry 800 8 (by kernel_check_true)
private theorem part808 : Holds entry 808 816 := @tile entry 808 8 (by kernel_check_true)
private theorem part816 : Holds entry 816 824 := @tile entry 816 8 (by kernel_check_true)
private theorem part824 : Holds entry 824 832 := @tile entry 824 8 (by kernel_check_true)
private theorem part832 : Holds entry 832 840 := @tile entry 832 8 (by kernel_check_true)
private theorem part840 : Holds entry 840 848 := @tile entry 840 8 (by kernel_check_true)
private theorem part848 : Holds entry 848 856 := @tile entry 848 8 (by kernel_check_true)
private theorem part856 : Holds entry 856 864 := @tile entry 856 8 (by kernel_check_true)

theorem check768 : Holds entry 768 864 := (join (join (join part768 (join part776 part784)) (join part792 (join part800 part808))) (join (join part816 (join part824 part832)) (join part840 (join part848 part856))))

end Levine.RawPhysical
