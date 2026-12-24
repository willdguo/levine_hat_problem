import Levine.ChartWalshData.SignedPivot4_907Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_907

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

end Levine.ChartWalshPrice.SignedPivot4_907


namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x730071, 0xcc00cc], 6, ![
    ⟨extendPacket1 0x7900ba, extendPacket1 0x29913c92⟩,
    ⟨extendPacket1 0xec00ec, extendPacket1 0x21982198⟩,
    ⟨extendPacket1 0xf20079, extendPacket1 0x40022991⟩,
    ⟨extendPacket1 0x580058, extendPacket1 0x7c947c94⟩,
    ⟨extendPacket1 0x680068, extendPacket1 0x7cc07cc0⟩,
    ⟨extendPacket1 0x880088, extendPacket1 0x5aa05aa0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x210021, extendPacket1 0x9000c, extendPacket1 0x55005005⟩,
      ⟨extendPacket1 0x110011, extendPacket1 0x110014, extendPacket1 0x11115050⟩,
      ⟨extendPacket1 0xfd00f3, extendPacket1 0x13001d, extendPacket1 0x24090055⟩,
      ⟨extendPacket1 0xf10021, extendPacket1 0x21000c, extendPacket1 0x22110000⟩,
      ⟨extendPacket1 0x1d0021, extendPacket1 0x23000c, extendPacket1 0x42090000⟩], [
      ⟨0, 1, extendPacket1 0x20a005a0⟩,
      ⟨0, 2, extendPacket1 0x109⟩,
      ⟨0, 3, extendPacket1 0x5a0501d⟩,
      ⟨0, 4, extendPacket1 0x250050ed⟩,
      ⟨0, 5, extendPacket1 0x20500000⟩,
      ⟨1, 3, extendPacket1 0x44220000⟩,
      ⟨1, 4, extendPacket1 0x1d04b6⟩,
      ⟨1, 5, extendPacket1 0x2cd0000⟩,
      ⟨2, 4, extendPacket1 0x1f⟩,
      ⟨3, 4, extendPacket1 0x14204064⟩,
      ⟨3, 5, extendPacket1 0x408b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf002f, extendPacket1 0x170007, extendPacket1 0x3003208a⟩,
      ⟨extendPacket1 0x3000e, extendPacket1 0x25000b, extendPacket1 0x3003208a⟩], [
      ⟨0, 1, extendPacket1 0x28350981⟩,
      ⟨0, 2, extendPacket1 0x21b6⟩,
      ⟨0, 3, extendPacket1 0x55060db⟩,
      ⟨0, 4, extendPacket1 0x24094094⟩,
      ⟨0, 5, extendPacket1 0x204d0000⟩,
      ⟨1, 2, extendPacket1 0x40660878⟩,
      ⟨1, 3, extendPacket1 0x59730459⟩,
      ⟨1, 4, extendPacket1 0x4b6⟩,
      ⟨2, 4, extendPacket1 0x408b0000⟩,
      ⟨2, 5, extendPacket1 0x408b0000⟩,
      ⟨3, 4, extendPacket1 0x50020000⟩,
      ⟨3, 5, extendPacket1 0x50020000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_907


namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 907 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 907 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_907


namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 907 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_907
