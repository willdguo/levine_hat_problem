import Levine.RankFiveDoubleMarkedData.Rows120.Part00
import Levine.RankFiveDoubleMarkedData.Rows120.Part01
import Levine.RankFiveDoubleMarkedData.Rows120.Part02
import Levine.RankFiveDoubleMarkedData.Rows120.Part03
import Levine.RankFiveDoubleMarkedData.Rows120.Part04
import Levine.RankFiveDoubleMarkedData.Rows120.Part05
import Levine.RankFiveDoubleMarkedData.Rows120.Part06
import Levine.RankFiveDoubleMarkedData.Rows120.Part07
import Levine.RankFiveDoubleMarkedData.Rows120.Part08
import Levine.RankFiveDoubleMarkedData.Rows120.Part09
import Levine.RankFiveDoubleMarkedData.Rows120.Part10
import Levine.RankFiveDoubleMarkedData.Rows120.Part11
import Levine.RankFiveDoubleMarkedData.Rows120.Part12
import Levine.RankFiveDoubleMarkedData.Rows120.Part13
import Levine.RankFiveDoubleMarkedData.Rows120.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows120 : Holds accept 2439 2742 := by
  rw [← shared_eq]
  exact (join (join (join p2439 (join p2443 p2445)) (join (join p2447 p2512) (join p2517 p2549))) (join (join (join p2550 p2602) (join p2641 p2678)) (join (join p2700 p2704) (join p2708 p2735))))

end Levine.RankFiveDoubleMarked
