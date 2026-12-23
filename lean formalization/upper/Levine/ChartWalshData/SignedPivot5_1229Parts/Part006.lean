import Levine.ChartWalshData.SignedPivot5_1229Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_1229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1229 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1229

namespace Levine.ChartWalshPrice.SignedPivot5_1229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1229 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x173, 0x1b5, 0xe8], 6, ![
    ⟨extendPacket0 0x1d1, extendPacket0 0x4101⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6602⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x544⟩,
    ⟨extendPacket0 0x1a4, extendPacket0 0x6c48⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x1450⟩,
    ⟨extendPacket0 0x128, extendPacket0 0x6ea0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa5, extendPacket0 0xd, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x63, extendPacket0 0x13, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0x64, extendPacket0 0x18, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x25, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x2e, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x653a⟩,
      ⟨0, 2, extendPacket0 0x462⟩,
      ⟨0, 3, extendPacket0 0x971⟩,
      ⟨0, 4, extendPacket0 0x1010⟩,
      ⟨0, 5, extendPacket0 0x408b⟩,
      ⟨1, 2, extendPacket0 0x37b⟩,
      ⟨1, 3, extendPacket0 0x27e⟩,
      ⟨1, 4, extendPacket0 0x1232⟩,
      ⟨1, 5, extendPacket0 0x6283⟩,
      ⟨2, 3, extendPacket0 0x92d⟩,
      ⟨2, 5, extendPacket0 0x5c⟩,
      ⟨3, 4, extendPacket0 0x1838⟩,
      ⟨3, 5, extendPacket0 0x2de⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d6, extendPacket0 0xa, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x7, extendPacket0 0xb, extendPacket0 0x4b4b⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x11, extendPacket0 0x4141⟩], [
      ⟨0, 1, extendPacket0 0x327⟩,
      ⟨0, 3, extendPacket0 0x92d⟩,
      ⟨0, 4, extendPacket0 0x105⟩,
      ⟨1, 3, extendPacket0 0x4415⟩,
      ⟨1, 4, extendPacket0 0x4449⟩,
      ⟨2, 3, extendPacket0 0x462⟩,
      ⟨2, 4, extendPacket0 0x462⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1229

namespace Levine.ChartWalshPrice.SignedPivot5_1229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1229 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1229 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1229
