import Levine.ChartWalshData.SignedPivot5_3347Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3347

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3347 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3347


namespace Levine.ChartWalshPrice.SignedPivot5_3347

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

end Levine.ChartWalshPrice.SignedPivot5_3347


namespace Levine.ChartWalshPrice.SignedPivot5_3347

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x1df], 8, ![
    ⟨extendPacket1 0x151, extendPacket1 0x241⟩,
    ⟨extendPacket1 0x122, extendPacket1 0x3002⟩,
    ⟨extendPacket1 0x1b4, extendPacket1 0xc08⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x44⟩,
    ⟨extendPacket1 0xb0, extendPacket1 0x2250⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x7420⟩,
    ⟨extendPacket1 0x1c8, extendPacket1 0xa80⟩,
    ⟨extendPacket1 0x140, extendPacket1 0x5700⟩], [
    ⟨16, [
      ⟨extendPacket1 0x26, extendPacket1 0x16, extendPacket1 0x618⟩,
      ⟨extendPacket1 0xa2, extendPacket1 0x22, extendPacket1 0x4422⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x32, extendPacket1 0x4242⟩,
      ⟨extendPacket1 0x84, extendPacket1 0x34, extendPacket1 0x78⟩], [
      ⟨0, 2, extendPacket1 0x3c4⟩,
      ⟨0, 5, extendPacket1 0x3c4⟩,
      ⟨1, 2, extendPacket1 0x528⟩,
      ⟨1, 4, extendPacket1 0x1177⟩,
      ⟨1, 5, extendPacket1 0x528⟩,
      ⟨2, 5, extendPacket1 0x528⟩,
      ⟨4, 5, extendPacket1 0x557f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1c1, extendPacket1 0x19, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x1e, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x47, extendPacket1 0x27, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x12b3⟩,
      ⟨0, 2, extendPacket1 0x57d⟩,
      ⟨0, 3, extendPacket1 0x55⟩,
      ⟨0, 4, extendPacket1 0x55⟩,
      ⟨0, 5, extendPacket1 0x179b⟩,
      ⟨1, 2, extendPacket1 0xda0⟩,
      ⟨1, 3, extendPacket1 0x1177⟩,
      ⟨1, 4, extendPacket1 0x2032⟩,
      ⟨1, 5, extendPacket1 0x251a⟩,
      ⟨1, 6, extendPacket1 0xb19⟩,
      ⟨2, 3, extendPacket1 0x57d⟩,
      ⟨2, 4, extendPacket1 0x57d⟩,
      ⟨2, 5, extendPacket1 0x888⟩,
      ⟨3, 5, extendPacket1 0x140a⟩,
      ⟨4, 5, extendPacket1 0x254f⟩,
      ⟨5, 6, extendPacket1 0xb19⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3347


namespace Levine.ChartWalshPrice.SignedPivot5_3347

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3347 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3347 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3347
