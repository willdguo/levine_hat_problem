import Levine.ChartWalshData.SignedPivot4_3975Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3975 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3975


namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3975 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3975


namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xcf00cf00cf00cf00ae00fd001d004c00a90089008800f700c60085008400c3]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x6200620062006200b10062002200b1006a002200f900b100f10022005100b1, fill 0x610261026102610214016102660214011e8266026c8114011301660252411401⟩,
  ⟨fill 0x740074007400740022007400b1002200f9003400220022006200b100220034, fill 0x7f087f087f087f0866027f08140166026c817808660266026102140166027808⟩,
  ⟨fill 0xc000c000c000c0003400c00034007400e00088003400080008004800480008, fill 0x46244624462446247808462478087f0846403ea478087f807f80788078807f80⟩,
  ⟨fill 0x480048004800480088009000c0004800000000008800c000c000d4000000c0, fill 0x78807880788078803ea4413046247880000000003ea4462446243e4800004624⟩,
  ⟨fill 0x98000000000000000000900000000000000000, fill 0x3eb0000000000000000041300000000000000000⟩], [
  ⟨0, 1, fill 0xad40ad40ad40ad4355441841618168846402b542b54168823dc350870801cd4⟩,
  ⟨0, 2, fill 0x43884388438843883554000018011e0045896808355400002700350863021e00⟩,
  ⟨0, 3, fill 0x495c495c495c495c154a418425791c0a00000000130a1688078a258100001688⟩,
  ⟨0, 4, fill 0x82c000000000000000000000000000000000000⟩,
  ⟨1, 2, fill 0x982098209820982355441b000003c80069e63022d5511514155350853015656⟩,
  ⟨1, 3, fill 0x3560356035603562549036216182c0900000000000024314388158200005283⟩,
  ⟨1, 4, fill 0x1ec0000000000000000⟩,
  ⟨2, 3, fill 0x4a0a4a0a4a0a4a0a30034388300330030000000000003003420330030000440b⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3975


namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3975 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3975
