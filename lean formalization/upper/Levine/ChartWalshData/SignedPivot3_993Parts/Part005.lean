import Levine.ChartWalshData.SignedPivot3_993Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x43001100110031, 0x34007400320034], 5, ![
    ⟨extendPacket1 0x41006200040042, extendPacket1 0x4d317b4278787e02⟩,
    ⟨extendPacket1 0x8000800080008, extendPacket1 0x7f807f807f807f80⟩,
    ⟨extendPacket1 0x30003100310065, extendPacket1 0x554500150013009⟩,
    ⟨extendPacket1 0x24002400620040, extendPacket1 0x7d387d387b421864⟩,
    ⟨extendPacket1 0x42006000400070, extendPacket1 0x7e021d2418641d30⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8001500040002, extendPacket1 0x2000c00010009, extendPacket1 0x7f80090900780066⟩,
      ⟨extendPacket1 0x30001d000c000a, extendPacket1 0x4000e0003000b, extendPacket1 0x550108903300066⟩,
      ⟨extendPacket1 0x2c000a00170002, extendPacket1 0xa0013001d0009, extendPacket1 0x2a8198003480000⟩,
      ⟨extendPacket1 0x14001500040002, extendPacket1 0xc000c00010009, extendPacket1 0x4848000000000000⟩,
      ⟨extendPacket1 0x3001500040002, extendPacket1 0x11000c00010009, extendPacket1 0x3030000000000000⟩], [
      ⟨0, 1, extendPacket1 0x7d361c8d09140906⟩,
      ⟨0, 2, extendPacket1 0x4d020900004e0000⟩,
      ⟨0, 3, extendPacket1 0x48341f8101cc0a20⟩,
      ⟨0, 4, extendPacket1 0x341801284a01a4⟩,
      ⟨1, 2, extendPacket1 0x108f03000000⟩,
      ⟨1, 3, extendPacket1 0x29f02ae03000a64⟩,
      ⟨1, 4, extendPacket1 0x300001a22b280000⟩,
      ⟨2, 3, extendPacket1 0x59000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1c000800080008, extendPacket1 0xe000200020002, extendPacket1 0x4c8660033002d00⟩,
      ⟨extendPacket1 0xb000200130015, extendPacket1 0x130011001c0014, extendPacket1 0x483660033002d00⟩,
      ⟨extendPacket1 0x1f000800080008, extendPacket1 0x1f000200020002, extendPacket1 0x4b000000000000⟩], [
      ⟨0, 1, extendPacket1 0x282630d30052411⟩,
      ⟨0, 2, extendPacket1 0x4cb000020a63604⟩,
      ⟨0, 3, extendPacket1 0x48f04a030053a00⟩,
      ⟨0, 4, extendPacket1 0x780632160012e05⟩,
      ⟨1, 2, extendPacket1 0x282000003000312⟩,
      ⟨1, 3, extendPacket1 0x282000003000a20⟩,
      ⟨1, 4, extendPacket1 0x18d050203000326⟩,
      ⟨2, 3, extendPacket1 0x3882⟩,
      ⟨2, 4, extendPacket1 0x2db000050280000⟩,
      ⟨3, 4, extendPacket1 0x29f000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 993 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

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

end Levine.ChartWalshPrice.SignedPivot3_993
