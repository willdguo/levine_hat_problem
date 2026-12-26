import Levine.ChartWalshData.SignedPivot5_2524Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 2524 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2524 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 2524 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 9 2 [0xe9016801e500b5], 3, ![
    ⟨extendPacket4 0x2000100020002, extendPacket4 0x6666555566666666⟩,
    ⟨extendPacket4 0x4000200050005, extendPacket4 0x787866662d2d2d2d⟩,
    ⟨extendPacket4 0x9000400080008, extendPacket4 0x2ad578787f807f80⟩], [
    ⟨16, [
      ⟨extendPacket4 0x9000200080008, extendPacket4 0x4000200040004, extendPacket4 0x2a80660078007800⟩,
      ⟨extendPacket4 0xb0003000a000a, extendPacket4 0x5000300050005, extendPacket4 0x4803330008a21806⟩,
      ⟨extendPacket4 0xd0004000d000d, extendPacket4 0x6000400060006, extendPacket4 0x420978005028408c⟩,
      ⟨extendPacket4 0xf0005000f000f, extendPacket4 0x7000500070007, extendPacket4 0x208a2d00208a208a⟩], [
      ⟨0, 1, extendPacket4 0x489b57d07faa6f1e⟩,
      ⟨0, 2, extendPacket4 0x21b959c00528159c⟩,
      ⟨1, 2, extendPacket4 0x23a3055016f00644⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2000600050005, extendPacket4 0x1000600020002, extendPacket4 0x66000a0a09090909⟩,
      ⟨extendPacket4 0x4000700070007, extendPacket4 0x2000700030003, extendPacket4 0x60180a0a09090909⟩,
      ⟨extendPacket4 0x6000600050005, extendPacket4 0x3000600020002, extendPacket4 0x618000000000000⟩], [
      ⟨0, 1, extendPacket4 0x65c9621a5c095c09⟩,
      ⟨0, 2, extendPacket4 0x786c0a05280528⟩,
      ⟨1, 2, extendPacket4 0x262449144704470⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 2524 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2524 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 2524 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524
