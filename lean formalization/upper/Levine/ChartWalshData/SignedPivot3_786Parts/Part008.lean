import Levine.ChartWalshData.SignedPivot3_786Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x63], 6, ![
    ⟨extendPacket4 0x21, extendPacket4 0x5431⟩,
    ⟨extendPacket4 0x4, extendPacket4 0x7878⟩,
    ⟨extendPacket4 0x68, extendPacket4 0x1480⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x42, extendPacket4 0xc02⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x14, extendPacket4 0xa, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x67, extendPacket4 0x13, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x15, extendPacket4 0x33⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x26, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x2c, extendPacket4 0x6180⟩], [
      ⟨0, 1, extendPacket4 0x487f⟩,
      ⟨0, 2, extendPacket4 0x413d⟩,
      ⟨0, 3, extendPacket4 0x4aa⟩,
      ⟨0, 4, extendPacket4 0x34⟩,
      ⟨0, 5, extendPacket4 0x481e⟩,
      ⟨1, 2, extendPacket4 0x2c9c⟩,
      ⟨1, 3, extendPacket4 0x942⟩,
      ⟨1, 4, extendPacket4 0x4cb⟩,
      ⟨1, 5, extendPacket4 0x2108⟩,
      ⟨2, 3, extendPacket4 0x483⟩,
      ⟨2, 4, extendPacket4 0x90a⟩,
      ⟨3, 5, extendPacket4 0x90a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4, extendPacket4 0x2, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x7800⟩], [
      ⟨0, 1, extendPacket4 0x4c80⟩,
      ⟨0, 2, extendPacket4 0x4114⟩,
      ⟨0, 5, extendPacket4 0x588a⟩,
      ⟨1, 2, extendPacket4 0x3c15⟩,
      ⟨1, 5, extendPacket4 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0x17, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x31, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x4803⟩,
      ⟨0, 2, extendPacket4 0x1d⟩,
      ⟨0, 5, extendPacket4 0x5c09⟩,
      ⟨1, 2, extendPacket4 0x3c15⟩,
      ⟨1, 4, extendPacket4 0x483⟩,
      ⟨1, 5, extendPacket4 0x6001⟩,
      ⟨2, 4, extendPacket4 0x90a⟩,
      ⟨4, 5, extendPacket4 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1f, extendPacket4 0x1f, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x39, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x4803⟩,
      ⟨0, 2, extendPacket4 0x1d⟩,
      ⟨0, 5, extendPacket4 0x5c09⟩,
      ⟨1, 2, extendPacket4 0x3c15⟩,
      ⟨1, 4, extendPacket4 0x483⟩,
      ⟨1, 5, extendPacket4 0x6001⟩,
      ⟨2, 4, extendPacket4 0x90a⟩,
      ⟨4, 5, extendPacket4 0x483⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 786 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 786 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786
