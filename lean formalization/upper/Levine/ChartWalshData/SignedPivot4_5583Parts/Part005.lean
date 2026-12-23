import Levine.ChartWalshData.SignedPivot4_5583Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5583 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5583 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5583 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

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

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x91009100910091001200180016001e], 7, ![
    ⟨extendPacket2 0x6200620062006200a1005900a10059, extendPacket2 0x6d026d026d026d02403120c1403120c1⟩,
    ⟨extendPacket2 0xb400b400b400b4000400e200d2002a, extendPacket2 0x6d086d086d086d087878790278721882⟩,
    ⟨extendPacket2 0x4800480048004800c800fc00c80034, extendPacket2 0x75807580758075806180188861807908⟩,
    ⟨extendPacket2 0x1100110011001100d2002000200020, extendPacket2 0x55415541554155417872016401640164⟩,
    ⟨extendPacket2 0x20002000200020002000f8003400f8, extendPacket2 0x164016401640164016460f0790860f0⟩,
    ⟨extendPacket2 0x400040004000400040004000400040, extendPacket2 0xa000a000a000a000a000a000a000a00⟩,
    ⟨extendPacket2 0xb000b000b000b00080008000800080, extendPacket2 0x15701570157015701400140014001400⟩], [
    ⟨16, [
      ⟨extendPacket2 0x4800480048004800d2005900d2001e, extendPacket2 0x40004000400040008000100020006, extendPacket2 0x5500550055005500285020c14830208a⟩,
      ⟨extendPacket2 0x11001100110011001a001e001a000a, extendPacket2 0x8000800080008000c00060006000a, extendPacket2 0x414141414141414108a2208a08a208a2⟩,
      ⟨extendPacket2 0x8f008f008f008f001e004300810014, extendPacket2 0xf000f000f000f000e00130009000c, extendPacket2 0x4b004b004b004b208a003341142828⟩,
      ⟨extendPacket2 0xdc00dc00dc00dc00490004000e001e, extendPacket2 0x1600160016001600150014001e0006, extendPacket2 0x10a410a410a410a40055007801860000⟩,
      ⟨extendPacket2 0x85008500850085004d005900d2001e, extendPacket2 0x1a001a001a001a0017000100020006, extendPacket2 0x2d002d002d002d002d000000000000⟩,
      ⟨extendPacket2 0x1b001b001b001b00d2005900d2001e, extendPacket2 0x1d001d001d001d0008000100020006, extendPacket2 0x4830483048304830000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x19f019f019f019f002f01530034204c⟩,
      ⟨0, 2, extendPacket2 0x4a814a814a814a8100000000411400c6⟩,
      ⟨0, 3, extendPacket2 0x65506550655065500034013240ac208a⟩,
      ⟨0, 4, extendPacket2 0x49b049b049b049b007a20df00340000⟩,
      ⟨1, 2, extendPacket2 0x1a9b1a9b1a9b1a9b2ad5208a41140a0a⟩,
      ⟨1, 3, extendPacket2 0x4e006120be0a6b⟩,
      ⟨1, 4, extendPacket2 0x1ca01ca01ca01ca004e201300130000⟩,
      ⟨2, 3, extendPacket2 0x208a208a208a208a0000006120ad0a6b⟩,
      ⟨2, 4, extendPacket2 0x116f116f116f116f000000990b860000⟩,
      ⟨3, 4, extendPacket2 0x340034003400340000000000270000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x42004200420042000400dc00c80047, extendPacket2 0x110011001100110002000c00040007, extendPacket2 0x66006600660066007811446180004b⟩,
      ⟨extendPacket2 0xa000a000a000a008100d80049004d, extendPacket2 0x1500150015001500110018000d000d, extendPacket2 0x660066006600660055411420c1002d⟩,
      ⟨extendPacket2 0x420042004200420085008100dc004a, extendPacket2 0x1100110011001100130019001c002a, extendPacket2 0x2d005511440066⟩,
      ⟨extendPacket2 0x42004200420042000400db00db0047, extendPacket2 0x110011001100110002002b002f0007, extendPacket2 0x500550050000⟩], [
      ⟨0, 1, extendPacket2 0x1b548134e12a13⟩,
      ⟨0, 2, extendPacket2 0x110e110e110e110e0000000040ac0bc0⟩,
      ⟨0, 3, extendPacket2 0x31843184318431840000000040ac016d⟩,
      ⟨0, 4, extendPacket2 0x7a005500340000⟩,
      ⟨0, 5, extendPacket2 0x5540bf00c6⟩,
      ⟨1, 2, extendPacket2 0x15956001208a⟩,
      ⟨1, 3, extendPacket2 0x3420ad0a3e⟩,
      ⟨1, 4, extendPacket2 0x4e412034d50000⟩,
      ⟨1, 5, extendPacket2 0x541814190093⟩,
      ⟨2, 3, extendPacket2 0x21402140214021400000005501ab0a3e⟩,
      ⟨2, 4, extendPacket2 0x340034003400340000000021060000⟩,
      ⟨3, 4, extendPacket2 0x270000⟩,
      ⟨3, 5, extendPacket2 0x5500270034⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x200020002000200440047004700d2, extendPacket2 0x310031003100310022000700130012, extendPacket2 0x660066006600660078004b004b3030⟩,
      ⟨extendPacket2 0x4a004a004a004a000900850014008b, extendPacket2 0x350035003500350035000d00180013, extendPacket2 0x660066006600660055002d30480033⟩,
      ⟨extendPacket2 0x2000200020002000d008200130013, extendPacket2 0x310031003100310037002a002b002b, extendPacket2 0x2d006630033003⟩], [
      ⟨0, 1, extendPacket2 0x1b019f742c1e00⟩,
      ⟨0, 2, extendPacket2 0x110e110e110e110e0034204641200b06⟩,
      ⟨0, 3, extendPacket2 0x3184318431843184000021ed00612121⟩,
      ⟨0, 4, extendPacket2 0x7a000001ab2019⟩,
      ⟨0, 5, extendPacket2 0x204600132019⟩,
      ⟨1, 2, extendPacket2 0x4e208a60010000⟩,
      ⟨1, 3, extendPacket2 0x202720eb140a⟩,
      ⟨1, 4, extendPacket2 0x4e0000140a140a⟩,
      ⟨1, 5, extendPacket2 0x20133493140a⟩,
      ⟨2, 3, extendPacket2 0x2140214021402140000000ad21210000⟩,
      ⟨2, 4, extendPacket2 0x340034003400340000000021060000⟩,
      ⟨3, 4, extendPacket2 0x1ab0000⟩,
      ⟨3, 5, extendPacket2 0x3400000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583
