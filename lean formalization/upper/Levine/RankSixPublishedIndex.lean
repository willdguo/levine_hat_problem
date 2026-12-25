import Levine.MiddleRankIndex
import Levine.ChartWalshData.SignedPivot6_251
import Levine.ChartWalshData.SignedPivot6_173
import Levine.ChartWalshData.SignedPivot6_37
import Levine.ChartWalshData.SignedPivot6_181
import Levine.ChartWalshData.SignedPivot6_326
import Levine.ChartWalshData.SignedPivot6_38
import Levine.ChartWalshData.SignedPivot6_22
import Levine.ChartWalshData.SignedPivot6_357
import Levine.ChartWalshData.SignedPivot6_443
import Levine.ChartWalshData.SignedPivot6_451
import Levine.ChartWalshData.SignedPivot6_48
import Levine.ChartWalshData.SignedPivot6_70
import Levine.ChartWalshData.SignedPivot6_254
import Levine.ChartWalshData.SignedPivot6_370

/-! Fourteen public baseline rank-six cases, isolated from other ranks.
For 38 and 173 the independently checked signed proof has the same exact
Checked statement as the original published mixed proof. -/
namespace Levine.RankSixPublishedIndex
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def mask : ℕ := 0x80800000000000000000400200000004000000000000000004800000000000000002020000000000000000000000000400001006000400000

def index : Verified 6 := Verified.ofList [
  Verified.single (r := 6) (k := 251) ChartWalshPrice.SignedPivot6_251.checked,
  Verified.single (r := 6) (k := 173) ChartWalshPrice.SignedPivot6_173.checked,
  Verified.single (r := 6) (k := 37) ChartWalshPrice.SignedPivot6_37.checked,
  Verified.single (r := 6) (k := 181) ChartWalshPrice.SignedPivot6_181.checked,
  Verified.single (r := 6) (k := 326) ChartWalshPrice.SignedPivot6_326.checked,
  Verified.single (r := 6) (k := 38) ChartWalshPrice.SignedPivot6_38.checked,
  Verified.single (r := 6) (k := 22) ChartWalshPrice.SignedPivot6_22.checked,
  Verified.single (r := 6) (k := 357) ChartWalshPrice.SignedPivot6_357.checked,
  Verified.single (r := 6) (k := 443) ChartWalshPrice.SignedPivot6_443.checked,
  Verified.single (r := 6) (k := 451) ChartWalshPrice.SignedPivot6_451.checked,
  Verified.single (r := 6) (k := 48) ChartWalshPrice.SignedPivot6_48.checked,
  Verified.single (r := 6) (k := 70) ChartWalshPrice.SignedPivot6_70.checked,
  Verified.single (r := 6) (k := 254) ChartWalshPrice.SignedPivot6_254.checked,
  Verified.single (r := 6) (k := 370) ChartWalshPrice.SignedPivot6_370.checked]

theorem bits_eq : index.bits = mask := by decide +kernel

end Levine.RankSixPublishedIndex
