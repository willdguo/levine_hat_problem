import Levine.ChartWalshData.SignedPivot4_3652Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3652 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3652 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3652 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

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

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x44003a003c00e3003700ef003f001c], 7, ![
    ⟨extendPacket3 0x1100d900d90091001100d9001100d9, extendPacket3 0x55412cc12cc1506155412cc155412cc1⟩,
    ⟨extendPacket3 0x220034002a00b400e200e200e200e2, extendPacket3 0x6602780819827d286002600260026002⟩,
    ⟨extendPacket3 0x800e200fc00c800c8003400fc0034, extendPacket3 0x7f806002018879807980780801887808⟩,
    ⟨extendPacket3 0xa00068006800a0009400a0006800a0, extendPacket3 0x5447cc47cc405447d4c05447cc40544⟩,
    ⟨extendPacket3 0xb000b000b000e200b000b000b00078, extendPacket3 0x5500550055060020550055005507cd0⟩,
    ⟨extendPacket3 0xf40080008000b00080004800800080, extendPacket3 0x7e0805200520055005207ca005200520⟩,
    ⟨extendPacket3 0x8000c000c000c000c000c000c000c0, extendPacket3 0x5200600060006000600060006000600⟩], [
    ⟨16, [
      ⟨extendPacket3 0x11003400b100c8001100340011000f, extendPacket3 0x10002000900040001000400010007, extendPacket3 0x55007800500561805500780041413003⟩,
      ⟨extendPacket3 0x2a000f0043001400c8000f001e0001, extendPacket3 0x600070013000a0004000700060019, extendPacket3 0x198024423003606019803003410a5005⟩,
      ⟨extendPacket3 0xb100b1000e001b00b000c900c900c2, extendPacket3 0x90009001e001d001000190019002a, extendPacket3 0x50055005001e04830550280500556006⟩,
      ⟨extendPacket3 0xb000b0001400b000ec00f200c6000f, extendPacket3 0x100010002c0020001c001a001e0007, extendPacket3 0x55005506060055001986006001e0000⟩,
      ⟨extendPacket3 0x1000100cc00c3001400340011000f, extendPacket3 0x190019003400310028000400010007, extendPacket3 0x5050055007800334848000000000000⟩,
      ⟨extendPacket3 0x4c000500b100c8001100340011000f, extendPacket3 0x34002b000900040001000400010007, extendPacket3 0x4c80924000000000000000000000000⟩,
      ⟨extendPacket3 0xc6000a00b100c8001100340011000f, extendPacket3 0x3a002c000900040001000400010007, extendPacket3 0x18180066000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x1e06634366327760000407f016c404f⟩,
      ⟨0, 2, extendPacket3 0x14362e62205040f71130480341b21801⟩,
      ⟨0, 3, extendPacket3 0x4ea380e7007416b41320ebd41e708dd⟩,
      ⟨0, 4, extendPacket3 0x146301b520056054078008295057384f⟩,
      ⟨0, 5, extendPacket3 0x14362e6220500055500216480000204e⟩,
      ⟨1, 2, extendPacket3 0x8882802008f06350000500200003003⟩,
      ⟨1, 3, extendPacket3 0x4201505711e607800000407f4007204e⟩,
      ⟨1, 4, extendPacket3 0x550000113c66340000402a40526001⟩,
      ⟨1, 5, extendPacket3 0x888013007802723000000000000401a⟩,
      ⟨2, 3, extendPacket3 0x968200f40de01c908880000016c1801⟩,
      ⟨2, 4, extendPacket3 0x88801650000208a01b5000000d91801⟩,
      ⟨2, 5, extendPacket3 0x888213f008f00001801000000000000⟩,
      ⟨3, 4, extendPacket3 0x5501b50055208a00590000108900c4⟩,
      ⟨3, 5, extendPacket3 0x28a0000416b0000005906c100000055⟩,
      ⟨4, 5, extendPacket3 0x550705013a20df0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1900ec0001000400c600b000850034, extendPacket3 0x5001a00190022001a0010000d0004, extendPacket3 0x20c1019800550078001e055028057800⟩,
      ⟨extendPacket3 0x18000400c2000b000e00c600140043, extendPacket3 0x1c0032002a0035001e001e002c0013, extendPacket3 0x780285000660033001e001e28283003⟩,
      ⟨extendPacket3 0x9001900c3001f00c600050005001b, extendPacket3 0x1d00410033003f001a002d002d002b, extendPacket3 0x2852a800033004b00000c0c002d4803⟩,
      ⟨extendPacket3 0xec00cf0001000400c6001a00850034, extendPacket3 0x3c004700190022001a0032000d0004, extendPacket3 0x198004b000000000000094200000000⟩,
      ⟨extendPacket3 0xce00170001000400c600b000850034, extendPacket3 0x3e005f00190022001a0010000d0004, extendPacket3 0x1e0303000000000000000000000000⟩,
      ⟨extendPacket3 0x200ec0001000400c600b000850034, extendPacket3 0x4a001a00190022001a0010000d0004, extendPacket3 0x24420000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x220076e8070f607d61b4088800006054⟩,
      ⟨0, 2, extendPacket3 0x6606e6c00000000605426ea070c0000⟩,
      ⟨0, 3, extendPacket3 0x55f3eeb005501c9000028f628020819⟩,
      ⟨0, 4, extendPacket3 0x45810705000060280000066000001801⟩,
      ⟨0, 5, extendPacket3 0x660280201b5019c00002802416b0819⟩,
      ⟨0, 6, extendPacket3 0x40de208a000000000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x213f080d000000294132202b00007800⟩,
      ⟨1, 3, extendPacket3 0x24350858016f208a0000213f0000401a⟩,
      ⟨1, 4, extendPacket3 0x40de080d013a408b000000550000204e⟩,
      ⟨1, 5, extendPacket3 0x4bf0000078000550000208a6001401a⟩,
      ⟨1, 6, extendPacket3 0x650b0e38000000000000000000000000⟩,
      ⟨2, 3, extendPacket3 0x1e0205a00000000000c000000000000⟩,
      ⟨2, 4, extendPacket3 0x1e0216a000000000055087c00001801⟩,
      ⟨2, 5, extendPacket3 0x1b50000000000550000088807800000⟩,
      ⟨2, 6, extendPacket3 0x635000000000000000000000000⟩,
      ⟨3, 4, extendPacket3 0xd00055208a0000005500000000⟩,
      ⟨3, 5, extendPacket3 0x550000016f0000000007d508dd0000⟩,
      ⟨3, 6, extendPacket3 0x660000000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x55013a00550000000000000000⟩,
      ⟨4, 6, extendPacket3 0x705000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x220085000f00c700c3001f000f000e, extendPacket3 0x2000b000700130033001f0007001e, extendPacket3 0x660028050483004b003310c20483408c⟩,
      ⟨extendPacket3 0x8000e001b000f000b000a001b00cd, extendPacket3 0x4001e002b00170037002a002b002d, extendPacket3 0x1e0060060483004b003310c20483408c⟩,
      ⟨extendPacket3 0xc7000b000f00c700c3001f000f000e, extendPacket3 0x230035000700130033001f0007001e, extendPacket3 0x48034803000000000000000000000000⟩,
      ⟨extendPacket3 0xcf0085000f00c700c3001f000f000e, extendPacket3 0x27000b000700130033001f0007001e, extendPacket3 0x30030000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x34bc600110dc711461b448a2605468dc⟩,
      ⟨0, 2, extendPacket3 0xc37200f0f871169666178f441e7084c⟩,
      ⟨0, 3, extendPacket3 0x200f1633000000000780678100c4⟩,
      ⟨0, 4, extendPacket3 0x288700006028000029e2000028c6⟩,
      ⟨0, 5, extendPacket3 0x5002200f070f000000002e96470b28c6⟩,
      ⟨1, 2, extendPacket3 0x280228020807302a4132280240070819⟩,
      ⟨1, 3, extendPacket3 0x480300da00000000000040520055⟩,
      ⟨1, 4, extendPacket3 0x61b40000202b00006001⟩,
      ⟨1, 5, extendPacket3 0x22004803008f00000000208a40076001⟩,
      ⟨2, 3, extendPacket3 0x200f000000000000000001e00000⟩,
      ⟨2, 4, extendPacket3 0x2116005518010000084c⟩,
      ⟨2, 5, extendPacket3 0xa02200f000000000635180107800819⟩,
      ⟨3, 4, extendPacket3 0x850000000000000000000000c4⟩,
      ⟨3, 5, extendPacket3 0x6c100000055⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652
