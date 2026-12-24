import Levine.ChartWalshData.SignedPivot4_4171Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4171 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4171


namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4171 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xa2, 0x38], 6, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x4201⟩,
    ⟨extendPacket0 0x5c, extendPacket0 0x5a8⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x6a84⟩,
    ⟨extendPacket0 0x82, extendPacket0 0x7222⟩,
    ⟨extendPacket0 0xb0, extendPacket0 0x1510⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0x68c0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x5c, extendPacket0 0x2, extendPacket0 0x528⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x7, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0xb, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0xc, extendPacket0 0x8a2⟩], [
      ⟨0, 1, extendPacket0 0x5cc⟩,
      ⟨0, 2, extendPacket0 0xa43⟩,
      ⟨0, 3, extendPacket0 0x207⟩,
      ⟨1, 2, extendPacket0 0x9ba⟩,
      ⟨1, 3, extendPacket0 0x432⟩,
      ⟨2, 3, extendPacket0 0xa43⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x59, extendPacket0 0x5, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x6e, extendPacket0 0x1a, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x6b, extendPacket0 0x1d, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0xc6, extendPacket0 0x1e, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x4240⟩,
      ⟨0, 2, extendPacket0 0x6206⟩,
      ⟨0, 3, extendPacket0 0x207⟩,
      ⟨0, 4, extendPacket0 0x207⟩,
      ⟨1, 2, extendPacket0 0x215e⟩,
      ⟨1, 3, extendPacket0 0x207⟩,
      ⟨2, 3, extendPacket0 0x2a05⟩,
      ⟨2, 4, extendPacket0 0x2b1d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0x13, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x14, extendPacket0 0x5280⟩], [
      ⟨0, 1, extendPacket0 0x42a6⟩,
      ⟨0, 2, extendPacket0 0x4240⟩,
      ⟨0, 3, extendPacket0 0x1038⟩,
      ⟨1, 2, extendPacket0 0x2e1⟩,
      ⟨1, 3, extendPacket0 0x1215⟩,
      ⟨2, 3, extendPacket0 0x1038⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4171


namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4171 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4171 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4171


namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4171 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4171
