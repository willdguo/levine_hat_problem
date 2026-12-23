import Levine.ChartWalshData.SignedPivot3_514Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 514 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 7 3 [0x360036003600360031003400030032, 0x38003800380038000e003a00340024], 5, ![
    ⟨extendPacket0 0x31003100310031003a003100430035, extendPacket0 0x540154015401540118b2540159332c79⟩,
    ⟨extendPacket0 0x1a001a001a001a004c003a00480048, extendPacket0 0x19f219f219f219f26df818b215801580⟩,
    ⟨extendPacket0 0x300030003000300011003000300052, extendPacket0 0x1540154015401545541015401540c72⟩,
    ⟨extendPacket0 0x6c006c006c006c0030006c00240034, extendPacket0 0x6cb86cb86cb86cb801546cb87938792c⟩,
    ⟨extendPacket0 0x400040004000400040004000400040, extendPacket0 0x6a006a006a006a006a006a006a006a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a002a002a002a0011000b000b001a, extendPacket0 0x60006000600060004000300030006, extendPacket0 0x10a410a410a410a414410483480310c2⟩,
      ⟨extendPacket0 0x1b001b001b001b002b001d0024002f, extendPacket0 0x70007000700070005001900080007, extendPacket0 0x4830483048304834422108978000483⟩,
      ⟨extendPacket0 0x2c002c002c002c000a001600030001, extendPacket0 0x180018001800180009001a00110009, extendPacket0 0x4b004b004b004b00066140a30031441⟩,
      ⟨extendPacket0 0x1d001d001d001d0021000b000b001a, extendPacket0 0x19001900190019000c000300030006, extendPacket0 0x10891089108910895005000000000000⟩,
      ⟨extendPacket0 0x60006000600060011000b000b001a, extendPacket0 0x1e001e001e001e0004000300030006, extendPacket0 0x1e001e001e001e0000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x100310031003100346001003480310d9⟩,
      ⟨0, 2, extendPacket0 0x409040904090409002a000000000043⟩,
      ⟨0, 3, extendPacket0 0x409040904090409104e040952800043⟩,
      ⟨0, 4, extendPacket0 0x40904090409040900000409388b0000⟩,
      ⟨1, 2, extendPacket0 0x10291029102910290000000000001414⟩,
      ⟨1, 3, extendPacket0 0x143e143e143e143e4223008a0000140a⟩,
      ⟨1, 4, extendPacket0 0x10371037103710370000008a00000000⟩,
      ⟨2, 3, extendPacket0 0x1e001e001e001e004d000000000000⟩,
      ⟨2, 4, extendPacket0 0x1e001e001e001e0000000000000000⟩,
      ⟨3, 4, extendPacket0 0x28010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1a001a001a001a000c0001002f001b, extendPacket0 0x200020002000200120005000b000f, extendPacket0 0x18601860186018600618050534804422⟩,
      ⟨extendPacket0 0x2b002b002b002b0006001c00080012, extendPacket0 0x3000300030003001b001c00120014, extendPacket0 0x48304830483048300618052834804422⟩,
      ⟨extendPacket0 0x1000100010001000c002d002f001b, extendPacket0 0x50005000500050012001d000b000f, extendPacket0 0x50505050505050500000002d00000000⟩], [
      ⟨0, 1, extendPacket0 0x586c586c586c586c264c00340480053e⟩,
      ⟨0, 2, extendPacket0 0x520a520a520a520a0000011a0000002a⟩,
      ⟨0, 3, extendPacket0 0xa5904091a800f00⟩,
      ⟨0, 4, extendPacket0 0x2208040938884cb4⟩,
      ⟨1, 2, extendPacket0 0x580058005800580000000000000013⟩,
      ⟨1, 3, extendPacket0 0x409000004804209⟩,
      ⟨1, 4, extendPacket0 0x4800000⟩,
      ⟨2, 3, extendPacket0 0x1040000002a⟩,
      ⟨2, 4, extendPacket0 0x10400000013⟩,
      ⟨3, 4, extendPacket0 0xa0a000028014803⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 514 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 514 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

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

end Levine.ChartWalshPrice.SignedPivot3_514
