import Levine.RankFiveDoubleMarkedCache

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p1744 : Holds cached 1744 1779 := @tile cached 1744 35 (by kernel_check_true)
private theorem p1779 : Holds cached 1779 1790 := @tile cached 1779 11 (by kernel_check_true)
private theorem p1790 : Holds cached 1790 1811 := @tile cached 1790 21 (by kernel_check_true)
private theorem p1811 : Holds cached 1811 1818 := @tile cached 1811 7 (by kernel_check_true)
private theorem p1818 : Holds cached 1818 1821 := @tile cached 1818 3 (by kernel_check_true)
private theorem p1821 : Holds cached 1821 1863 := @tile cached 1821 42 (by kernel_check_true)
private theorem p1863 : Holds cached 1863 1866 := @tile cached 1863 3 (by kernel_check_true)
private theorem p1866 : Holds cached 1866 1877 := @tile cached 1866 11 (by kernel_check_true)
private theorem p1877 : Holds cached 1877 1886 := @tile cached 1877 9 (by kernel_check_true)
private theorem p1886 : Holds cached 1886 1890 := @tile cached 1886 4 (by kernel_check_true)
private theorem p1890 : Holds cached 1890 1896 := @tile cached 1890 6 (by kernel_check_true)
private theorem p1896 : Holds cached 1896 1904 := @tile cached 1896 8 (by kernel_check_true)
private theorem p1904 : Holds cached 1904 1909 := @tile cached 1904 5 (by kernel_check_true)
private theorem p1909 : Holds cached 1909 1961 := @tile cached 1909 52 (by kernel_check_true)
private theorem p1961 : Holds cached 1961 1962 := @tile cached 1961 1 (by kernel_check_true)

theorem rows90 : Holds accept 1744 1962 := by
  rw [← cached_eq]
  exact (join (join (join p1744 (join p1779 p1790)) (join (join p1811 p1818) (join p1821 p1863))) (join (join (join p1866 p1877) (join p1886 p1890)) (join (join p1896 p1904) (join p1909 p1961))))

end Levine.RankFiveDoubleMarked
