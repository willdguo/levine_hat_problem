import Levine.ChartWalshData.SignedPivot3_966Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x31003100310031007c000300050068], 6, ![
    ⟨extendPacket2 0x20002000200020051003300620011, extendPacket2 0x66666666666666660041306330225541⟩,
    ⟨extendPacket2 0x740074007400740062007400250062, extendPacket2 0x2e282e282e282e2830222e282e693022⟩,
    ⟨extendPacket2 0x480048004800480074004800480074, extendPacket2 0x2a802a802a802a802e282a802a802e28⟩,
    ⟨extendPacket2 0x510051005100510060006000600060, extendPacket2 0x410041004100415644564456445644⟩,
    ⟨extendPacket2 0x700070007000700030007000700070, extendPacket2 0x56505650565056500350565056505650⟩,
    ⟨extendPacket2 0x400040004000400048004000400048, extendPacket2 0x55005500550055002a80550055002a80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x480048004800480053004800480005, extendPacket2 0x4000400040004000b00040004000d, extendPacket2 0x2a802a802a802a8024242a802a802409⟩,
      ⟨extendPacket2 0x190019001900190003000f00120012, extendPacket2 0xc000c000c000c0013000700110012, extendPacket2 0x20c120c120c120c10033208a22222442⟩,
      ⟨extendPacket2 0x1b001b001b001b0015005300550003, extendPacket2 0xd000d000d000d0015000900120013, extendPacket2 0x48034803480348032409222248300033⟩,
      ⟨extendPacket2 0x1d001d001d001d00010014005a0004, extendPacket2 0x1e001e001e001e0019000a00150014, extendPacket2 0x42094209420942090055282840920078⟩,
      ⟨extendPacket2 0x1f001f001f001f0017004800480005, extendPacket2 0x1f001f001f001f001f00040004000d, extendPacket2 0x4b004b004b004b004b000000000000⟩], [
      ⟨0, 1, extendPacket2 0x499a499a499a499a0000226a20a02497⟩,
      ⟨0, 2, extendPacket2 0x208a02b606ab⟩,
      ⟨0, 3, extendPacket2 0x20a020a020a020a00000002a41410681⟩,
      ⟨0, 4, extendPacket2 0x416b416b416b416b0000000020f5041d⟩,
      ⟨1, 2, extendPacket2 0x261a2a9d287420a0⟩,
      ⟨1, 3, extendPacket2 0x8a208a208a208a222160a68500220a0⟩,
      ⟨1, 4, extendPacket2 0x2e302e302e302e320f5000019b420f5⟩,
      ⟨2, 3, extendPacket2 0x29a029a029a029a06ba00004141002a⟩,
      ⟨2, 4, extendPacket2 0x6c500000295007f⟩,
      ⟨3, 4, extendPacket2 0x29c000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x400040004000400048001b00580011, extendPacket2 0x200020002000200020000d001c0001, extendPacket2 0x55005500550055002a80480320944141⟩,
      ⟨extendPacket2 0x80008000800080019005c000a0007, extendPacket2 0x240024002400240021000e002d0007, extendPacket2 0x7f807f807f807f8020c1502809240303⟩,
      ⟨extendPacket2 0xa000a000a000a000f000400150002, extendPacket2 0x25002500250025002700120032000a, extendPacket2 0x8a208a208a208a2004b181828284242⟩,
      ⟨extendPacket2 0xc000c000c000c001b000b005d0011, extendPacket2 0x36003600360036002b001500360001, extendPacket2 0x2a802a802a802a808a2003301980000⟩,
      ⟨extendPacket2 0xe000e000e000e000d001b00580011, extendPacket2 0x37003700370037002d000d001c0001, extendPacket2 0x208a208a208a208a02a8000000000000⟩], [
      ⟨0, 1, extendPacket2 0x287b287b287b287b20f52ab41cf4416b⟩,
      ⟨0, 2, extendPacket2 0x414141414141414108f7337c000013f5⟩,
      ⟨0, 3, extendPacket2 0x502b20f54040⟩,
      ⟨0, 4, extendPacket2 0x208a208a208a208a0000113f00000000⟩,
      ⟨0, 5, extendPacket2 0x29c000025b50000⟩,
      ⟨1, 2, extendPacket2 0x382e28282ae81017⟩,
      ⟨1, 3, extendPacket2 0x2a49c91e42002a⟩,
      ⟨1, 4, extendPacket2 0x2e302e302e302e3000008dd1cf40000⟩,
      ⟨1, 5, extendPacket2 0x20a0000013a00000⟩,
      ⟨2, 3, extendPacket2 0x1a38000002c002e3⟩,
      ⟨2, 4, extendPacket2 0x11431143114311430000005500000000⟩,
      ⟨2, 5, extendPacket2 0x51a051a051a051a20a0000002950000⟩,
      ⟨3, 4, extendPacket2 0x550000⟩,
      ⟨3, 5, extendPacket2 0x5150000⟩,
      ⟨4, 5, extendPacket2 0x5150000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1100110011001100520057000f0016, extendPacket2 0x280028002800280012001b00070006, extendPacket2 0x144114411441144130300a0a04830a0a⟩,
      ⟨extendPacket2 0x130013001300130050000700020013, extendPacket2 0x29002900290029001800230009000b, extendPacket2 0x3030303030303031414030306062222⟩,
      ⟨extendPacket2 0x59005900590059005e0013000d0014, extendPacket2 0x2c002c002c002c00260029000e000c, extendPacket2 0x1e001e001e001e003480212102852828⟩,
      ⟨extendPacket2 0x15001500150015005c0054000f0016, extendPacket2 0x3a003a003a003a002c002a00070006, extendPacket2 0x90909090909090910a4282800000000⟩,
      ⟨extendPacket2 0x1700170017001700520057000f0016, extendPacket2 0x3b003b003b003b0012001b00070006, extendPacket2 0x4b004b004b004b0000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x51a051a051a051a0000287d1143208a⟩,
      ⟨0, 2, extendPacket2 0x5490549054905490000000002b612f4⟩,
      ⟨0, 3, extendPacket2 0x300760000⟩,
      ⟨0, 4, extendPacket2 0x16c316c316c316c30000002a00000000⟩,
      ⟨0, 5, extendPacket2 0x11691169116911690000005600000000⟩,
      ⟨1, 2, extendPacket2 0xa120a120a120a12142000000536383f⟩,
      ⟨1, 3, extendPacket2 0x2c9078016b5002a⟩,
      ⟨1, 4, extendPacket2 0xa410a410a410a4120f50a6800000000⟩,
      ⟨1, 5, extendPacket2 0x530053005300530029c0f0800000000⟩,
      ⟨2, 3, extendPacket2 0x1475000002950a6b⟩,
      ⟨2, 4, extendPacket2 0x114311431143114306c5000000000000⟩,
      ⟨2, 5, extendPacket2 0x2630000000000000⟩,
      ⟨3, 4, extendPacket2 0x29c000000000000⟩,
      ⟨3, 5, extendPacket2 0x29c054900000000⟩,
      ⟨4, 5, extendPacket2 0x5490549054905490000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2000200020002001a0058001d0015, extendPacket2 0x10001000100010032001c00160015, extendPacket2 0x222222222222222208a22a8010890909⟩,
      ⟨extendPacket2 0x4000400040004000c001f00570001, extendPacket2 0x120012001200120034001f001b0019, extendPacket2 0x282828282828282802a8208a140a1111⟩,
      ⟨extendPacket2 0x60006000600060018005b001f0006, extendPacket2 0x130013001300130038002d001f001e, extendPacket2 0xa0a0a0a0a0a0a0a2a8008a204831818⟩,
      ⟨extendPacket2 0x2000200020002000e001c001d0015, extendPacket2 0x1000100010001003e002e00160015, extendPacket2 0x208a02a800000000⟩], [
      ⟨0, 1, extendPacket2 0x287b287b287b287b0000287e31c91068⟩,
      ⟨0, 2, extendPacket2 0x31b61b7d⟩,
      ⟨0, 3, extendPacket2 0x11600101⟩,
      ⟨0, 4, extendPacket2 0x208a208a208a208a0000002a0000029c⟩,
      ⟨0, 5, extendPacket2 0x2a00000000⟩,
      ⟨1, 2, extendPacket2 0x382e0000277c0888⟩,
      ⟨1, 3, extendPacket2 0x2a000013a90000⟩,
      ⟨1, 4, extendPacket2 0x2e302e302e302e300000a6800000055⟩,
      ⟨1, 5, extendPacket2 0xa3d00000000⟩,
      ⟨2, 3, extendPacket2 0x1a38000002c00888⟩,
      ⟨2, 4, extendPacket2 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x530053005300530016000300070059, extendPacket2 0x90009000900090006003100230021, extendPacket2 0x22222222222222220a0a033009091980⟩,
      ⟨extendPacket2 0x550055005500550002000c0005005b, extendPacket2 0x1a001a001a001a000a0036002a002b, extendPacket2 0x28282828282828282222033009090924⟩,
      ⟨extendPacket2 0x57005700570057001400030007005c, extendPacket2 0x1b001b001b001b000c00310023002c, extendPacket2 0xa0a0a0a0a0a0a0a28280000000010a4⟩], [
      ⟨0, 1, extendPacket2 0x287b287b287b287b000036600d9d0154⟩,
      ⟨0, 2, extendPacket2 0x2240000002b6⟩,
      ⟨0, 3, extendPacket2 0x1116⟩,
      ⟨0, 4, extendPacket2 0x208a208a208a208a0000029c00000000⟩,
      ⟨0, 5, extendPacket2 0x51c051512de⟩,
      ⟨1, 2, extendPacket2 0x382e2720000018b5⟩,
      ⟨1, 3, extendPacket2 0x2a00001c8b0055⟩,
      ⟨1, 4, extendPacket2 0x2e302e302e302e30000005500000000⟩,
      ⟨1, 5, extendPacket2 0x11151456103d⟩,
      ⟨2, 3, extendPacket2 0x1a38000000000a14⟩,
      ⟨2, 4, extendPacket2 0x5500000000⟩,
      ⟨2, 5, extendPacket2 0x51c000002b6⟩,
      ⟨3, 5, extendPacket2 0x54002c9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 966 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 966 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 966 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966
