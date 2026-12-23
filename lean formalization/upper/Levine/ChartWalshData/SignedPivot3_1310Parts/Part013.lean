import Levine.ChartWalshData.SignedPivot3_1310Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 7 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 7 0 [0xf], 6, ![
    ⟨extendPacket9 0x19, extendPacket9 0x2a81⟩,
    ⟨extendPacket9 0x2a, extendPacket9 0x18c2⟩,
    ⟨extendPacket9 0x3c, extendPacket9 0x688⟩,
    ⟨extendPacket9 0x40, extendPacket9 0x5004⟩,
    ⟨extendPacket9 0x50, extendPacket9 0x5050⟩,
    ⟨extendPacket9 0x60, extendPacket9 0x5120⟩], [
    ⟨16, [
      ⟨extendPacket9 0xf, extendPacket9 0x7, extendPacket9 0x3048⟩,
      ⟨extendPacket9 0xa, extendPacket9 0x2a, extendPacket9 0x1806⟩,
      ⟨extendPacket9 0x5, extendPacket9 0x2d, extendPacket9 0x2805⟩,
      ⟨extendPacket9 0x3, extendPacket9 0x33, extendPacket9 0x33⟩,
      ⟨extendPacket9 0xc, extendPacket9 0x34, extendPacket9 0x78⟩], [
      ⟨0, 1, extendPacket9 0x38bf⟩,
      ⟨0, 2, extendPacket9 0x8b⟩,
      ⟨0, 3, extendPacket9 0x3037⟩,
      ⟨0, 4, extendPacket9 0xd9⟩,
      ⟨0, 5, extendPacket9 0x30bc⟩,
      ⟨1, 2, extendPacket9 0x18ec⟩,
      ⟨1, 3, extendPacket9 0x1036⟩,
      ⟨1, 4, extendPacket9 0x52⟩,
      ⟨1, 5, extendPacket9 0x1064⟩,
      ⟨2, 3, extendPacket9 0x1036⟩,
      ⟨2, 4, extendPacket9 0xd9⟩,
      ⟨2, 5, extendPacket9 0x10bd⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x2a, extendPacket9 0x2, extendPacket9 0x10c2⟩,
      ⟨extendPacket9 0x9, extendPacket9 0x19, extendPacket9 0x8c4⟩,
      ⟨extendPacket9 0x6, extendPacket9 0x1e, extendPacket9 0x1806⟩], [
      ⟨0, 1, extendPacket9 0x18ec⟩,
      ⟨0, 3, extendPacket9 0x1036⟩,
      ⟨1, 2, extendPacket9 0x803⟩,
      ⟨1, 3, extendPacket9 0x10ef⟩,
      ⟨1, 4, extendPacket9 0x10ef⟩,
      ⟨2, 3, extendPacket9 0x1036⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x25, extendPacket9 0x5, extendPacket9 0x2409⟩,
      ⟨extendPacket9 0x50, extendPacket9 0x10, extendPacket9 0x5050⟩,
      ⟨extendPacket9 0x7a, extendPacket9 0x12, extendPacket9 0x4092⟩,
      ⟨extendPacket9 0x6c, extendPacket9 0x14, extendPacket9 0x4c8⟩,
      ⟨extendPacket9 0x3a, extendPacket9 0x1a, extendPacket9 0x1806⟩,
      ⟨extendPacket9 0x35, extendPacket9 0x1d, extendPacket9 0x2805⟩], [
      ⟨0, 1, extendPacket9 0x1a3c⟩,
      ⟨0, 2, extendPacket9 0x408⟩,
      ⟨0, 3, extendPacket9 0x3037⟩,
      ⟨0, 4, extendPacket9 0x2001⟩,
      ⟨1, 2, extendPacket9 0x1ae5⟩,
      ⟨1, 3, extendPacket9 0x1036⟩,
      ⟨1, 4, extendPacket9 0x4034⟩,
      ⟨2, 3, extendPacket9 0x1036⟩,
      ⟨2, 4, extendPacket9 0x408⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x19, extendPacket9 0x1, extendPacket9 0x2a80⟩,
      ⟨extendPacket9 0x16, extendPacket9 0x6, extendPacket9 0xa0a⟩,
      ⟨extendPacket9 0x73, extendPacket9 0xb, extendPacket9 0x6006⟩,
      ⟨extendPacket9 0x7c, extendPacket9 0xc, extendPacket9 0x408c⟩], [
      ⟨0, 1, extendPacket9 0x2802⟩,
      ⟨0, 2, extendPacket9 0x282⟩,
      ⟨0, 3, extendPacket9 0x60be⟩,
      ⟨1, 2, extendPacket9 0xa0a⟩,
      ⟨1, 3, extendPacket9 0x40bf⟩,
      ⟨2, 3, extendPacket9 0x40bf⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x33, extendPacket9 0x3, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x63, extendPacket9 0x13, extendPacket9 0x2211⟩,
      ⟨extendPacket9 0x75, extendPacket9 0x15, extendPacket9 0x1818⟩,
      ⟨extendPacket9 0x46, extendPacket9 0x16, extendPacket9 0xa0a⟩], [
      ⟨0, 1, extendPacket9 0xa0a⟩,
      ⟨0, 2, extendPacket9 0xa0a⟩,
      ⟨0, 4, extendPacket9 0x2001⟩,
      ⟨1, 2, extendPacket9 0x1a6e⟩,
      ⟨1, 4, extendPacket9 0x1036⟩,
      ⟨2, 4, extendPacket9 0x52⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x6a, extendPacket9 0xa, extendPacket9 0x8c4⟩,
      ⟨extendPacket9 0x65, extendPacket9 0xd, extendPacket9 0x2805⟩,
      ⟨extendPacket9 0x49, extendPacket9 0x11, extendPacket9 0x20c1⟩], [
      ⟨0, 1, extendPacket9 0x18ec⟩,
      ⟨0, 2, extendPacket9 0x2001⟩,
      ⟨0, 3, extendPacket9 0x3037⟩,
      ⟨0, 4, extendPacket9 0x2001⟩,
      ⟨1, 2, extendPacket9 0x1835⟩,
      ⟨1, 3, extendPacket9 0x40ed⟩,
      ⟨1, 4, extendPacket9 0x40ed⟩,
      ⟨2, 3, extendPacket9 0x1036⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet9_ok : packet9.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet9 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block9 : Section.Block 3 1310 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid9 : Section.Scores.paid block9 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310
