import Levine.ChartWalshData.SignedPivot4_5599Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x6], 7, ![
    ⟨extendPacket2 0xf1, extendPacket2 0x41⟩,
    ⟨extendPacket2 0x56, extendPacket2 0xa0a⟩,
    ⟨extendPacket2 0xe8, extendPacket2 0x2a80⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x4064⟩,
    ⟨extendPacket2 0x90, extendPacket2 0x4070⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x1400⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x4100⟩], [
    ⟨16, [
      ⟨extendPacket2 0x9, extendPacket2 0x1d, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x43, extendPacket2 0x303⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x5e, extendPacket2 0x186⟩], [
      ⟨0, 1, extendPacket2 0x2d7⟩,
      ⟨0, 2, extendPacket2 0x2d7⟩,
      ⟨0, 3, extendPacket2 0x4175⟩,
      ⟨0, 4, extendPacket2 0x61⟩,
      ⟨0, 6, extendPacket2 0x4141⟩,
      ⟨1, 2, extendPacket2 0x282⟩,
      ⟨1, 3, extendPacket2 0x2d7⟩,
      ⟨1, 4, extendPacket2 0x282⟩,
      ⟨2, 3, extendPacket2 0x4141⟩,
      ⟨2, 6, extendPacket2 0x4396⟩,
      ⟨3, 4, extendPacket2 0x4141⟩,
      ⟨3, 6, extendPacket2 0x4175⟩,
      ⟨4, 6, extendPacket2 0x4120⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x49, extendPacket2 0x3d, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x5b, extendPacket2 0x303⟩,
      ⟨extendPacket2 0xff, extendPacket2 0x5f, extendPacket2 0x186⟩], [
      ⟨0, 1, extendPacket2 0x55⟩,
      ⟨0, 2, extendPacket2 0x55⟩,
      ⟨0, 5, extendPacket2 0x55⟩,
      ⟨0, 6, extendPacket2 0x55⟩,
      ⟨1, 2, extendPacket2 0x282⟩,
      ⟨1, 3, extendPacket2 0x55⟩,
      ⟨2, 3, extendPacket2 0x4141⟩,
      ⟨2, 5, extendPacket2 0x282⟩,
      ⟨2, 6, extendPacket2 0x4396⟩,
      ⟨3, 5, extendPacket2 0x55⟩,
      ⟨3, 6, extendPacket2 0x55⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5599 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5599 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5599 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599
