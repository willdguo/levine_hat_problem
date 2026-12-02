import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part864 : Holds entry 864 872 := @tile entry 864 8 (by kernel_check_true)
private theorem part872 : Holds entry 872 880 := @tile entry 872 8 (by kernel_check_true)
private theorem part880 : Holds entry 880 888 := @tile entry 880 8 (by kernel_check_true)
private theorem part888 : Holds entry 888 896 := @tile entry 888 8 (by kernel_check_true)
private theorem part896 : Holds entry 896 904 := @tile entry 896 8 (by kernel_check_true)
private theorem part904 : Holds entry 904 912 := @tile entry 904 8 (by kernel_check_true)
private theorem part912 : Holds entry 912 920 := @tile entry 912 8 (by kernel_check_true)
private theorem part920 : Holds entry 920 928 := @tile entry 920 8 (by kernel_check_true)
private theorem part928 : Holds entry 928 936 := @tile entry 928 8 (by kernel_check_true)
private theorem part936 : Holds entry 936 944 := @tile entry 936 8 (by kernel_check_true)
private theorem part944 : Holds entry 944 952 := @tile entry 944 8 (by kernel_check_true)
private theorem part952 : Holds entry 952 960 := @tile entry 952 8 (by kernel_check_true)

theorem check864 : Holds entry 864 960 := (join (join (join part864 (join part872 part880)) (join part888 (join part896 part904))) (join (join part912 (join part920 part928)) (join part936 (join part944 part952))))

end Levine.RawPhysical
