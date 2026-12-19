import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p1469 : Holds accept 1469 1507 := @tile accept 1469 38 (by kernel_check_true)
private theorem p1507 : Holds accept 1507 1532 := @tile accept 1507 25 (by kernel_check_true)
private theorem p1532 : Holds accept 1532 1623 := @tile accept 1532 91 (by kernel_check_true)
private theorem p1623 : Holds accept 1623 1747 := @tile accept 1623 124 (by kernel_check_true)
private theorem p1747 : Holds accept 1747 1845 := @tile accept 1747 98 (by kernel_check_true)
private theorem p1845 : Holds accept 1845 1948 := @tile accept 1845 103 (by kernel_check_true)
private theorem p1948 : Holds accept 1948 2054 := @tile accept 1948 106 (by kernel_check_true)
private theorem p2054 : Holds accept 2054 2061 := @tile accept 2054 7 (by kernel_check_true)
private theorem p2061 : Holds accept 2061 2063 := @tile accept 2061 2 (by kernel_check_true)
private theorem p2063 : Holds accept 2063 2310 := @tile accept 2063 247 (by kernel_check_true)
private theorem p2310 : Holds accept 2310 2379 := @tile accept 2310 69 (by kernel_check_true)
private theorem p2379 : Holds accept 2379 2380 := @tile accept 2379 1 (by kernel_check_true)
private theorem p2380 : Holds accept 2380 2384 := @tile accept 2380 4 (by kernel_check_true)
private theorem p2384 : Holds accept 2384 2477 := @tile accept 2384 93 (by kernel_check_true)
private theorem p2477 : Holds accept 2477 2503 := @tile accept 2477 26 (by kernel_check_true)

theorem rows15 : Holds accept 1469 2503 :=
  (join (join (join p1469 (join p1507 p1532)) (join (join p1623 p1747) (join p1845 p1948))) (join (join (join p2054 p2061) (join p2063 p2310)) (join (join p2379 p2380) (join p2384 p2477))))

end Levine.RankFourDoubleMarked
