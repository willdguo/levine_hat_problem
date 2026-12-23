import Levine.ChartWalshData.SignedPivot4_2285Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2285

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2285 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2285


namespace Levine.ChartWalshPrice.SignedPivot4_2285

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2285 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0xe], 6, ![
    ⟨extendPacket0 0xaa, extendPacket0 0x2782⟩,
    ⟨extendPacket0 0x6c, extendPacket0 0x698⟩,
    ⟨extendPacket0 0xf1, extendPacket0 0x6a01⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x3f04⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x3e20⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x3f40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x6a, extendPacket0 0x9, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x6, extendPacket0 0xb, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x11, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0x1a, extendPacket0 0x198⟩], [
      ⟨0, 1, extendPacket0 0x229a⟩,
      ⟨0, 2, extendPacket0 0xa80⟩,
      ⟨0, 3, extendPacket0 0x9a9⟩,
      ⟨1, 2, extendPacket0 0x2282⟩,
      ⟨1, 3, extendPacket0 0x146⟩,
      ⟨1, 4, extendPacket0 0x18⟩,
      ⟨2, 3, extendPacket0 0xa0a⟩,
      ⟨2, 4, extendPacket0 0xa0a⟩,
      ⟨3, 4, extendPacket0 0x120b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x37, extendPacket0 0x7, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x31, extendPacket0 0xc, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x16, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x1d, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x8a⟩,
      ⟨0, 2, extendPacket0 0x4001⟩,
      ⟨0, 3, extendPacket0 0x3a3⟩,
      ⟨0, 4, extendPacket0 0x68b⟩,
      ⟨1, 2, extendPacket0 0x4001⟩,
      ⟨1, 3, extendPacket0 0x1122⟩,
      ⟨1, 4, extendPacket0 0x8a⟩,
      ⟨2, 3, extendPacket0 0x4001⟩,
      ⟨3, 4, extendPacket0 0x120b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2285


namespace Levine.ChartWalshPrice.SignedPivot4_2285

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2285 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2285 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2285


namespace Levine.ChartWalshPrice.SignedPivot4_2285

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2285 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2285
