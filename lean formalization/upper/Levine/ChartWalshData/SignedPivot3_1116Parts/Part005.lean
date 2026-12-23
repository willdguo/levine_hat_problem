import Levine.ChartWalshData.SignedPivot3_1116Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x1a001a001a001a00370032006a0021], 6, ![
    ⟨extendPacket2 0x610061006100610061004100610052, extendPacket2 0x50415041504150415041510550416202⟩,
    ⟨extendPacket2 0x3c003c003c003c00520034003c0044, extendPacket2 0x6880688068806886202790806887c28⟩,
    ⟨extendPacket2 0x520052005200520008000800520008, extendPacket2 0x62026202620262027f807f8062027f80⟩,
    ⟨extendPacket2 0x200020002000200014005200280050, extendPacket2 0x144014401440144784c62027ec40464⟩,
    ⟨extendPacket2 0x400040004000400040004000480061, extendPacket2 0x450045004500450045004507bd05041⟩,
    ⟨extendPacket2 0x780078007800780070007000700040, extendPacket2 0x7aa07aa07aa07aa00520052005200450⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1c001c001c001c001400410014001e, extendPacket2 0xa000a000a000a00080001000a0007, extendPacket2 0x780078007800780780050053048410a⟩,
      ⟨extendPacket2 0x1000100010001007500750075001c, extendPacket2 0x1900190019001900090003000b000e, extendPacket2 0x11441144114411442805280528050348⟩,
      ⟨extendPacket2 0x19001900190019001c000800150012, extendPacket2 0x21002100210021000c000400130021, extendPacket2 0xa410a410a410a4104c8330009094242⟩,
      ⟨extendPacket2 0x2a002a002a002a002100130001001e, extendPacket2 0x240024002400240011000900190007, extendPacket2 0x8a208a208a208a24411030311440000⟩,
      ⟨extendPacket2 0x16001600160016001a001b0014001e, extendPacket2 0x260026002600260016000d000a0007, extendPacket2 0x140a140a140a140a10c2480300000000⟩,
      ⟨extendPacket2 0x5000500050005000600410014001e, extendPacket2 0x2b002b002b002b001a0001000a0007, extendPacket2 0x2d002d002d002d001e000000000000⟩], [
      ⟨0, 1, extendPacket2 0x143914391439143970842807125e208a⟩,
      ⟨0, 2, extendPacket2 0x52285228522852285c36592322086303⟩,
      ⟨0, 3, extendPacket2 0x5153515351535153505743a0408b0000⟩,
      ⟨0, 4, extendPacket2 0x146c146c146c146c5057000050cb6054⟩,
      ⟨0, 5, extendPacket2 0x58225822582258220000000000006283⟩,
      ⟨1, 2, extendPacket2 0x69a069a069a069a4087280200002224⟩,
      ⟨1, 3, extendPacket2 0x51c051c051c051c028e0921021e04c9⟩,
      ⟨1, 4, extendPacket2 0x550000032e6054⟩,
      ⟨1, 5, extendPacket2 0x4b004b004b004b00000000000002443⟩,
      ⟨2, 3, extendPacket2 0x420942094209420902db032b4209037b⟩,
      ⟨2, 4, extendPacket2 0x4e5000042090000⟩,
      ⟨2, 5, extendPacket2 0x4a294a294a294a290000000000000000⟩,
      ⟨3, 4, extendPacket2 0x10401040104010404bc000009240000⟩,
      ⟨3, 5, extendPacket2 0xfd00fd00fd00fd00000000000004c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf000f000f000f000e0001001a0016, extendPacket2 0x7000700070007001e001100140003, extendPacket2 0x4830483048304836180411409421e00⟩,
      ⟨extendPacket2 0x2100210021002100110009000e0008, extendPacket2 0x1100110011001100210015001e0004, extendPacket2 0x441144114411441141410a14410a1e00⟩,
      ⟨extendPacket2 0x7c007c007c007c0019001200110016, extendPacket2 0x120012001200120025001800210003, extendPacket2 0x2d002d002d002d020c1424241410000⟩,
      ⟨extendPacket2 0x12001200120012000e001a00050016, extendPacket2 0x14001400140014001e001c002b0003, extendPacket2 0x42424242424242420000094209090000⟩], [
      ⟨0, 1, extendPacket2 0x4e504e504e504e52204000042093e95⟩,
      ⟨0, 2, extendPacket2 0x402340234023402343a50924425c2208⟩,
      ⟨0, 3, extendPacket2 0x43a008410000⟩,
      ⟨0, 4, extendPacket2 0x443b443b443b443b0000000000000000⟩,
      ⟨0, 5, extendPacket2 0x40d2000000000000⟩,
      ⟨1, 2, extendPacket2 0x28202820282028201a00000021e3c17⟩,
      ⟨1, 3, extendPacket2 0x6001092108410000⟩,
      ⟨1, 4, extendPacket2 0x4b004b004b004b060010000024b0000⟩,
      ⟨1, 5, extendPacket2 0x22040000021e0000⟩,
      ⟨2, 3, extendPacket2 0x1a0032b48030000⟩,
      ⟨2, 4, extendPacket2 0x446e446e446e446e04e5005042090000⟩,
      ⟨2, 5, extendPacket2 0x792000042090000⟩,
      ⟨3, 4, extendPacket2 0x8410000⟩,
      ⟨3, 5, extendPacket2 0x8410000⟩,
      ⟨4, 5, extendPacket2 0x545000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x410041004100410008007c000f0002, extendPacket2 0x90009000900090004001600070009, extendPacket2 0x5005500550055005660002d004830066⟩,
      ⟨extendPacket2 0x130013001300130012004c001b000a, extendPacket2 0xd000d000d000d00120026000d000d, extendPacket2 0x303030303030303660002a804830066⟩,
      ⟨extendPacket2 0x1d001d001d001d00080004000f0002, extendPacket2 0x130013001300130004003200070009, extendPacket2 0x52805280528052800000007800000000⟩,
      ⟨extendPacket2 0xe000e000e000e0008007c000f0002, extendPacket2 0x1e001e001e001e0004001600070009, extendPacket2 0x1860186018601860000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x52805280528052805280000042952694⟩,
      ⟨0, 2, extendPacket2 0x27f027f027f027f42500000425c2416⟩,
      ⟨0, 3, extendPacket2 0x510651065106510600000000408b0000⟩,
      ⟨0, 4, extendPacket2 0x50025002500250020000000000000000⟩,
      ⟨1, 2, extendPacket2 0x2820282028202823631051940172224⟩,
      ⟨1, 3, extendPacket2 0x3860386038603860000000004b00000⟩,
      ⟨1, 4, extendPacket2 0x600101a900000000⟩,
      ⟨1, 5, extendPacket2 0xd9100000000⟩,
      ⟨2, 3, extendPacket2 0x550055005500550000000040420055⟩,
      ⟨2, 4, extendPacket2 0x22a022a022a022a066702d200000000⟩,
      ⟨2, 5, extendPacket2 0xba300000000⟩,
      ⟨3, 4, extendPacket2 0x1040104010401040000000000000000⟩,
      ⟨4, 5, extendPacket2 0x1f900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa000a000a000a00050016000a0004, extendPacket2 0x2c002c002c002c0029002a002c0022, extendPacket2 0x1980198019801980002d0a0a18601818⟩,
      ⟨extendPacket2 0x18001800180018000d001e00040006, extendPacket2 0x38003800380038002d002e0032002b, extendPacket2 0x5280528052805280002d410a18601818⟩,
      ⟨extendPacket2 0x1700170017001700050017000a0004, extendPacket2 0x3f003f003f003f0029003b002c0022, extendPacket2 0x4b004b004b004b0000004b0000000000⟩], [
      ⟨0, 1, extendPacket2 0x14c414c414c414c4000000001040182d⟩,
      ⟨0, 2, extendPacket2 0x522852285228522800554b2810400000⟩,
      ⟨0, 3, extendPacket2 0x41724172417241720000000010400079⟩,
      ⟨0, 4, extendPacket2 0x146c146c146c146c0000412210400000⟩,
      ⟨0, 5, extendPacket2 0x88808880888088840d2000000000055⟩,
      ⟨1, 2, extendPacket2 0x42a142a142a142a10000220800000000⟩,
      ⟨1, 3, extendPacket2 0x763076307630763000023a108411cc8⟩,
      ⟨1, 4, extendPacket2 0x92101650000⟩,
      ⟨1, 5, extendPacket2 0x180118011801180142050000013004e5⟩,
      ⟨2, 3, extendPacket2 0x4209420942094209000c212308410000⟩,
      ⟨2, 4, extendPacket2 0x545032b01650000⟩,
      ⟨2, 5, extendPacket2 0x632000001300000⟩,
      ⟨3, 4, extendPacket2 0x549054905490549000000000d080000⟩,
      ⟨3, 5, extendPacket2 0x13004b0⟩,
      ⟨4, 5, extendPacket2 0x88808880888088805450000042c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x400040004000400030005000b000c, extendPacket2 0x320032003200320033002300350026, extendPacket2 0x48304830483048300303002d04830198⟩,
      ⟨extendPacket2 0xb000b000b000b0017000d001f000e, extendPacket2 0x35003500350035003b0027003f002f, extendPacket2 0x48304830483048300303002d04830198⟩], [
      ⟨0, 1, extendPacket2 0x4644464446444644425000004295002c⟩,
      ⟨0, 2, extendPacket2 0x425c425c425c425c0a060005425c0180⟩,
      ⟨0, 3, extendPacket2 0x48030000408b0079⟩,
      ⟨0, 4, extendPacket2 0x4180418041804180000000000000000⟩,
      ⟨0, 5, extendPacket2 0x8200820082008200000000000000055⟩,
      ⟨1, 2, extendPacket2 0x51940170000⟩,
      ⟨1, 3, extendPacket2 0x40d2000004b004c9⟩,
      ⟨1, 4, extendPacket2 0x550055005500550000000000000000⟩,
      ⟨1, 5, extendPacket2 0x82008200820082000000d91000004e5⟩,
      ⟨2, 3, extendPacket2 0x322000040420180⟩,
      ⟨2, 4, extendPacket2 0x550055005500550000000000000000⟩,
      ⟨2, 5, extendPacket2 0x8200820082008200000092100000000⟩,
      ⟨3, 5, extendPacket2 0x4b0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1116 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1116 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1116 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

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

end Levine.ChartWalshPrice.SignedPivot3_1116
