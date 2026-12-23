import Levine.ChartWalshData.SignedPivot3_1281Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x210051, 0x5c002c], 5, ![
    ⟨extendPacket1 0x52002a, extendPacket1 0x403218c2⟩,
    ⟨extendPacket1 0x440074, extendPacket1 0x5e785f08⟩,
    ⟨extendPacket1 0x500011, extendPacket1 0x26545501⟩,
    ⟨extendPacket1 0x210028, extendPacket1 0x54717ea4⟩,
    ⟨extendPacket1 0x480078, extendPacket1 0x598058f0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x20002, extendPacket1 0x50009, extendPacket1 0x6600660⟩,
      ⟨extendPacket1 0xc000c, extendPacket1 0x120012, extendPacket1 0x6600660⟩], [
      ⟨0, 1, extendPacket1 0x63506c5⟩,
      ⟨0, 2, extendPacket1 0x790000⟩,
      ⟨0, 3, extendPacket1 0xf0⟩,
      ⟨0, 4, extendPacket1 0x3400c4⟩,
      ⟨1, 2, extendPacket1 0x6530000⟩,
      ⟨1, 3, extendPacket1 0x6a3⟩,
      ⟨1, 4, extendPacket1 0x6530601⟩,
      ⟨3, 4, extendPacket1 0xa2⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x73002a, extendPacket1 0x90001, extendPacket1 0x144110c2⟩,
      ⟨extendPacket1 0x16000e, extendPacket1 0x3001b, extendPacket1 0xa0a408c⟩,
      ⟨extendPacket1 0x50004f, extendPacket1 0x40007, extendPacket1 0x2244004b⟩,
      ⟨extendPacket1 0x14004d, extendPacket1 0x6000e, extendPacket1 0x78005005⟩,
      ⟨extendPacket1 0x46002a, extendPacket1 0x70001, extendPacket1 0x1e0000⟩,
      ⟨extendPacket1 0x21002a, extendPacket1 0x80001, extendPacket1 0x44110000⟩], [
      ⟨0, 1, extendPacket1 0x5e944146⟩,
      ⟨0, 2, extendPacket1 0x40bf09d3⟩,
      ⟨0, 3, extendPacket1 0x40d9104d⟩,
      ⟨1, 2, extendPacket1 0x3a6f581c⟩,
      ⟨1, 3, extendPacket1 0x10c401ab⟩,
      ⟨1, 4, extendPacket1 0x4029⟩,
      ⟨2, 3, extendPacket1 0x19f⟩,
      ⟨3, 4, extendPacket1 0xc4⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x480074, extendPacket1 0x100002, extendPacket1 0x19804b00⟩,
      ⟨extendPacket1 0xe003b, extendPacket1 0x170005, extendPacket1 0x1984803⟩,
      ⟨extendPacket1 0x440013, extendPacket1 0x2000d, extendPacket1 0x18180303⟩], [
      ⟨0, 1, extendPacket1 0x4d4114⟩,
      ⟨0, 2, extendPacket1 0x790000⟩,
      ⟨0, 3, extendPacket1 0xa12⟩,
      ⟨0, 4, extendPacket1 0x1800000⟩,
      ⟨1, 2, extendPacket1 0x2b4b06⟩,
      ⟨1, 3, extendPacket1 0xa12⟩,
      ⟨1, 4, extendPacket1 0x199e0000⟩,
      ⟨2, 3, extendPacket1 0x109⟩,
      ⟨2, 4, extendPacket1 0x1800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 1281 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1281 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 1281 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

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

end Levine.ChartWalshPrice.SignedPivot3_1281
