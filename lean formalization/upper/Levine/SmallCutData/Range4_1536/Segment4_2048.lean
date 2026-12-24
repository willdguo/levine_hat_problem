import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_2048 : Holds (test 4) 2048 2060 := @tile (test 4) 2048 12 (by kernel_check_true)
private theorem p4_2060 : Holds (test 4) 2060 2072 := @tile (test 4) 2060 12 (by kernel_check_true)
private theorem p4_2072 : Holds (test 4) 2072 2084 := @tile (test 4) 2072 12 (by kernel_check_true)
private theorem p4_2084 : Holds (test 4) 2084 2096 := @tile (test 4) 2084 12 (by kernel_check_true)
private theorem p4_2096 : Holds (test 4) 2096 2108 := @tile (test 4) 2096 12 (by kernel_check_true)
private theorem p4_2108 : Holds (test 4) 2108 2120 := @tile (test 4) 2108 12 (by kernel_check_true)
private theorem p4_2120 : Holds (test 4) 2120 2132 := @tile (test 4) 2120 12 (by kernel_check_true)
private theorem p4_2132 : Holds (test 4) 2132 2144 := @tile (test 4) 2132 12 (by kernel_check_true)
private theorem p4_2144 : Holds (test 4) 2144 2156 := @tile (test 4) 2144 12 (by kernel_check_true)
private theorem p4_2156 : Holds (test 4) 2156 2168 := @tile (test 4) 2156 12 (by kernel_check_true)
private theorem p4_2168 : Holds (test 4) 2168 2180 := @tile (test 4) 2168 12 (by kernel_check_true)
private theorem p4_2180 : Holds (test 4) 2180 2192 := @tile (test 4) 2180 12 (by kernel_check_true)
private theorem p4_2192 : Holds (test 4) 2192 2204 := @tile (test 4) 2192 12 (by kernel_check_true)
private theorem p4_2204 : Holds (test 4) 2204 2216 := @tile (test 4) 2204 12 (by kernel_check_true)
private theorem p4_2216 : Holds (test 4) 2216 2228 := @tile (test 4) 2216 12 (by kernel_check_true)
private theorem p4_2228 : Holds (test 4) 2228 2240 := @tile (test 4) 2228 12 (by kernel_check_true)
private theorem p4_2240 : Holds (test 4) 2240 2252 := @tile (test 4) 2240 12 (by kernel_check_true)
private theorem p4_2252 : Holds (test 4) 2252 2264 := @tile (test 4) 2252 12 (by kernel_check_true)
private theorem p4_2264 : Holds (test 4) 2264 2276 := @tile (test 4) 2264 12 (by kernel_check_true)
private theorem p4_2276 : Holds (test 4) 2276 2288 := @tile (test 4) 2276 12 (by kernel_check_true)
private theorem p4_2288 : Holds (test 4) 2288 2300 := @tile (test 4) 2288 12 (by kernel_check_true)
private theorem p4_2300 : Holds (test 4) 2300 2304 := @tile (test 4) 2300 4 (by kernel_check_true)

theorem segment4_2048 : Holds (test 4) 2048 2304 := (join (join (join (join p4_2048 p4_2060) (join p4_2072 (join p4_2084 p4_2096))) (join (join p4_2108 (join p4_2120 p4_2132)) (join p4_2144 (join p4_2156 p4_2168)))) (join (join (join p4_2180 p4_2192) (join p4_2204 (join p4_2216 p4_2228))) (join (join p4_2240 (join p4_2252 p4_2264)) (join p4_2276 (join p4_2288 p4_2300)))))

end Levine.SmallCutTests
