import Levine.MiddleRankIndex
import Levine.RankThreeLowCharts.LocalVerifiedExpanded
import Levine.RankThreeLowCharts.Row1093Local
import Levine.RankThreeLowCharts.Row552Local
import Levine.RankThreeLowCharts.Row256Local
import Levine.RankThreeLowCharts.Row403Local
import Levine.RankThreeLowCharts.Row141Local
import Levine.RankThreeLowCharts.Row160Local
import Levine.RankThreeLowCharts.Row394Local
import Levine.RankThreeLowCharts.Row274Local
import Levine.RankThreeLowCharts.Row982Local
import Levine.RankThreeLowCharts.Row311Local
import Levine.RankThreeLowCharts.Row123Local
import Levine.RankThreeLowCharts.Row695Local
import Levine.RankThreeLowCharts.Row359Local

namespace Levine.RankThreeLowCharts
open MiddleRankIndex (Verified)

def overnightRank3 : Verified 3 := Verified.ofList [
  localVerifiedExpanded,
  Verified.single Chart1093.checked1093Local,
  Verified.single Chart552.checked552Local,
  Verified.single Chart256.checked256Local,
  Verified.single Chart403.checked403Local,
  Verified.single Chart141.checked141Local,
  Verified.single Chart160.checked160Local,
  Verified.single Chart394.checked394Local,
  Verified.single Chart274.checked274Local,
  Verified.single Chart982.checked982Local,
  Verified.single Chart311.checked311Local,
  Verified.single Chart123.checked123Local,
  Verified.single Chart695.checked695Local,
  Verified.single Chart359.checked359Local]
def overnightRank3Ids : List ℕ := [123, 141, 158, 160, 256, 274, 275, 301, 310, 311, 328, 337, 338, 350, 359, 365, 374, 394, 399, 403, 456, 494, 495, 518, 546, 552, 627, 641, 666, 695, 704, 815, 906, 972, 973, 982, 1040, 1049, 1082, 1087, 1093, 1169, 1193, 1208, 1233, 1304, 1326, 1337, 1478, 1513]
theorem overnightRank3Accepted : overnightRank3Ids.all (fun k => overnightRank3.bits.testBit k) = true := by
  decide +kernel

end Levine.RankThreeLowCharts
