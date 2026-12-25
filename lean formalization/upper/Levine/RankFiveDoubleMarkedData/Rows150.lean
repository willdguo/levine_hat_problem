import Levine.RankFiveDoubleMarkedData.Rows150.Part00
import Levine.RankFiveDoubleMarkedData.Rows150.Part01
import Levine.RankFiveDoubleMarkedData.Rows150.Part02
import Levine.RankFiveDoubleMarkedData.Rows150.Part03
import Levine.RankFiveDoubleMarkedData.Rows150.Part04
import Levine.RankFiveDoubleMarkedData.Rows150.Part05
import Levine.RankFiveDoubleMarkedData.Rows150.Part06
import Levine.RankFiveDoubleMarkedData.Rows150.Part07
import Levine.RankFiveDoubleMarkedData.Rows150.Part08
import Levine.RankFiveDoubleMarkedData.Rows150.Part09
import Levine.RankFiveDoubleMarkedData.Rows150.Part10
import Levine.RankFiveDoubleMarkedData.Rows150.Part11
import Levine.RankFiveDoubleMarkedData.Rows150.Part12
import Levine.RankFiveDoubleMarkedData.Rows150.Part13
import Levine.RankFiveDoubleMarkedData.Rows150.Part14

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem rows150 : Holds accept 2979 3462 := by
  rw [← shared_eq]
  exact (join (join (join p2979 (join p3020 p3024)) (join (join p3058 p3075) (join p3097 p3111))) (join (join (join p3115 p3136) (join p3186 p3264)) (join (join p3285 p3328) (join p3419 p3434))))

end Levine.RankFiveDoubleMarked
