import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1920 : Holds entry 1920 1928 := @tile entry 1920 8 (by kernel_check_true)
private theorem part1928 : Holds entry 1928 1936 := @tile entry 1928 8 (by kernel_check_true)
private theorem part1936 : Holds entry 1936 1944 := @tile entry 1936 8 (by kernel_check_true)
private theorem part1944 : Holds entry 1944 1952 := @tile entry 1944 8 (by kernel_check_true)
private theorem part1952 : Holds entry 1952 1960 := @tile entry 1952 8 (by kernel_check_true)
private theorem part1960 : Holds entry 1960 1968 := @tile entry 1960 8 (by kernel_check_true)
private theorem part1968 : Holds entry 1968 1976 := @tile entry 1968 8 (by kernel_check_true)
private theorem part1976 : Holds entry 1976 1984 := @tile entry 1976 8 (by kernel_check_true)
private theorem part1984 : Holds entry 1984 1992 := @tile entry 1984 8 (by kernel_check_true)
private theorem part1992 : Holds entry 1992 2000 := @tile entry 1992 8 (by kernel_check_true)
private theorem part2000 : Holds entry 2000 2008 := @tile entry 2000 8 (by kernel_check_true)
private theorem part2008 : Holds entry 2008 2016 := @tile entry 2008 8 (by kernel_check_true)

theorem check1920 : Holds entry 1920 2016 := (join (join (join part1920 (join part1928 part1936)) (join part1944 (join part1952 part1960))) (join (join part1968 (join part1976 part1984)) (join part1992 (join part2000 part2008))))

end Levine.RawPhysical
