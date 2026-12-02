import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part1824 : Holds entry 1824 1832 := @tile entry 1824 8 (by kernel_check_true)
private theorem part1832 : Holds entry 1832 1840 := @tile entry 1832 8 (by kernel_check_true)
private theorem part1840 : Holds entry 1840 1848 := @tile entry 1840 8 (by kernel_check_true)
private theorem part1848 : Holds entry 1848 1856 := @tile entry 1848 8 (by kernel_check_true)
private theorem part1856 : Holds entry 1856 1864 := @tile entry 1856 8 (by kernel_check_true)
private theorem part1864 : Holds entry 1864 1872 := @tile entry 1864 8 (by kernel_check_true)
private theorem part1872 : Holds entry 1872 1880 := @tile entry 1872 8 (by kernel_check_true)
private theorem part1880 : Holds entry 1880 1888 := @tile entry 1880 8 (by kernel_check_true)
private theorem part1888 : Holds entry 1888 1896 := @tile entry 1888 8 (by kernel_check_true)
private theorem part1896 : Holds entry 1896 1904 := @tile entry 1896 8 (by kernel_check_true)
private theorem part1904 : Holds entry 1904 1912 := @tile entry 1904 8 (by kernel_check_true)
private theorem part1912 : Holds entry 1912 1920 := @tile entry 1912 8 (by kernel_check_true)

theorem check1824 : Holds entry 1824 1920 := (join (join (join part1824 (join part1832 part1840)) (join part1848 (join part1856 part1864))) (join (join part1872 (join part1880 part1888)) (join part1896 (join part1904 part1912))))

end Levine.RawPhysical
