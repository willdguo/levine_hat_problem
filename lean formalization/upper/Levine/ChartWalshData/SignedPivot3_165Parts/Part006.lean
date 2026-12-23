import Levine.ChartWalshData.SignedPivot3_165Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x17, 0x59], 5, ![
    ⟨extendPacket2 0x52, extendPacket2 0x6a42⟩,
    ⟨extendPacket2 0x31, extendPacket2 0x5401⟩,
    ⟨extendPacket2 0x74, extendPacket2 0x750c⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x150⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x73a0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x11, extendPacket2 0xa, extendPacket2 0x1111⟩,
      ⟨extendPacket2 0x6, extendPacket2 0xd, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x11, extendPacket2 0x1122⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x16, extendPacket2 0x2d⟩], [
      ⟨0, 1, extendPacket2 0x3454⟩,
      ⟨0, 2, extendPacket2 0x442e⟩,
      ⟨0, 3, extendPacket2 0x4113⟩,
      ⟨0, 4, extendPacket2 0x4027⟩,
      ⟨1, 2, extendPacket2 0x600d⟩,
      ⟨1, 3, extendPacket2 0x5455⟩,
      ⟨1, 4, extendPacket2 0x5533⟩,
      ⟨2, 3, extendPacket2 0x53d⟩,
      ⟨2, 4, extendPacket2 0x53d⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x45, extendPacket2 0x6, extendPacket2 0x210c⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x7, extendPacket2 0x348⟩,
      ⟨extendPacket2 0x63, extendPacket2 0x3, extendPacket2 0x2442⟩,
      ⟨extendPacket2 0x26, extendPacket2 0x5, extendPacket2 0x606⟩], [
      ⟨0, 1, extendPacket2 0x6626⟩,
      ⟨0, 2, extendPacket2 0x656e⟩,
      ⟨1, 2, extendPacket2 0x6404⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165


namespace Levine.ChartWalshPrice.SignedPivot3_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 165 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165


namespace Levine.ChartWalshPrice.SignedPivot3_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 165 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165


namespace Levine.ChartWalshPrice.SignedPivot3_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165
