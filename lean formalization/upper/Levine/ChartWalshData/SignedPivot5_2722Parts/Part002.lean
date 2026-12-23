import Levine.ChartWalshData.SignedPivot5_2722Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2722 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2722


namespace Levine.ChartWalshPrice.SignedPivot5_2722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2722 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2722


namespace Levine.ChartWalshPrice.SignedPivot5_2722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x19c019c019c019c019c019c019c00cb00c7005701d500c500550052009201a1,
  0x9500550052]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd100d100d100d100d100d100d100d90171011100e201e20122017101b100f4, fill 0x54015401540154015401540154012b815921594167026b026a42592158617908⟩,
  ⟨fill 0x1e201e201e201e201e201e201e200f4014201e200d101710111010801080008, fill 0x6b026b026b026b026b026b026b0279086a226b02540159215941738073807f80⟩,
  ⟨fill 0x1f401f401f401f401f401f401f400ea010801080008010801080142018200e2, fill 0x75087508750875087508750875081882738073807f80738073806a226b626702⟩,
  ⟨fill 0x1800180018001800180018001800000000000000180000000000000000000d1, fill 0xd040d040d040d040d040d040d040000000000000d0400000000000000005401⟩], [
  ⟨0, 1, fill 0x45184518451845184518451845181c8243c813ac15d013c843ac4236412e1722⟩,
  ⟨0, 2, fill 0x44e644e644e644e644e644e644e61d7c42360f2e18251d4141754398519813a5⟩,
  ⟨0, 3, fill 0x45184518451845184518451845180000000000004c80000000000000000015a0⟩,
  ⟨1, 2, fill 0x41754175417541754175417541750df541751d2500000f4a42524125503d0529⟩,
  ⟨1, 3, fill 0x451845184518451845184518451800000000000045d20000000000000000140e⟩,
  ⟨2, 3, fill 0x5930593059305930593059305930000000000000000000000000000000015a0⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2722


namespace Levine.ChartWalshPrice.SignedPivot5_2722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2722 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2722
