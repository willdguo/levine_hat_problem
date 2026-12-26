import Levine.ChartWalshData.SignedPivot5_2234Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2234 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2234 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2234 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 9 1 [0x3300e3], 3, ![
    ⟨extendPacket1 0x30003, extendPacket1 0x33333333⟩,
    ⟨extendPacket1 0x80021, extendPacket1 0x7f805505⟩,
    ⟨extendPacket1 0x110041, extendPacket1 0x55515475⟩], [
    ⟨16, [
      ⟨extendPacket1 0xb0003, extendPacket1 0x30001, extendPacket1 0x48033003⟩,
      ⟨extendPacket1 0x110041, extendPacket1 0x40004, extendPacket1 0x50501441⟩,
      ⟨extendPacket1 0x190042, extendPacket1 0x60005, extendPacket1 0x8912442⟩,
      ⟨extendPacket1 0x1a0003, extendPacket1 0x70001, extendPacket1 0x10c20000⟩], [
      ⟨0, 1, extendPacket1 0x1cd004d1⟩,
      ⟨0, 2, extendPacket1 0x4ccf3942⟩,
      ⟨1, 2, extendPacket1 0x484c0319⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2234 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2234 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2234 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234
