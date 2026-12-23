import Levine.ChartWalshData.SignedPivot3_579Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x26, 0x28], 5, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0x2a, extendPacket3 0x18a2⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x2a44⟩,
    ⟨extendPacket3 0x3c, extendPacket3 0x6a8⟩,
    ⟨extendPacket3 0x50, extendPacket3 0x2a50⟩], [
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x2, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x40, extendPacket3 0x4, extendPacket3 0x2244⟩,
      ⟨extendPacket3 0x3c, extendPacket3 0x8, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x16, extendPacket3 0xa, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x50, extendPacket3 0x10, extendPacket3 0x2850⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x15, extendPacket3 0x55⟩], [
      ⟨0, 1, extendPacket3 0x1420⟩,
      ⟨0, 2, extendPacket3 0x121f⟩,
      ⟨0, 3, extendPacket3 0x476⟩,
      ⟨0, 4, extendPacket3 0x121f⟩,
      ⟨1, 2, extendPacket3 0x1260⟩,
      ⟨1, 3, extendPacket3 0x12bf⟩,
      ⟨1, 4, extendPacket3 0x1840⟩,
      ⟨2, 3, extendPacket3 0x263⟩,
      ⟨2, 4, extendPacket3 0x2014⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x51, extendPacket3 0x5, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x6a, extendPacket3 0x6, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x56, extendPacket3 0xe, extendPacket3 0x2442⟩,
      ⟨extendPacket3 0x47, extendPacket3 0xf, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x7a, extendPacket3 0x12, extendPacket3 0x2222⟩], [
      ⟨0, 1, extendPacket3 0x4422⟩,
      ⟨0, 2, extendPacket3 0x21c⟩,
      ⟨0, 3, extendPacket3 0x4422⟩,
      ⟨1, 2, extendPacket3 0x2222⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x55⟩,
      ⟨2, 4, extendPacket3 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x6d, extendPacket3 0xd, extendPacket3 0x2d⟩,
      ⟨extendPacket3 0x6b, extendPacket3 0x13, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x3a, extendPacket3 0x16, extendPacket3 0x10a4⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0x17, extendPacket3 0x4b0⟩,
      ⟨extendPacket3 0x46, extendPacket3 0x1a, extendPacket3 0x140a⟩], [
      ⟨0, 1, extendPacket3 0x8e3⟩,
      ⟨0, 2, extendPacket3 0x1e55⟩,
      ⟨0, 3, extendPacket3 0x145f⟩,
      ⟨0, 4, extendPacket3 0x249⟩,
      ⟨1, 2, extendPacket3 0x55⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x7f⟩,
      ⟨2, 4, extendPacket3 0x55⟩,
      ⟨3, 4, extendPacket3 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x7, extendPacket3 0xb, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x1e, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x3b, extendPacket3 0x3, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0x9, extendPacket3 0x1089⟩], [
      ⟨0, 1, extendPacket3 0x1029⟩,
      ⟨0, 2, extendPacket3 0xc4a⟩,
      ⟨0, 3, extendPacket3 0x423⟩,
      ⟨0, 4, extendPacket3 0x640⟩,
      ⟨1, 2, extendPacket3 0x1840⟩,
      ⟨1, 3, extendPacket3 0x8a⟩,
      ⟨1, 4, extendPacket3 0x1840⟩,
      ⟨2, 4, extendPacket3 0x249⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x17, extendPacket3 0x1f, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x7b, extendPacket3 0x7, extendPacket3 0x606⟩,
      ⟨extendPacket3 0x7c, extendPacket3 0xc, extendPacket3 0xc0c⟩], [
      ⟨0, 1, extendPacket3 0x45c⟩,
      ⟨0, 2, extendPacket3 0x1a5c⟩,
      ⟨0, 3, extendPacket3 0x140a⟩,
      ⟨0, 4, extendPacket3 0x124a⟩,
      ⟨1, 2, extendPacket3 0x1235⟩,
      ⟨1, 3, extendPacket3 0x121f⟩,
      ⟨1, 4, extendPacket3 0x186a⟩,
      ⟨2, 3, extendPacket3 0x236⟩,
      ⟨2, 4, extendPacket3 0x249⟩,
      ⟨3, 4, extendPacket3 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 579 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 579 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 579 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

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

end Levine.ChartWalshPrice.SignedPivot3_579
