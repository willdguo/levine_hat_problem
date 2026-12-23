import Levine.ChartWalshData.SignedPivot3_1310Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x670065], 6, ![
    ⟨extendPacket5 0x410072, extendPacket5 0x5513712⟩,
    ⟨extendPacket5 0x220041, extendPacket5 0x67420551⟩,
    ⟨extendPacket5 0x80008, extendPacket5 0x7f807f80⟩,
    ⟨extendPacket5 0x100010, extendPacket5 0x540054⟩,
    ⟨extendPacket5 0x340034, extendPacket5 0x79087908⟩,
    ⟨extendPacket5 0x600060, extendPacket5 0x51205120⟩], [
    ⟨16, [
      ⟨extendPacket5 0x60008, extendPacket5 0x1a0004, extendPacket5 0x1e4b00⟩,
      ⟨extendPacket5 0xe0007, extendPacket5 0x1e0013, extendPacket5 0x1e4b00⟩], [
      ⟨0, 2, extendPacket5 0x964423d⟩,
      ⟨0, 4, extendPacket5 0x9640ba1⟩,
      ⟨1, 2, extendPacket5 0x474b1e⟩,
      ⟨1, 4, extendPacket5 0x2c50000⟩,
      ⟨2, 3, extendPacket5 0x150000⟩,
      ⟨2, 4, extendPacket5 0x3294820⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3000f, extendPacket5 0x230017, extendPacket5 0x332442⟩,
      ⟨extendPacket5 0xb0002, extendPacket5 0x270029, extendPacket5 0x332442⟩], [
      ⟨0, 1, extendPacket5 0x2772⟩,
      ⟨0, 2, extendPacket5 0x11512d2a⟩,
      ⟨0, 3, extendPacket5 0x245b⟩,
      ⟨0, 4, extendPacket5 0x2c96⟩,
      ⟨0, 5, extendPacket5 0x1144241e⟩,
      ⟨1, 2, extendPacket5 0x47036c⟩,
      ⟨1, 3, extendPacket5 0x52⟩,
      ⟨1, 4, extendPacket5 0x52⟩,
      ⟨1, 5, extendPacket5 0x2c50052⟩,
      ⟨2, 5, extendPacket5 0x3290000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x54007a, extendPacket5 0x300005, extendPacket5 0x28284092⟩,
      ⟨extendPacket5 0x50072, extendPacket5 0x390001, extendPacket5 0x9243300⟩,
      ⟨extendPacket5 0x3a003b, extendPacket5 0xe0007, extendPacket5 0x18064803⟩,
      ⟨extendPacket5 0x750023, extendPacket5 0x11000b, extendPacket5 0x18183003⟩,
      ⟨extendPacket5 0x7d0018, extendPacket5 0x15000c, extendPacket5 0x1980780⟩,
      ⟨extendPacket5 0x1e0046, extendPacket5 0x160011, extendPacket5 0x208a0c12⟩], [
      ⟨0, 1, extendPacket5 0x1ec3020⟩,
      ⟨0, 2, extendPacket5 0x19cc0e89⟩,
      ⟨0, 3, extendPacket5 0x1ec378a⟩,
      ⟨0, 4, extendPacket5 0x9360db7⟩,
      ⟨0, 5, extendPacket5 0x1be0000⟩,
      ⟨1, 2, extendPacket5 0x38ed4837⟩,
      ⟨1, 3, extendPacket5 0x4701ab⟩,
      ⟨1, 4, extendPacket5 0x1ab0000⟩,
      ⟨1, 5, extendPacket5 0x22080000⟩,
      ⟨2, 3, extendPacket5 0x111601ab⟩,
      ⟨2, 4, extendPacket5 0x18200923⟩,
      ⟨2, 5, extendPacket5 0xa0a0000⟩,
      ⟨3, 4, extendPacket5 0x150000⟩,
      ⟨3, 5, extendPacket5 0x1be0000⟩,
      ⟨4, 5, extendPacket5 0x8880000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x410054, extendPacket5 0x10030, extendPacket5 0x5502828⟩,
      ⟨extendPacket5 0x80005, extendPacket5 0x4003a, extendPacket5 0x33000c21⟩,
      ⟨extendPacket5 0x2a000d, extendPacket5 0x6003e, extendPacket5 0x10c2120c⟩,
      ⟨extendPacket5 0x630033, extendPacket5 0x30003, extendPacket5 0x22113003⟩,
      ⟨extendPacket5 0x6b0062, extendPacket5 0x70009, extendPacket5 0x4830606⟩], [
      ⟨0, 1, extendPacket5 0x27722737⟩,
      ⟨0, 2, extendPacket5 0x4831228⟩,
      ⟨0, 3, extendPacket5 0x1116⟩,
      ⟨0, 4, extendPacket5 0x34b4⟩,
      ⟨0, 5, extendPacket5 0x379d⟩,
      ⟨1, 2, extendPacket5 0x334c0934⟩,
      ⟨1, 3, extendPacket5 0x17⟩,
      ⟨1, 4, extendPacket5 0x1ab⟩,
      ⟨1, 5, extendPacket5 0x1ab⟩,
      ⟨2, 3, extendPacket5 0x934⟩,
      ⟨2, 4, extendPacket5 0x329⟩,
      ⟨3, 4, extendPacket5 0x1bc⟩,
      ⟨3, 5, extendPacket5 0x1bc⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x340041, extendPacket5 0x100002, extendPacket5 0x78000550⟩,
      ⟨extendPacket5 0x160051, extendPacket5 0x12000a, extendPacket5 0x140a0505⟩,
      ⟨extendPacket5 0x24000a, extendPacket5 0x18002d, extendPacket5 0x484808c4⟩,
      ⟨extendPacket5 0x650049, extendPacket5 0x190006, extendPacket5 0x24090891⟩,
      ⟨extendPacket5 0x470041, extendPacket5 0x1b0002, extendPacket5 0x4b0000⟩], [
      ⟨0, 1, extendPacket5 0x27670000⟩,
      ⟨0, 2, extendPacket5 0x36e0888⟩,
      ⟨0, 3, extendPacket5 0x528056d⟩,
      ⟨1, 2, extendPacket5 0x114408cd⟩,
      ⟨1, 3, extendPacket5 0x618b0045⟩,
      ⟨1, 5, extendPacket5 0x52⟩,
      ⟨2, 3, extendPacket5 0x923089f⟩,
      ⟨2, 5, extendPacket5 0x888⟩,
      ⟨3, 4, extendPacket5 0x1ab0000⟩,
      ⟨3, 5, extendPacket5 0x17⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xd002b, extendPacket5 0x3d000f, extendPacket5 0x2854803⟩,
      ⟨extendPacket5 0x220075, extendPacket5 0x20012, extendPacket5 0x42424848⟩,
      ⟨extendPacket5 0x49007d, extendPacket5 0x50016, extendPacket5 0x20c10348⟩,
      ⟨extendPacket5 0x730017, extendPacket5 0xb001b, extendPacket5 0x60060303⟩], [
      ⟨0, 1, extendPacket5 0x427a0000⟩,
      ⟨0, 2, extendPacket5 0x52422a⟩,
      ⟨0, 3, extendPacket5 0x1ab0329⟩,
      ⟨0, 4, extendPacket5 0x150bb6⟩,
      ⟨0, 5, extendPacket5 0x150000⟩,
      ⟨1, 2, extendPacket5 0x22080045⟩,
      ⟨1, 3, extendPacket5 0x62b70000⟩,
      ⟨1, 4, extendPacket5 0x17⟩,
      ⟨2, 3, extendPacket5 0x1be4820⟩,
      ⟨2, 4, extendPacket5 0x2824b09⟩,
      ⟨2, 5, extendPacket5 0x2820000⟩,
      ⟨3, 4, extendPacket5 0x150000⟩,
      ⟨3, 5, extendPacket5 0x150000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x320034, extendPacket5 0xa0010, extendPacket5 0x60067800⟩,
      ⟨extendPacket5 0x18001f, extendPacket5 0xc001f, extendPacket5 0x61803480⟩,
      ⟨extendPacket5 0x7b0012, extendPacket5 0xf0021, extendPacket5 0x1866600⟩,
      ⟨extendPacket5 0x320068, extendPacket5 0xa0024, extendPacket5 0x2a80⟩], [
      ⟨0, 1, extendPacket5 0x523508⟩,
      ⟨0, 2, extendPacket5 0x1be16bc⟩,
      ⟨0, 3, extendPacket5 0x1ec3508⟩,
      ⟨0, 4, extendPacket5 0x601⟩,
      ⟨0, 5, extendPacket5 0x4580⟩,
      ⟨1, 2, extendPacket5 0x618b01bc⟩,
      ⟨1, 3, extendPacket5 0x1f90000⟩,
      ⟨2, 3, extendPacket5 0x1501ab⟩,
      ⟨2, 4, extendPacket5 0x4aa2⟩,
      ⟨2, 5, extendPacket5 0x498b⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x4f006a, extendPacket5 0x1f000d, extendPacket5 0x244208c4⟩,
      ⟨extendPacket5 0x420065, extendPacket5 0x22001a, extendPacket5 0x24420c0c⟩,
      ⟨extendPacket5 0x4f002c, extendPacket5 0x1f001c, extendPacket5 0x4c8⟩], [
      ⟨0, 1, extendPacket5 0x225a07f8⟩,
      ⟨0, 2, extendPacket5 0xf220494⟩,
      ⟨0, 3, extendPacket5 0x52801bc⟩,
      ⟨0, 4, extendPacket5 0xda00934⟩,
      ⟨0, 5, extendPacket5 0x4c40000⟩,
      ⟨1, 2, extendPacket5 0x21660a0a⟩,
      ⟨1, 3, extendPacket5 0x217301bc⟩,
      ⟨1, 4, extendPacket5 0x216601ee⟩,
      ⟨1, 5, extendPacket5 0x208a0000⟩,
      ⟨2, 3, extendPacket5 0x17⟩,
      ⟨2, 4, extendPacket5 0x888⟩,
      ⟨3, 4, extendPacket5 0x17⟩]⟩]⟩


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
theorem packet5_ok : packet5.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet5 = true)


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
def block5 : Section.Block 3 1310 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310
