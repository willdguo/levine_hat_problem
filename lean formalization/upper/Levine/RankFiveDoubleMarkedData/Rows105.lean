import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p1962 : Holds cached 1962 2000 := @tile cached 1962 38 (by kernel_check_true)
private theorem p2000 : Holds cached 2000 2005 := @tile cached 2000 5 (by kernel_check_true)
private theorem p2005 : Holds cached 2005 2009 := @tile cached 2005 4 (by kernel_check_true)
private theorem p2009 : Holds cached 2009 2010 := @tile cached 2009 1 (by kernel_check_true)
private theorem p2010 : Holds cached 2010 2015 := @tile cached 2010 5 (by kernel_check_true)
private theorem p2015 : Holds cached 2015 2017 := @tile cached 2015 2 (by kernel_check_true)
private theorem p2017 : Holds cached 2017 2038 := @tile cached 2017 21 (by kernel_check_true)
private theorem p2038 : Holds cached 2038 2081 := @tile cached 2038 43 (by kernel_check_true)
private theorem p2081 : Holds cached 2081 2228 := @tile cached 2081 147 (by kernel_check_true)
private theorem p2228 : Holds cached 2228 2261 := @tile cached 2228 33 (by kernel_check_true)
private theorem p2261 : Holds cached 2261 2286 := @tile cached 2261 25 (by kernel_check_true)
private theorem p2286 : Holds cached 2286 2320 := @tile cached 2286 34 (by kernel_check_true)
private theorem p2320 : Holds cached 2320 2321 := @tile cached 2320 1 (by kernel_check_true)
private theorem p2321 : Holds cached 2321 2353 := @tile cached 2321 32 (by kernel_check_true)
private theorem p2353 : Holds cached 2353 2439 := @tile cached 2353 86 (by kernel_check_true)

theorem rows105 : Holds accept 1962 2439 := by
  rw [← cached_eq]
  exact (join (join (join p1962 (join p2000 p2005)) (join (join p2009 p2010) (join p2015 p2017))) (join (join (join p2038 p2081) (join p2228 p2261)) (join (join p2286 p2320) (join p2321 p2353))))

end Levine.RankFiveDoubleMarked
