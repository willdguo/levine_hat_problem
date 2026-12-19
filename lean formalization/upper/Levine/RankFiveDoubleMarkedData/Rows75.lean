import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p1508 : Holds cached 1508 1513 := @tile cached 1508 5 (by kernel_check_true)
private theorem p1513 : Holds cached 1513 1522 := @tile cached 1513 9 (by kernel_check_true)
private theorem p1522 : Holds cached 1522 1524 := @tile cached 1522 2 (by kernel_check_true)
private theorem p1524 : Holds cached 1524 1561 := @tile cached 1524 37 (by kernel_check_true)
private theorem p1561 : Holds cached 1561 1566 := @tile cached 1561 5 (by kernel_check_true)
private theorem p1566 : Holds cached 1566 1567 := @tile cached 1566 1 (by kernel_check_true)
private theorem p1567 : Holds cached 1567 1631 := @tile cached 1567 64 (by kernel_check_true)
private theorem p1631 : Holds cached 1631 1663 := @tile cached 1631 32 (by kernel_check_true)
private theorem p1663 : Holds cached 1663 1681 := @tile cached 1663 18 (by kernel_check_true)
private theorem p1681 : Holds cached 1681 1689 := @tile cached 1681 8 (by kernel_check_true)
private theorem p1689 : Holds cached 1689 1725 := @tile cached 1689 36 (by kernel_check_true)
private theorem p1725 : Holds cached 1725 1731 := @tile cached 1725 6 (by kernel_check_true)
private theorem p1731 : Holds cached 1731 1733 := @tile cached 1731 2 (by kernel_check_true)
private theorem p1733 : Holds cached 1733 1736 := @tile cached 1733 3 (by kernel_check_true)
private theorem p1736 : Holds cached 1736 1744 := @tile cached 1736 8 (by kernel_check_true)

theorem rows75 : Holds accept 1508 1744 := by
  rw [← cached_eq]
  exact (join (join (join p1508 (join p1513 p1522)) (join (join p1524 p1561) (join p1566 p1567))) (join (join (join p1631 p1663) (join p1681 p1689)) (join (join p1725 p1731) (join p1733 p1736))))

end Levine.RankFiveDoubleMarked
