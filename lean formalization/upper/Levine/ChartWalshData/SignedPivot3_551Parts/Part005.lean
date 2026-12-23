import Levine.ChartWalshData.SignedPivot3_551Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x330033, 0x440039], 5, ![
    ⟨extendPacket1 0x110034, extendPacket1 0x55417928⟩,
    ⟨extendPacket1 0x80011, extendPacket1 0x7f805541⟩,
    ⟨extendPacket1 0x22002a, extendPacket1 0x672218a2⟩,
    ⟨extendPacket1 0x300030, extendPacket1 0x1500150⟩,
    ⟨extendPacket1 0x740040, extendPacket1 0x6f2c1604⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110011, extendPacket1 0x10002, extendPacket1 0x14411441⟩,
      ⟨extendPacket1 0x8002a, extendPacket1 0x20004, extendPacket1 0x660008a2⟩,
      ⟨extendPacket1 0x12000f, extendPacket1 0xc0007, extendPacket1 0x42420483⟩,
      ⟨extendPacket1 0x30004, extendPacket1 0xd0009, extendPacket1 0x30031860⟩], [
      ⟨0, 1, extendPacket1 0x65401513⟩,
      ⟨0, 2, extendPacket1 0x505708a2⟩,
      ⟨0, 3, extendPacket1 0x55471967⟩,
      ⟨1, 2, extendPacket1 0x22000487⟩,
      ⟨1, 3, extendPacket1 0x27410148⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x190015, extendPacket1 0x3000b, extendPacket1 0xa412121⟩,
      ⟨extendPacket1 0x2a001a, extendPacket1 0x6000c, extendPacket1 0x8a21122⟩,
      ⟨extendPacket1 0x21003f, extendPacket1 0x9000f, extendPacket1 0x44113003⟩,
      ⟨extendPacket1 0x1a0015, extendPacket1 0xe000b, extendPacket1 0x10c20000⟩,
      ⟨extendPacket1 0xb0015, extendPacket1 0xf000b, extendPacket1 0x4b00000⟩,
      ⟨extendPacket1 0x380015, extendPacket1 0xa000b, extendPacket1 0x52800000⟩], [
      ⟨0, 1, extendPacket1 0x4f951116⟩,
      ⟨0, 2, extendPacket1 0x14202022⟩,
      ⟨0, 3, extendPacket1 0x5410000⟩,
      ⟨1, 2, extendPacket1 0x8840133⟩,
      ⟨1, 3, extendPacket1 0x7960000⟩,
      ⟨2, 3, extendPacket1 0x770000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 551 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 551 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 551 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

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

end Levine.ChartWalshPrice.SignedPivot3_551
