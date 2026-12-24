import Levine.ChartWalshData.SignedPivot4_4678Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4678 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4678 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4678 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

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

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x52001400a40048], 7, ![
    ⟨extendPacket2 0x71006100110031, extendPacket2 0x4005401155415401⟩,
    ⟨extendPacket2 0xd400c200e200ca, extendPacket2 0x4808560257422982⟩,
    ⟨extendPacket2 0x80008000800dc, extendPacket2 0x7f807f807f803788⟩,
    ⟨extendPacket2 0xc2004000400048, extendPacket2 0x5602140414046b84⟩,
    ⟨extendPacket2 0x20002000d40020, extendPacket2 0x140014048080140⟩,
    ⟨extendPacket2 0x5000d400500058, extendPacket2 0x1410480814106b90⟩,
    ⟨extendPacket2 0xa000a000a000a0, extendPacket2 0x2520252025202520⟩], [
    ⟨16, [
      ⟨extendPacket2 0xf4002100110016, extendPacket2 0x12000900010006, extendPacket2 0x484844111441140a⟩,
      ⟨extendPacket2 0x46002800080011, extendPacket2 0x2a001400040011, extendPacket2 0xa0a66001e001441⟩,
      ⟨extendPacket2 0x70006000270007, extendPacket2 0x30001800130017, extendPacket2 0x55011440a0a004b⟩,
      ⟨extendPacket2 0x1000100010016, extendPacket2 0x31001900290006, extendPacket2 0x4114005500550000⟩,
      ⟨extendPacket2 0x17001700260016, extendPacket2 0x3b003b003a0006, extendPacket2 0x3480303001e0000⟩,
      ⟨extendPacket2 0x1f000300110016, extendPacket2 0x3f004300010006, extendPacket2 0x4b300300000000⟩,
      ⟨extendPacket2 0x5002100110016, extendPacket2 0x43000900010006, extendPacket2 0x505000000000000⟩], [
      ⟨0, 1, extendPacket2 0x4806120402821097⟩,
      ⟨0, 2, extendPacket2 0x4b6128285c6054ab⟩,
      ⟨0, 3, extendPacket2 0x408b442d05570000⟩,
      ⟨0, 4, extendPacket2 0x5417a40c81420⟩,
      ⟨0, 5, extendPacket2 0x4b7480305570000⟩,
      ⟨0, 6, extendPacket2 0x5408b00000000⟩,
      ⟨1, 2, extendPacket2 0x475b6a210a490d41⟩,
      ⟨1, 3, extendPacket2 0x420916a204b70000⟩,
      ⟨1, 4, extendPacket2 0x96816a202c1017e⟩,
      ⟨1, 5, extendPacket2 0x408b480304b70000⟩,
      ⟨1, 6, extendPacket2 0x554b00000000⟩,
      ⟨2, 3, extendPacket2 0xc3a0000092b4803⟩,
      ⟨2, 4, extendPacket2 0x55222224803017e⟩,
      ⟨2, 5, extendPacket2 0x9680362092b0000⟩,
      ⟨2, 6, extendPacket2 0x1742240600000000⟩,
      ⟨3, 4, extendPacket2 0x28200000c3f0000⟩,
      ⟨3, 6, extendPacket2 0x7d0000000000000⟩,
      ⟨4, 5, extendPacket2 0x1e000000c3f0000⟩,
      ⟨5, 6, extendPacket2 0x15c0000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e002900180027, extendPacket2 0xe000d002c0007, extendPacket2 0x6180209461804209⟩,
      ⟨extendPacket2 0x51004100090021, extendPacket2 0x110011002d0029, extendPacket2 0x4141414102854411⟩,
      ⟨extendPacket2 0x280009002e0006, extendPacket2 0x14001d003e002e, extendPacket2 0x6600005560060618⟩,
      ⟨extendPacket2 0x21001e00130027, extendPacket2 0x210026004b0007, extendPacket2 0x4411618003030000⟩,
      ⟨extendPacket2 0x29002900180027, extendPacket2 0x25000d002c0007, extendPacket2 0x285000000000000⟩,
      ⟨extendPacket2 0x9002900180027, extendPacket2 0x35000d002c0007, extendPacket2 0x55000000000000⟩], [
      ⟨0, 1, extendPacket2 0x459f4015⟩,
      ⟨0, 2, extendPacket2 0x7d061cb298b06ab⟩,
      ⟨0, 3, extendPacket2 0x408b04f4408b⟩,
      ⟨0, 4, extendPacket2 0x408e409a4d540000⟩,
      ⟨0, 5, extendPacket2 0x408b000001a34015⟩,
      ⟨0, 6, extendPacket2 0x21030000⟩,
      ⟨1, 2, extendPacket2 0x23c229c822220635⟩,
      ⟨1, 3, extendPacket2 0x4a81420904f40000⟩,
      ⟨1, 4, extendPacket2 0x4803062400430000⟩,
      ⟨1, 5, extendPacket2 0x4a810282021c⟩,
      ⟨1, 6, extendPacket2 0x2820000⟩,
      ⟨2, 3, extendPacket2 0x29c823c200004209⟩,
      ⟨2, 4, extendPacket2 0x2b4a036221030000⟩,
      ⟨2, 5, extendPacket2 0x7d023c20000021c⟩,
      ⟨3, 4, extendPacket2 0x54604b70000⟩,
      ⟨4, 5, extendPacket2 0x552000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8000800190001, extendPacket2 0x4000400050039, extendPacket2 0x1e001e0020c10055⟩,
      ⟨extendPacket2 0x160016002f0026, extendPacket2 0xa00220017003e, extendPacket2 0x1e001e000483001e⟩,
      ⟨extendPacket2 0x8000800020017, extendPacket2 0x40004004a003f, extendPacket2 0x2442004b⟩], [
      ⟨0, 1, extendPacket2 0x4304b7⟩,
      ⟨0, 2, extendPacket2 0x514408b⟩,
      ⟨0, 3, extendPacket2 0x9e⟩,
      ⟨0, 4, extendPacket2 0x5570000⟩,
      ⟨0, 5, extendPacket2 0x9e⟩,
      ⟨0, 6, extendPacket2 0x31940000⟩,
      ⟨1, 2, extendPacket2 0x5c23562920e30d41⟩,
      ⟨1, 3, extendPacket2 0x4a8100000043021c⟩,
      ⟨1, 4, extendPacket2 0x4301e0⟩,
      ⟨1, 5, extendPacket2 0x5ea10000021c⟩,
      ⟨1, 6, extendPacket2 0x430000⟩,
      ⟨2, 3, extendPacket2 0x5629000021034015⟩,
      ⟨2, 4, extendPacket2 0x1a301e0⟩,
      ⟨2, 5, extendPacket2 0x480300000816⟩,
      ⟨2, 6, extendPacket2 0x21030000⟩,
      ⟨3, 6, extendPacket2 0x15830000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678
