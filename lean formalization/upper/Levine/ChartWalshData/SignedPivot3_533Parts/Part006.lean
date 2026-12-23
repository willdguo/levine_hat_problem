import Levine.ChartWalshData.SignedPivot3_533Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_533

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

end Levine.ChartWalshPrice.SignedPivot3_533


namespace Levine.ChartWalshPrice.SignedPivot3_533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x65006500260023, 0x2b002b0068006d], 5, ![
    ⟨extendPacket2 0x59005900110021, extendPacket2 0x26e126e155415411⟩,
    ⟨extendPacket2 0x62006200620044, extendPacket2 0x6b026b026b027458⟩,
    ⟨extendPacket2 0x68006800100010, extendPacket2 0x72e472e400140014⟩,
    ⟨extendPacket2 0x3c003c00740062, extendPacket2 0x6a806a875086b02⟩,
    ⟨extendPacket2 0x78007800480048, extendPacket2 0x72f072f073a073a0⟩], [
    ⟨8, [
      ⟨extendPacket2 0xa000a00110021, extendPacket2 0x6000600010001, extendPacket2 0x66006655004411⟩,
      ⟨extendPacket2 0x3c003c00730017, extendPacket2 0x800080003000f, extendPacket2 0x2a802a83003004b⟩,
      ⟨extendPacket2 0x7000700480044, extendPacket2 0xb000b00100002, extendPacket2 0x4b004b61805050⟩,
      ⟨extendPacket2 0x3b003b003b0026, extendPacket2 0x300030013000a, extendPacket2 0x48304830483140a⟩,
      ⟨extendPacket2 0x36003600110021, extendPacket2 0xe000e00010001, extendPacket2 0x606060600000000⟩], [
      ⟨0, 1, extendPacket2 0x429442943628645d⟩,
      ⟨0, 2, extendPacket2 0x4668466800000409⟩,
      ⟨0, 3, extendPacket2 0x4a904a900003417⟩,
      ⟨0, 4, extendPacket2 0x478b0000⟩,
      ⟨1, 2, extendPacket2 0x246b⟩,
      ⟨1, 3, extendPacket2 0x3d003d00000055⟩,
      ⟨1, 4, extendPacket2 0x208a0000⟩,
      ⟨2, 3, extendPacket2 0x5500550000202a⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xd000d00160007, extendPacket2 0xd000d000a000b, extendPacket2 0x12211221140a0303⟩,
      ⟨extendPacket2 0x1a001a002b0043, extendPacket2 0x12001200170009, extendPacket2 0x1122112204830303⟩,
      ⟨extendPacket2 0x430043002d0007, extendPacket2 0x1300130019000b, extendPacket2 0x303030310890000⟩], [
      ⟨0, 1, extendPacket2 0x430b430b120b6001⟩,
      ⟨0, 2, extendPacket2 0x4209420904090000⟩,
      ⟨0, 3, extendPacket2 0x27702770409601c⟩,
      ⟨0, 4, extendPacket2 0x120b120b16020000⟩,
      ⟨1, 2, extendPacket2 0x10291029012b0000⟩,
      ⟨1, 3, extendPacket2 0x12b4336⟩,
      ⟨1, 4, extendPacket2 0x18b0000⟩,
      ⟨2, 3, extendPacket2 0x1041104100000000⟩,
      ⟨2, 4, extendPacket2 0x10291029018b0000⟩,
      ⟨3, 4, extendPacket2 0x18b0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_533


namespace Levine.ChartWalshPrice.SignedPivot3_533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 533 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 533 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_533


namespace Levine.ChartWalshPrice.SignedPivot3_533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 533 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_533
