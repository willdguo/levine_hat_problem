import Levine.ChartWalshData.SignedPivot5_1682Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_1682

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1682 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1682

namespace Levine.ChartWalshPrice.SignedPivot5_1682

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1682 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xe1, 0x56, 0xfa], 6, ![
    ⟨extendPacket0 0x112, extendPacket0 0x5e42⟩,
    ⟨extendPacket0 0x78, extendPacket0 0x7ec4⟩,
    ⟨extendPacket0 0x51, extendPacket0 0x5441⟩,
    ⟨extendPacket0 0xc4, extendPacket0 0x7f48⟩,
    ⟨extendPacket0 0x1a0, extendPacket0 0x3e50⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x3820⟩], [
    ⟨16, [
      ⟨extendPacket0 0x51, extendPacket0 0x4, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x21, extendPacket0 0x2442⟩,
      ⟨extendPacket0 0x6a, extendPacket0 0x23, extendPacket0 0x10a4⟩,
      ⟨extendPacket0 0x1ed, extendPacket0 0x2e, extendPacket0 0x210c⟩,
      ⟨extendPacket0 0x1e3, extendPacket0 0x35, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x1c, extendPacket0 0x3a, extendPacket0 0x198⟩], [
      ⟨0, 1, extendPacket0 0x1885⟩,
      ⟨0, 2, extendPacket0 0x1e5f⟩,
      ⟨0, 4, extendPacket0 0x83e⟩,
      ⟨0, 5, extendPacket0 0x341c⟩,
      ⟨1, 2, extendPacket0 0x203c⟩,
      ⟨1, 3, extendPacket0 0x20e7⟩,
      ⟨1, 4, extendPacket0 0xdb⟩,
      ⟨1, 5, extendPacket0 0x861⟩,
      ⟨2, 3, extendPacket0 0x108⟩,
      ⟨2, 4, extendPacket0 0x4211⟩,
      ⟨2, 5, extendPacket0 0x861⟩,
      ⟨3, 4, extendPacket0 0x4158⟩,
      ⟨4, 5, extendPacket0 0x861⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x29, extendPacket0 0x6, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x1b, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x1d, extendPacket0 0xa0a⟩], [
      ⟨0, 1, extendPacket0 0xafb⟩,
      ⟨0, 2, extendPacket0 0x21e⟩,
      ⟨0, 3, extendPacket0 0xa20⟩,
      ⟨0, 4, extendPacket0 0x6a4c⟩,
      ⟨1, 2, extendPacket0 0x20b8⟩,
      ⟨1, 3, extendPacket0 0x20b8⟩,
      ⟨1, 4, extendPacket0 0x60e8⟩,
      ⟨2, 3, extendPacket0 0x21e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1682

namespace Levine.ChartWalshPrice.SignedPivot5_1682

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1682 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1682 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1682
