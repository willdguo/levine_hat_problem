import Levine.MiddleRankIndex
import Levine.RankThreeLowCharts.Row275Local
import Levine.RankThreeLowCharts.Row301Local
import Levine.RankThreeLowCharts.Row337Local
import Levine.RankThreeLowCharts.Row338Local
import Levine.RankThreeLowCharts.Row350Local
import Levine.RankThreeLowCharts.Row365Local
import Levine.RankThreeLowCharts.Row399Local
import Levine.RankThreeLowCharts.Row456Local
import Levine.RankThreeLowCharts.Row546Local
import Levine.RankThreeLowCharts.Row641Local
import Levine.RankThreeLowCharts.Row666Local
import Levine.RankThreeLowCharts.Row704Local
import Levine.RankThreeLowCharts.Row815Local
import Levine.RankThreeLowCharts.Row972Local
import Levine.RankThreeLowCharts.Row973Local
import Levine.RankThreeLowCharts.Row1040Local
import Levine.RankThreeLowCharts.Row1049Local
import Levine.RankThreeLowCharts.Row1082Local
import Levine.RankThreeLowCharts.Row1169Local
import Levine.RankThreeLowCharts.Row1193Local
import Levine.RankThreeLowCharts.Row1208Local
import Levine.RankThreeLowCharts.Row1233Local
import Levine.RankThreeLowCharts.Row1304Local
import Levine.RankThreeLowCharts.Row1326Local
import Levine.RankThreeLowCharts.Row1337Local
import Levine.RankThreeLowCharts.Row1478Local
import Levine.RankThreeLowCharts.Row1513Local

namespace Levine.RankThreeLowCharts

open MiddleRankIndex (Verified)

def localVerified : Verified 3 := Verified.ofList [
  Verified.single Chart275.checked275Local,
  Verified.single Chart301.checked301Local,
  Verified.single Chart337.checked337Local,
  Verified.single Chart338.checked338Local,
  Verified.single Chart350.checked350Local,
  Verified.single Chart365.checked365Local,
  Verified.single Chart399.checked399Local,
  Verified.single Chart456.checked456Local,
  Verified.single Chart546.checked546Local,
  Verified.single Chart641.checked641Local,
  Verified.single Chart666.checked666Local,
  Verified.single Chart704.checked704Local,
  Verified.single Chart815.checked815Local,
  Verified.single Chart972.checked972Local,
  Verified.single Chart973.checked973Local,
  Verified.single Chart1040.checked1040Local,
  Verified.single Chart1049.checked1049Local,
  Verified.single Chart1082.checked1082Local,
  Verified.single Chart1169.checked1169Local,
  Verified.single checked1193Local,
  Verified.single checked1208Local,
  Verified.single Chart1233.checked1233Local,
  Verified.single Chart1304.checked1304Local,
  Verified.single Chart1326.checked1326Local,
  Verified.single Chart1337.checked1337Local,
  Verified.single Chart1478.checked1478Local,
  Verified.single Chart1513.checked1513Local]

def localVerifiedIds : List ℕ := [275, 301, 337, 338, 350, 365, 399, 456, 546, 641, 666, 704, 815, 972, 973, 1040, 1049, 1082, 1169, 1193, 1208, 1233, 1304, 1326, 1337, 1478, 1513]

theorem localAccepted : localVerifiedIds.all (fun k => localVerified.bits.testBit k) = true := by
  decide +kernel

end Levine.RankThreeLowCharts
