import Levine.ChartWalshData.SignedPivot3_1165Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x1e001e001e001e001c000e0007000c], 6, ![
    ⟨extendPacket2 0x190019001900190019007100250071, extendPacket2 0x2ae12ae12ae12ae12ae17c612c697c61⟩,
    ⟨extendPacket2 0x2a002a002a002a0042002a00160042, extendPacket2 0x18a218a218a218a24e2218a21e2a4e22⟩,
    ⟨extendPacket2 0x540054005400540054003c0068003c, extendPacket2 0x50085008500850085008068856800688⟩,
    ⟨extendPacket2 0x400040004000400040004000400040, extendPacket2 0x28442844284428442844284428442844⟩,
    ⟨extendPacket2 0x380038003800380038005000500050, extendPacket2 0x7ef07ef07ef07ef07ef0287028702870⟩,
    ⟨extendPacket2 0x600060006000600060006000600060, extendPacket2 0x29002900290029002900290029002900⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2a002a002a002a0002002a001d001e, extendPacket2 0x2000200020002000a000200150026, extendPacket2 0x8a208a208a208a2442208a24209208a⟩,
      ⟨extendPacket2 0x59005900590059001b0016001e0013, extendPacket2 0x9000900090009000b00060026002b, extendPacket2 0x2850285028502854803140a61803300⟩,
      ⟨extendPacket2 0x140014001400140014001b00150003, extendPacket2 0xc000c000c000c000c000b00310033, extendPacket2 0x484848484848484848484c8024091122⟩,
      ⟨extendPacket2 0xd000d000d000d0021000d0018000c, extendPacket2 0xd000d000d000d0011000d003c0034, extendPacket2 0x2d002d002d002d44115028078002a8⟩,
      ⟨extendPacket2 0x12001200120012000c002a001d001e, extendPacket2 0x120012001200120034000200150026, extendPacket2 0x42424242424242420078000000000000⟩], [
      ⟨0, 1, extendPacket2 0x1bbc1bbc1bbc1bbc04475df00bc0045e⟩,
      ⟨0, 2, extendPacket2 0x190d190d190d190d09244408651d2714⟩,
      ⟨0, 3, extendPacket2 0xbc00bc00bc00bc00971140a04883830⟩,
      ⟨0, 4, extendPacket2 0x2440244024402440055000028021d2e⟩,
      ⟨0, 5, extendPacket2 0x660000006d0066⟩,
      ⟨1, 2, extendPacket2 0x50315031503150310000043a408006ba⟩,
      ⟨1, 3, extendPacket2 0x10291029102910290d50097109490239⟩,
      ⟨1, 4, extendPacket2 0x104f104f104f104f0421000000000667⟩,
      ⟨1, 5, extendPacket2 0x4029000021150000⟩,
      ⟨2, 3, extendPacket2 0x5057505750575057401a008a02820000⟩,
      ⟨2, 4, extendPacket2 0x5002500250025002401a000040800088⟩,
      ⟨2, 5, extendPacket2 0x401a000042020000⟩,
      ⟨3, 5, extendPacket2 0x9420942⟩,
      ⟨4, 5, extendPacket2 0x33000009240924⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x19001900190019001900210016000d, extendPacket2 0x1000100010001000100110002000d, extendPacket2 0x2a802a802a802a802a804411140a5280⟩,
      ⟨extendPacket2 0x210021002100210016000b000d0012, extendPacket2 0x1100110011001100060013000d0012, extendPacket2 0x44114411441144111e004c8010896600⟩,
      ⟨extendPacket2 0xb000b000b000b000f001d001b001f, extendPacket2 0x1300130013001300070015000f001f, extendPacket2 0x48034803480348030483108904833480⟩,
      ⟨extendPacket2 0x6000600060006000300060016000d, extendPacket2 0x1e001e001e001e0033001e0002000d, extendPacket2 0x6180618061806183003181800000000⟩,
      ⟨extendPacket2 0x1e001e001e001e001900210016000d, extendPacket2 0x26002600260026000100110002000d, extendPacket2 0x208a208a208a208a0000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x2d702d702d702d742985df0120b5940⟩,
      ⟨0, 2, extendPacket2 0x23a423a423a423a45b97099d060a6724⟩,
      ⟨0, 3, extendPacket2 0x2220222022202220000103004886c0a⟩,
      ⟨0, 4, extendPacket2 0xf160f160f160f162507103000005002⟩,
      ⟨0, 5, extendPacket2 0x28a228a228a228a22831000000000000⟩,
      ⟨1, 2, extendPacket2 0x5002500250025002500200b9108202b1⟩,
      ⟨1, 3, extendPacket2 0x1029102910291029000009c810820b48⟩,
      ⟨1, 4, extendPacket2 0x145f145f145f145f5002103000000000⟩,
      ⟨1, 5, extendPacket2 0x382b382b382b382b682b000000000000⟩,
      ⟨2, 3, extendPacket2 0x101a101a101a101a0000008a00000000⟩,
      ⟨2, 4, extendPacket2 0x14391439143914395002003300000282⟩,
      ⟨2, 5, extendPacket2 0x101a101a101a101a5002000000000000⟩,
      ⟨3, 4, extendPacket2 0x4100410041004100000003300000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7000700070007005900110065001d, extendPacket2 0x270027002700270009002100090015, extendPacket2 0x30303030303030302855500002d1089⟩,
      ⟨extendPacket2 0x1300130013001300180007000b0011, extendPacket2 0x2b002b002b002b0038002700170021, extendPacket2 0x3030303030303030780484800331441⟩,
      ⟨extendPacket2 0x70007000700070001000a0006001c, extendPacket2 0x270027002700270039002a001a002c, extendPacket2 0x5051980001e04c8⟩,
      ⟨extendPacket2 0x70007000700070059001c0065001d, extendPacket2 0x270027002700270009002c00090015, extendPacket2 0x4c800000000⟩], [
      ⟨0, 1, extendPacket2 0x214021402140214021407800000b0b48⟩,
      ⟨0, 2, extendPacket2 0xb350b350b350b3500004d2c000b16dd⟩,
      ⟨0, 3, extendPacket2 0x21102110211021109421d48006d0d7a⟩,
      ⟨0, 4, extendPacket2 0x6c5000000551001⟩,
      ⟨0, 5, extendPacket2 0x660066006600660bf3094200001001⟩,
      ⟨1, 2, extendPacket2 0x33003300330033000000b9000b0000⟩,
      ⟨1, 3, extendPacket2 0x942094209420942097109c8005e0971⟩,
      ⟨1, 4, extendPacket2 0x6d0000⟩,
      ⟨1, 5, extendPacket2 0x28312831283128312831211500000000⟩,
      ⟨2, 3, extendPacket2 0x8a00000088⟩,
      ⟨2, 4, extendPacket2 0x330088⟩,
      ⟨2, 5, extendPacket2 0x9170917091709170000000000000088⟩,
      ⟨3, 4, extendPacket2 0x66000000550000⟩,
      ⟨3, 5, extendPacket2 0x9420942094209420055094200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1f001f001f001f000d001a0068000f, extendPacket2 0x1f001f001f001f000d003200040007, extendPacket2 0x4c804c804c804c8028510c252802442⟩,
      ⟨extendPacket2 0xc000c000c000c000e000c00080002, extendPacket2 0x34003400340034003e00340024000a, extendPacket2 0x4c804c804c804c8018601987f802442⟩,
      ⟨extendPacket2 0x1f001f001f001f001700010005000f, extendPacket2 0x1f001f001f001f003f003900290007, extendPacket2 0x30311112d000000⟩,
      ⟨extendPacket2 0x1f001f001f001f000d00170068000f, extendPacket2 0x1f001f001f001f000d003f00040007, extendPacket2 0x4b00000000⟩], [
      ⟨0, 1, extendPacket2 0x9840984098409842ec710ef0bc0020a⟩,
      ⟨0, 2, extendPacket2 0x101a101a101a101a000009fb27142772⟩,
      ⟨0, 3, extendPacket2 0x9e209e209e209e2006619722c8a2578⟩,
      ⟨0, 4, extendPacket2 0x140a140a140a140a06c5103000000000⟩,
      ⟨0, 5, extendPacket2 0xc600c600c600c60bf3094209420000⟩,
      ⟨1, 2, extendPacket2 0x40184018401840180000008a00000033⟩,
      ⟨1, 3, extendPacket2 0x19581958195819580055008a09490033⟩,
      ⟨1, 4, extendPacket2 0x44084408440844080000106500000000⟩,
      ⟨1, 5, extendPacket2 0x10291029102910292831000012000000⟩,
      ⟨2, 3, extendPacket2 0x101a101a101a101a0000008a00000000⟩,
      ⟨2, 4, extendPacket2 0x3300000000⟩,
      ⟨2, 5, extendPacket2 0x101a101a101a101a0000091749970000⟩,
      ⟨3, 4, extendPacket2 0x4230423042304230066003300000000⟩,
      ⟨3, 5, extendPacket2 0x55094209420000⟩,
      ⟨4, 5, extendPacket2 0x4230423042304230000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1165 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1165 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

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

end Levine.ChartWalshPrice.SignedPivot3_1165
