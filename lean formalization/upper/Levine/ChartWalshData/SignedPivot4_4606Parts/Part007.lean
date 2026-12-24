import Levine.ChartWalshData.SignedPivot4_4606Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4606 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4606 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4606 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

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

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x860086008a00c3], 7, ![
    ⟨extendPacket3 0x31003100310091, extendPacket3 0x5401540154011101⟩,
    ⟨extendPacket3 0x92009200440024, extendPacket3 0x2232223272387938⟩,
    ⟨extendPacket3 0x680068009200c8, extendPacket3 0x7480748022323180⟩,
    ⟨extendPacket3 0x10001000100010, extendPacket3 0x14001400140014⟩,
    ⟨extendPacket3 0x40004000400020, extendPacket3 0xa400a400a400140⟩,
    ⟨extendPacket3 0x60006000600052, extendPacket3 0xb000b000b006c32⟩,
    ⟨extendPacket3 0x84008400a800c0, extendPacket3 0x3c383c383a804e00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x68006800210024, extendPacket3 0x4000400090002, extendPacket3 0x3480348014142828⟩,
      ⟨extendPacket3 0x19001900140049, extendPacket3 0x150015001a000d, extendPacket3 0x20c120c130482094⟩,
      ⟨extendPacket3 0x8000800240004, extendPacket3 0x24002400220012, extendPacket3 0x780078018180078⟩,
      ⟨extendPacket3 0x290029001500a1, extendPacket3 0x2d002d00230019, extendPacket3 0x285028524090055⟩,
      ⟨extendPacket3 0x110011002a000b, extendPacket3 0x310031004c0025, extendPacket3 0x1441144118060891⟩,
      ⟨extendPacket3 0x10001000f0024, extendPacket3 0x39003900570002, extendPacket3 0x5050505004b0000⟩], [
      ⟨0, 1, extendPacket3 0x2094209437d60a14⟩,
      ⟨0, 2, extendPacket3 0x1400140010972143⟩,
      ⟨0, 3, extendPacket3 0x149601c9⟩,
      ⟨0, 4, extendPacket3 0x10891089134301c9⟩,
      ⟨0, 5, extendPacket3 0x13cb13cb040101c9⟩,
      ⟨0, 6, extendPacket3 0x4416441640090000⟩,
      ⟨1, 2, extendPacket3 0x1e2b57⟩,
      ⟨1, 3, extendPacket3 0x208a2143⟩,
      ⟨1, 4, extendPacket3 0xa140a143a1701fd⟩,
      ⟨1, 5, extendPacket3 0x2a802a803a170a14⟩,
      ⟨1, 6, extendPacket3 0x595e0000⟩,
      ⟨2, 3, extendPacket3 0x4970497001e01d7⟩,
      ⟨2, 4, extendPacket3 0x23c823c809de0000⟩,
      ⟨2, 5, extendPacket3 0x27412741000001c9⟩,
      ⟨2, 6, extendPacket3 0x4416441600000000⟩,
      ⟨3, 4, extendPacket3 0x1e001e09c001d7⟩,
      ⟨3, 5, extendPacket3 0x342034200000000⟩,
      ⟨3, 6, extendPacket3 0x1e0000⟩,
      ⟨4, 5, extendPacket3 0x34203420a0a0000⟩,
      ⟨4, 6, extendPacket3 0x19490000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1600160092001b, extendPacket3 0x4200420004002d, extendPacket3 0xa0a0a0a22220c21⟩,
      ⟨extendPacket3 0x27002700040056, extendPacket3 0x43004300120032, extendPacket3 0x480348032828140a⟩,
      ⟨extendPacket3 0x1f001f0050002b, extendPacket3 0x5f005f00180035, extendPacket3 0x48304830a140033⟩,
      ⟨extendPacket3 0x47004700250008, extendPacket3 0x630063001b0044, extendPacket3 0x410a410a002d1e00⟩,
      ⟨extendPacket3 0xe000e000b002c, extendPacket3 0x6e006e00450046, extendPacket3 0x186018600330618⟩,
      ⟨extendPacket3 0x2600260092001b, extendPacket3 0x7a007a0004002d, extendPacket3 0x606060600000000⟩], [
      ⟨0, 1, extendPacket3 0x1e001e135d1b54⟩,
      ⟨0, 2, extendPacket3 0x489048910971140⟩,
      ⟨0, 3, extendPacket3 0x4890489109701c9⟩,
      ⟨0, 4, extendPacket3 0xe830e8310891089⟩,
      ⟨0, 5, extendPacket3 0x474a474a00001742⟩,
      ⟨0, 6, extendPacket3 0x1e001e13431140⟩,
      ⟨1, 2, extendPacket3 0x35c035c2094215d⟩,
      ⟨1, 3, extendPacket3 0x208a208a10bd0bc3⟩,
      ⟨1, 4, extendPacket3 0xa140a143a17002a⟩,
      ⟨1, 5, extendPacket3 0x2a9e2a9e00002a9e⟩,
      ⟨1, 6, extendPacket3 0x13770bdd⟩,
      ⟨2, 3, extendPacket3 0x241d241d00000000⟩,
      ⟨2, 4, extendPacket3 0x489048900000000⟩,
      ⟨2, 5, extendPacket3 0x23c823c80000275f⟩,
      ⟨2, 6, extendPacket3 0x13430000⟩,
      ⟨3, 4, extendPacket3 0x1e001e0a0a0000⟩,
      ⟨3, 5, extendPacket3 0x342034200000628⟩,
      ⟨4, 5, extendPacket3 0x61c⟩,
      ⟨5, 6, extendPacket3 0x1e001e00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2100210005001f, extendPacket3 0x90009002b003f, extendPacket3 0x50055005240934cb⟩,
      ⟨extendPacket3 0x28002800110018, extendPacket3 0x1400140031004c, extendPacket3 0x5280528041413300⟩,
      ⟨extendPacket3 0x900090001000c, extendPacket3 0x1d001d00390056, extendPacket3 0x285028505500780⟩,
      ⟨extendPacket3 0x210021002e0007, extendPacket3 0x90009005e0073, extendPacket3 0x6018004b⟩], [
      ⟨0, 1, extendPacket3 0x35c035c77df31d4⟩,
      ⟨0, 2, extendPacket3 0x54815481508001c9⟩,
      ⟨0, 3, extendPacket3 0x50085008400901c9⟩,
      ⟨0, 4, extendPacket3 0x5481548104010000⟩,
      ⟨0, 5, extendPacket3 0x5080175c⟩,
      ⟨0, 6, extendPacket3 0x44164416534a1089⟩,
      ⟨1, 2, extendPacket3 0x301d001e⟩,
      ⟨1, 3, extendPacket3 0x23c823c80000002a⟩,
      ⟨1, 4, extendPacket3 0x20942094208a2094⟩,
      ⟨1, 5, extendPacket3 0x301d2a80⟩,
      ⟨1, 6, extendPacket3 0x301d2a9e⟩,
      ⟨2, 3, extendPacket3 0x20942094000001c9⟩,
      ⟨2, 4, extendPacket3 0x2403240300001140⟩,
      ⟨2, 5, extendPacket3 0x1d7⟩,
      ⟨2, 6, extendPacket3 0x44164416000001c9⟩,
      ⟨3, 4, extendPacket3 0x1e001e03ca01c9⟩,
      ⟨3, 5, extendPacket3 0x3ca002a⟩,
      ⟨3, 6, extendPacket3 0x602⟩,
      ⟨4, 5, extendPacket3 0x61c⟩,
      ⟨4, 6, extendPacket3 0x7cb⟩,
      ⟨5, 6, extendPacket3 0xc16⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x180018001b0014, extendPacket3 0x2c002c004d001a, extendPacket3 0x6600660004833048⟩,
      ⟨extendPacket3 0x60006001f002f, extendPacket3 0x4a004a005f0027, extendPacket3 0x606060604833003⟩,
      ⟨extendPacket3 0x2e002e001b000f, extendPacket3 0x5e005e004d0037, extendPacket3 0x600660060000004b⟩], [
      ⟨0, 1, extendPacket3 0x440844080401208a⟩,
      ⟨0, 2, extendPacket3 0x1140⟩,
      ⟨0, 3, extendPacket3 0x1140⟩,
      ⟨0, 4, extendPacket3 0x44084408040101c9⟩,
      ⟨0, 5, extendPacket3 0x4408440800001140⟩,
      ⟨1, 2, extendPacket3 0x34203421343001e⟩,
      ⟨1, 3, extendPacket3 0x208a⟩,
      ⟨1, 4, extendPacket3 0x1e001e10972094⟩,
      ⟨1, 5, extendPacket3 0x2a802a80000001c9⟩,
      ⟨1, 6, extendPacket3 0x2a802a8003d40000⟩,
      ⟨2, 3, extendPacket3 0x1e001e00000000⟩,
      ⟨2, 4, extendPacket3 0x24032403001e1140⟩,
      ⟨2, 5, extendPacket3 0x215d⟩,
      ⟨2, 6, extendPacket3 0x44164416135d0000⟩,
      ⟨3, 4, extendPacket3 0x1e001e000001c9⟩,
      ⟨4, 5, extendPacket3 0x1d7⟩,
      ⟨4, 6, extendPacket3 0x10890000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x670067002f001c, extendPacket3 0x5300530067005e, extendPacket3 0x4b004b04830348⟩,
      ⟨extendPacket3 0xf000f002b0017, extendPacket3 0x5700570075007b, extendPacket3 0x4b004b04830348⟩], [
      ⟨0, 1, extendPacket3 0x209420940401001e⟩,
      ⟨0, 2, extendPacket3 0x2403240300000000⟩,
      ⟨0, 4, extendPacket3 0x4011140⟩,
      ⟨0, 5, extendPacket3 0x61c⟩,
      ⟨0, 6, extendPacket3 0x4416441600000602⟩,
      ⟨1, 2, extendPacket3 0x34203421343001e⟩,
      ⟨1, 4, extendPacket3 0x10970000⟩,
      ⟨1, 5, extendPacket3 0xc08⟩,
      ⟨1, 6, extendPacket3 0x3d40c16⟩,
      ⟨2, 4, extendPacket3 0x3420342001e1140⟩,
      ⟨2, 5, extendPacket3 0x61c⟩,
      ⟨2, 6, extendPacket3 0x44084408135d0602⟩,
      ⟨4, 5, extendPacket3 0x1c9⟩,
      ⟨4, 6, extendPacket3 0x10890000⟩,
      ⟨5, 6, extendPacket3 0xa14⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x820082001e00be, extendPacket3 0xa000a00660026, extendPacket3 0x22222222208a208a⟩,
      ⟨extendPacket3 0x1e001e000e0027, extendPacket3 0x660066006e0063, extendPacket3 0x61806180001e0a0a⟩,
      ⟨extendPacket3 0xcb00cb001a0082, extendPacket3 0x7000700740068, extendPacket3 0x33003310c22222⟩,
      ⟨extendPacket3 0xea00ea000a0023, extendPacket3 0xe000e007c0071, extendPacket3 0x4224422400660033⟩,
      ⟨extendPacket3 0xdb00db004400ec, extendPacket3 0xf000f00020006, extendPacket3 0x285028530304830⟩,
      ⟨extendPacket3 0xe300e3001e00fc, extendPacket3 0x1300130066000e, extendPacket3 0x483048300000408c⟩,
      ⟨extendPacket3 0x510051001e006d, extendPacket3 0x2100210066000f, extendPacket3 0x4b004b000000002d⟩], [
      ⟨0, 1, extendPacket3 0x67de67de00002b57⟩,
      ⟨0, 2, extendPacket3 0x208a208a00002143⟩,
      ⟨0, 3, extendPacket3 0x409f409f000001d7⟩,
      ⟨0, 4, extendPacket3 0x4408440800001089⟩,
      ⟨0, 5, extendPacket3 0x3420342000007d5⟩,
      ⟨0, 6, extendPacket3 0x7cb⟩,
      ⟨1, 2, extendPacket3 0x275f275f23742b49⟩,
      ⟨1, 3, extendPacket3 0x342034203fe6280⟩,
      ⟨1, 4, extendPacket3 0x2ab42ab4003410a3⟩,
      ⟨1, 5, extendPacket3 0x948094830370a14⟩,
      ⟨1, 6, extendPacket3 0x2a802a8033e32b49⟩,
      ⟨2, 3, extendPacket3 0x208a208a000001c9⟩,
      ⟨2, 4, extendPacket3 0x2403240300000000⟩,
      ⟨2, 5, extendPacket3 0x23c823c8000001d7⟩,
      ⟨2, 6, extendPacket3 0x40814081135d0000⟩,
      ⟨3, 4, extendPacket3 0x3d40000⟩,
      ⟨3, 5, extendPacket3 0x602⟩,
      ⟨3, 6, extendPacket3 0x602⟩,
      ⟨4, 5, extendPacket3 0xa0a0a0a0000001e⟩,
      ⟨4, 6, extendPacket3 0x10890000⟩,
      ⟨5, 6, extendPacket3 0x34203420000001e⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x92009200820028, extendPacket3 0x20002000c0054, extendPacket3 0x2222222222225280⟩,
      ⟨extendPacket3 0x49004900a30092, extendPacket3 0xd000d00050060, extendPacket3 0x2094209430032222⟩,
      ⟨extendPacket3 0x50005000540003, extendPacket3 0x180018000a0061, extendPacket3 0xa140a14120c3003⟩,
      ⟨extendPacket3 0x70007006500b5, extendPacket3 0x730073000b0003, extendPacket3 0x48034803002d6018⟩,
      ⟨extendPacket3 0xa300a3008200a5, extendPacket3 0x30003000c000b, extendPacket3 0x3300330000002d⟩,
      ⟨extendPacket3 0xfa00fa008200d8, extendPacket3 0x60006000c000c, extendPacket3 0x4092409200002094⟩], [
      ⟨0, 1, extendPacket3 0x3680368302943f7⟩,
      ⟨0, 2, extendPacket3 0x6482648210971140⟩,
      ⟨0, 3, extendPacket3 0x1e001e109701d7⟩,
      ⟨0, 4, extendPacket3 0x4a8b4a8b00000000⟩,
      ⟨0, 5, extendPacket3 0x4081408100001097⟩,
      ⟨0, 6, extendPacket3 0x4970497000001c9⟩,
      ⟨1, 2, extendPacket3 0x208a208a03e06357⟩,
      ⟨1, 3, extendPacket3 0x20a020be⟩,
      ⟨1, 4, extendPacket3 0x1e001e00004214⟩,
      ⟨1, 5, extendPacket3 0xa0a0a0a00000a20⟩,
      ⟨1, 6, extendPacket3 0x342034200004834⟩,
      ⟨2, 3, extendPacket3 0x20942094002a01d7⟩,
      ⟨2, 4, extendPacket3 0x1089⟩,
      ⟨2, 5, extendPacket3 0x61c⟩,
      ⟨2, 6, extendPacket3 0x44164416000007cb⟩,
      ⟨3, 4, extendPacket3 0xa140a1400000000⟩,
      ⟨4, 5, extendPacket3 0xa0a0a0a0000061c⟩,
      ⟨4, 6, extendPacket3 0xa140a1400000602⟩,
      ⟨5, 6, extendPacket3 0xa14⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x56005600c60095, extendPacket3 0x520052000e0013, extendPacket3 0x140a140a001e0078⟩,
      ⟨extendPacket3 0x17001700a70079, extendPacket3 0x7b007b00170015, extendPacket3 0xa0a0a0a004b20c1⟩,
      ⟨extendPacket3 0xb300b300610085, extendPacket3 0xb000b0019001b, extendPacket3 0x60606060055002d⟩,
      ⟨extendPacket3 0xaa00aa00c600f8, extendPacket3 0x1e001e000e001c, extendPacket3 0x1806180600002094⟩], [
      ⟨0, 1, extendPacket3 0x35c035c135d2143⟩,
      ⟨0, 2, extendPacket3 0x14001400109701c9⟩,
      ⟨0, 3, extendPacket3 0x141e141e109701d7⟩,
      ⟨0, 4, extendPacket3 0xa0a0a0a00000000⟩,
      ⟨0, 6, extendPacket3 0x50085008534a0000⟩,
      ⟨1, 2, extendPacket3 0x342034200000000⟩,
      ⟨1, 3, extendPacket3 0x2a002a135d20be⟩,
      ⟨1, 4, extendPacket3 0x208a208a03ca1140⟩,
      ⟨1, 5, extendPacket3 0x1e001e00000000⟩,
      ⟨1, 6, extendPacket3 0x53540000⟩,
      ⟨2, 3, extendPacket3 0x1e001e001e01d7⟩,
      ⟨2, 4, extendPacket3 0x2e092e0903ca1140⟩,
      ⟨2, 6, extendPacket3 0x44164416135d0000⟩,
      ⟨3, 4, extendPacket3 0x1e001e03d40000⟩,
      ⟨3, 6, extendPacket3 0x2a002a00000000⟩,
      ⟨4, 5, extendPacket3 0xa0a0a0a00000000⟩,
      ⟨4, 6, extendPacket3 0xa140a1400000000⟩,
      ⟨5, 6, extendPacket3 0x1e001e00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606
