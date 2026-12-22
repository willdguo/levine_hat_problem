import Levine.MiddleRankIndex
import Levine.RankThreeLowCharts.LocalVerified
import Levine.RankThreeLowCharts.Row328Local
import Levine.RankThreeLowCharts.Row906Local
import Levine.RankThreeLowCharts.Row1087Local
import Levine.RankThreeLowCharts.Row310Local
import Levine.RankThreeLowCharts.Row495Local
import Levine.RankThreeLowCharts.Row518Local
import Levine.RankThreeLowCharts.Row494Local
import Levine.RankThreeLowCharts.Row158Local
import Levine.RankThreeLowCharts.Row627Local
import Levine.RankThreeLowCharts.Row374Local

namespace Levine.RankThreeLowCharts
open MiddleRankIndex (Verified)

def localVerifiedExpanded : Verified 3 := Verified.ofList [
  localVerified,
  Verified.single Chart328.checked328Local,
  Verified.single Chart906.checked906Local,
  Verified.single Chart1087.checked1087Local,
  Verified.single Chart310.checked310Local,
  Verified.single Chart495.checked495Local,
  Verified.single Chart518.checked518Local,
  Verified.single Chart494.checked494Local,
  Verified.single Chart158.checked158Local,
  Verified.single Chart627.checked627Local,
  Verified.single Chart374.checked374Local]
def localVerifiedExpandedIds : List ℕ := [158, 275, 301, 310, 328, 337, 338, 350, 365, 374, 399, 456, 494, 495, 518, 546, 627, 641, 666, 704, 815, 906, 972, 973, 1040, 1049, 1082, 1087, 1169, 1193, 1208, 1233, 1304, 1326, 1337, 1478, 1513]
theorem localVerifiedExpandedAccepted : localVerifiedExpandedIds.all (fun k => localVerifiedExpanded.bits.testBit k) = true := by
  decide +kernel

end Levine.RankThreeLowCharts
