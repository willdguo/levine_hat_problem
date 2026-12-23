import Levine.ChartWalshData.SignedPivot3_523Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 7 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 7 0 [0x4e], 6, ![
    ⟨extendPacket10 0x11, extendPacket10 0x5541⟩,
    ⟨extendPacket10 0x62, extendPacket10 0x6142⟩,
    ⟨extendPacket10 0x74, extendPacket10 0x7f48⟩,
    ⟨extendPacket10 0x20, extendPacket10 0x144⟩,
    ⟨extendPacket10 0x30, extendPacket10 0x150⟩,
    ⟨extendPacket10 0x48, extendPacket10 0x79e0⟩], [
    ⟨16, [
      ⟨extendPacket10 0x73, extendPacket10 0x3, extendPacket10 0x3003⟩,
      ⟨extendPacket10 0x16, extendPacket10 0x6, extendPacket10 0x140a⟩,
      ⟨extendPacket10 0x7, extendPacket10 0x7, extendPacket10 0x4848⟩,
      ⟨extendPacket10 0x42, extendPacket10 0xa, extendPacket10 0x6006⟩,
      ⟨extendPacket10 0x2a, extendPacket10 0x22, extendPacket10 0x8a2⟩,
      ⟨extendPacket10 0xa, extendPacket10 0x2a, extendPacket10 0x66⟩,
      ⟨extendPacket10 0x1b, extendPacket10 0x2b, extendPacket10 0x483⟩], [
      ⟨0, 2, extendPacket10 0x745e⟩,
      ⟨0, 3, extendPacket10 0x402b⟩,
      ⟨0, 5, extendPacket10 0xc81⟩,
      ⟨1, 2, extendPacket10 0x857⟩,
      ⟨1, 3, extendPacket10 0x202a⟩,
      ⟨1, 5, extendPacket10 0x857⟩,
      ⟨2, 3, extendPacket10 0xc21⟩,
      ⟨2, 5, extendPacket10 0x857⟩,
      ⟨3, 5, extendPacket10 0x8f7⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x6, extendPacket10 0x1e, extendPacket10 0x1e00⟩,
      ⟨extendPacket10 0x17, extendPacket10 0x1f, extendPacket10 0x4803⟩,
      ⟨extendPacket10 0x3c, extendPacket10 0x24, extendPacket10 0x2a8⟩,
      ⟨extendPacket10 0xd, extendPacket10 0x2d, extendPacket10 0x5028⟩,
      ⟨extendPacket10 0xb, extendPacket10 0x33, extendPacket10 0x483⟩], [
      ⟨0, 1, extendPacket10 0x7028⟩,
      ⟨0, 2, extendPacket10 0x2c0b⟩,
      ⟨0, 3, extendPacket10 0x402b⟩,
      ⟨0, 4, extendPacket10 0x5002⟩,
      ⟨0, 5, extendPacket10 0x54ab⟩,
      ⟨1, 2, extendPacket10 0x277⟩,
      ⟨1, 3, extendPacket10 0x402b⟩,
      ⟨1, 5, extendPacket10 0xdf⟩,
      ⟨2, 3, extendPacket10 0xe29⟩,
      ⟨2, 4, extendPacket10 0xa20⟩,
      ⟨2, 5, extendPacket10 0x2d7⟩,
      ⟨3, 5, extendPacket10 0x828⟩,
      ⟨4, 5, extendPacket10 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x11, extendPacket10 0x1, extendPacket10 0x1441⟩,
      ⟨extendPacket10 0x31, extendPacket10 0x9, extendPacket10 0x5005⟩,
      ⟨extendPacket10 0x21, extendPacket10 0x11, extendPacket10 0x4411⟩,
      ⟨extendPacket10 0x1, extendPacket10 0x19, extendPacket10 0x55⟩], [
      ⟨0, 3, extendPacket10 0x5002⟩,
      ⟨0, 4, extendPacket10 0x4422⟩,
      ⟨3, 4, extendPacket10 0x7f⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x53, extendPacket10 0xb, extendPacket10 0x1441⟩,
      ⟨extendPacket10 0x36, extendPacket10 0xe, extendPacket10 0x606⟩,
      ⟨extendPacket10 0x55, extendPacket10 0x15, extendPacket10 0xa41⟩,
      ⟨extendPacket10 0x26, extendPacket10 0x16, extendPacket10 0x1212⟩,
      ⟨extendPacket10 0x75, extendPacket10 0x1d, extendPacket10 0xa14⟩], [
      ⟨0, 1, extendPacket10 0x2055⟩,
      ⟨0, 2, extendPacket10 0x3475⟩,
      ⟨0, 3, extendPacket10 0x145f⟩,
      ⟨0, 4, extendPacket10 0x145f⟩,
      ⟨1, 3, extendPacket10 0x7f⟩,
      ⟨1, 4, extendPacket10 0x7f⟩,
      ⟨2, 3, extendPacket10 0xc21⟩,
      ⟨2, 4, extendPacket10 0x601⟩,
      ⟨3, 4, extendPacket10 0x7f⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x1c, extendPacket10 0x2c, extendPacket10 0x1e0⟩,
      ⟨extendPacket10 0x1a, extendPacket10 0x32, extendPacket10 0x1980⟩,
      ⟨extendPacket10 0xc, extendPacket10 0x34, extendPacket10 0x660⟩,
      ⟨extendPacket10 0x74, extendPacket10 0x4, extendPacket10 0x1e00⟩], [
      ⟨0, 1, extendPacket10 0x313c⟩,
      ⟨0, 2, extendPacket10 0x3914⟩,
      ⟨0, 3, extendPacket10 0x140⟩,
      ⟨0, 4, extendPacket10 0x1560⟩,
      ⟨0, 5, extendPacket10 0x1c08⟩,
      ⟨1, 5, extendPacket10 0x888⟩,
      ⟨2, 4, extendPacket10 0xa20⟩,
      ⟨2, 5, extendPacket10 0xa80⟩,
      ⟨3, 5, extendPacket10 0xa0⟩,
      ⟨4, 5, extendPacket10 0xa0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet10_ok : packet10.valid 3 523 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 523 ledger0.rates packet10 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block10 : Section.Block 3 523 := ⟨ledger0, packet10, ⟨packet10_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid10 : Section.Scores.paid block10 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523
