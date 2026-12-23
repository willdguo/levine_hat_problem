import Levine.ChartWalshData.SignedPivot4_1302Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1302 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302


namespace Levine.ChartWalshPrice.SignedPivot4_1302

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

end Levine.ChartWalshPrice.SignedPivot4_1302


namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x6c], 7, ![
    ⟨extendPacket1 0x39, extendPacket1 0x2a81⟩,
    ⟨extendPacket1 0x72, extendPacket1 0x6002⟩,
    ⟨extendPacket1 0xec, extendPacket1 0x2088⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x2110⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x58a0⟩,
    ⟨extendPacket1 0xa8, extendPacket1 0x5ec0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x39, extendPacket1 0x1, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x83, extendPacket1 0x23, extendPacket1 0x1221⟩,
      ⟨extendPacket1 0x24, extendPacket1 0x24, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x25, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x241⟩,
      ⟨0, 2, extendPacket1 0x201b⟩,
      ⟨0, 5, extendPacket1 0xa20⟩,
      ⟨1, 5, extendPacket1 0x1060⟩,
      ⟨2, 5, extendPacket1 0x38f3⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x29, extendPacket1 0x9, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x16, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x17, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x3, extendPacket1 0x33, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x4a42⟩,
      ⟨0, 2, extendPacket1 0x201b⟩,
      ⟨0, 3, extendPacket1 0x2ad2⟩,
      ⟨0, 4, extendPacket1 0xa20⟩,
      ⟨0, 5, extendPacket1 0x62d1⟩,
      ⟨1, 2, extendPacket1 0x20f2⟩,
      ⟨1, 5, extendPacket1 0x201b⟩,
      ⟨2, 4, extendPacket1 0x21e2⟩,
      ⟨2, 5, extendPacket1 0x2893⟩,
      ⟨4, 5, extendPacket1 0x210b⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xa7, extendPacket1 0x7, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0xaa, extendPacket1 0x2a, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x2d, extendPacket1 0x2a8⟩], [
      ⟨0, 1, extendPacket1 0x225a⟩,
      ⟨0, 2, extendPacket1 0x20f2⟩,
      ⟨0, 3, extendPacket1 0x2ad2⟩,
      ⟨0, 5, extendPacket1 0xa20⟩,
      ⟨1, 2, extendPacket1 0x201b⟩,
      ⟨1, 3, extendPacket1 0x201b⟩,
      ⟨1, 5, extendPacket1 0x20f2⟩,
      ⟨2, 3, extendPacket1 0xe9⟩,
      ⟨2, 5, extendPacket1 0x287a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302


namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1302 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1302 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302
