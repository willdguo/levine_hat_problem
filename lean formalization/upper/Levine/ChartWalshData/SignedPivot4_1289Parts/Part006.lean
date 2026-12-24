import Levine.ChartWalshData.SignedPivot4_1289Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1289 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1289 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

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

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x51, 0x74], 6, ![
    ⟨extendPacket2 0x52, extendPacket2 0x6042⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x24, extendPacket2 0x7828⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x624⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x7810⟩], [
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x2, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x15, extendPacket2 0xc, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0xe, extendPacket2 0x1089⟩], [
      ⟨1, 2, extendPacket2 0x181⟩,
      ⟨1, 3, extendPacket2 0x898⟩,
      ⟨2, 3, extendPacket2 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2, extendPacket2 0x11, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x26, extendPacket2 0x19, extendPacket2 0x606⟩], [
      ⟨0, 1, extendPacket2 0x6918⟩,
      ⟨0, 2, extendPacket2 0x6180⟩,
      ⟨0, 3, extendPacket2 0x2802⟩,
      ⟨1, 2, extendPacket2 0x7800⟩,
      ⟨1, 3, extendPacket2 0x3507⟩,
      ⟨2, 3, extendPacket2 0x1980⟩,
      ⟨3, 4, extendPacket2 0x284⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa, extendPacket2 0x13, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x1b, extendPacket2 0x186⟩], [
      ⟨0, 1, extendPacket2 0x6918⟩,
      ⟨0, 2, extendPacket2 0x6180⟩,
      ⟨0, 3, extendPacket2 0x2802⟩,
      ⟨1, 2, extendPacket2 0x7800⟩,
      ⟨1, 3, extendPacket2 0x3287⟩,
      ⟨2, 3, extendPacket2 0x1980⟩,
      ⟨3, 4, extendPacket2 0x284⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x17, extendPacket2 0x1d, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x1f, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x42⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0x1118⟩,
      ⟨2, 3, extendPacket2 0x1980⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
