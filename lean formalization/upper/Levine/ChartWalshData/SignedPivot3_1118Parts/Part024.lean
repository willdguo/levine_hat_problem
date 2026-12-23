import Levine.ChartWalshData.SignedPivot3_1118Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot3_1118

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x1a001a0021004e], 6, ![
    ⟨extendPacket2 0x61006100520069, extendPacket2 0x5201520160422d81⟩,
    ⟨extendPacket2 0x3c003c00440052, extendPacket2 0x68806887e686042⟩,
    ⟨extendPacket2 0x5200520008003c, extendPacket2 0x604260427f800688⟩,
    ⟨extendPacket2 0x20002000500020, extendPacket2 0x144014406240144⟩,
    ⟨extendPacket2 0x40004000610048, extendPacket2 0x610061052017990⟩,
    ⟨extendPacket2 0x78007800400078, extendPacket2 0x78e078e0061078e0⟩], [
    ⟨16, [
      ⟨extendPacket2 0xf000f0016001b, extendPacket2 0x700070003000b, extendPacket2 0x244224420a0a0483⟩,
      ⟨extendPacket2 0x1c001c00080021, extendPacket2 0xa000a00040011, extendPacket2 0x348034861804411⟩,
      ⟨extendPacket2 0x720072004c001a, extendPacket2 0xc000c00060012, extendPacket2 0x6006600601e010c2⟩,
      ⟨extendPacket2 0x1d001d00020001, extendPacket2 0x13001300090019, extendPacket2 0x4209420922225050⟩,
      ⟨extendPacket2 0x100010014001b, extendPacket2 0x190019000a000b, extendPacket2 0x505050548480000⟩], [
      ⟨0, 1, extendPacket2 0x2190219482f657b⟩,
      ⟨0, 2, extendPacket2 0x627e627e60010000⟩,
      ⟨0, 3, extendPacket2 0x31d031d604b2483⟩,
      ⟨0, 4, extendPacket2 0x7481⟩,
      ⟨1, 2, extendPacket2 0x6666666601e60000⟩,
      ⟨1, 3, extendPacket2 0x57a057a0a396172⟩,
      ⟨1, 4, extendPacket2 0x6a906a900003003⟩,
      ⟨2, 3, extendPacket2 0x6067606700000000⟩,
      ⟨2, 4, extendPacket2 0x4045404500000000⟩,
      ⟨3, 4, extendPacket2 0x104010400001030⟩,
      ⟨4, 5, extendPacket2 0xce00ce00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x13001300460007, extendPacket2 0xd000d000b0007, extendPacket2 0x303030318060a41⟩,
      ⟨extendPacket2 0x210021001a001c, extendPacket2 0x1100110025000c, extendPacket2 0x44114411198004c8⟩,
      ⟨extendPacket2 0x120012000c001d, extendPacket2 0x14001400260015, extendPacket2 0x6600660001981089⟩,
      ⟨extendPacket2 0xe000e000e0006, extendPacket2 0x1e001e002f001e, extendPacket2 0x21122112001e1e00⟩], [
      ⟨0, 1, extendPacket2 0x42924292629c45f1⟩,
      ⟨0, 2, extendPacket2 0x4023402323970208⟩,
      ⟨0, 3, extendPacket2 0x4141414100002802⟩,
      ⟨0, 4, extendPacket2 0x443b443b425c5c83⟩,
      ⟨0, 5, extendPacket2 0xce00ce02d70000⟩,
      ⟨1, 2, extendPacket2 0x666666663b960000⟩,
      ⟨1, 3, extendPacket2 0x162016210892140⟩,
      ⟨1, 4, extendPacket2 0x2b102b146c01089⟩,
      ⟨1, 5, extendPacket2 0x8c20000⟩,
      ⟨2, 3, extendPacket2 0x600160010a150208⟩,
      ⟨2, 4, extendPacket2 0x423a423a00000208⟩,
      ⟨3, 4, extendPacket2 0x37b037b00001089⟩,
      ⟨3, 5, extendPacket2 0x29d0000⟩,
      ⟨4, 5, extendPacket2 0xce00ce16880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x190019001e0011, extendPacket2 0x21002100070021, extendPacket2 0x2a802a80410a1441⟩,
      ⟨extendPacket2 0x2a002a001c002a, extendPacket2 0x240024000e0022, extendPacket2 0x8a208a2034808a2⟩,
      ⟨extendPacket2 0x1600160012000a, extendPacket2 0x2600260021002a, extendPacket2 0xa0a0a0a42421860⟩,
      ⟨extendPacket2 0x50005001e000b, extendPacket2 0x2b002b00070033, extendPacket2 0x2828282800000483⟩], [
      ⟨0, 1, extendPacket2 0x423a423a004a657b⟩,
      ⟨0, 2, extendPacket2 0x410b0000⟩,
      ⟨0, 3, extendPacket2 0x423a423a00002802⟩,
      ⟨0, 4, extendPacket2 0x425c7481⟩,
      ⟨0, 5, extendPacket2 0xa800a8408b0000⟩,
      ⟨1, 2, extendPacket2 0x627e627e00660000⟩,
      ⟨1, 3, extendPacket2 0x2190219004a2140⟩,
      ⟨1, 4, extendPacket2 0x46c03003⟩,
      ⟨1, 5, extendPacket2 0x66006610c30000⟩,
      ⟨2, 3, extendPacket2 0x6001600103310000⟩,
      ⟨2, 5, extendPacket2 0xa800a800000000⟩,
      ⟨3, 4, extendPacket2 0x1089⟩,
      ⟨3, 5, extendPacket2 0x8200820000000b9⟩,
      ⟨4, 5, extendPacket2 0x16880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa000a000a0016, extendPacket2 0x2c002c000d0026, extendPacket2 0x1e001e00066140a⟩,
      ⟨extendPacket2 0x400040004000d, extendPacket2 0x3200320022002d, extendPacket2 0x1860186000781221⟩,
      ⟨extendPacket2 0x1800180006000c, extendPacket2 0x380038002b0034, extendPacket2 0x19801980001e0660⟩,
      ⟨extendPacket2 0xa000a000a0017, extendPacket2 0x2c002c000d003f, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x5002500262fa4597⟩,
      ⟨0, 2, extendPacket2 0x22170208⟩,
      ⟨0, 3, extendPacket2 0x5002500200000000⟩,
      ⟨0, 4, extendPacket2 0x425c540b⟩,
      ⟨0, 5, extendPacket2 0x2d70066⟩,
      ⟨1, 2, extendPacket2 0x4045404522710000⟩,
      ⟨1, 3, extendPacket2 0x8ee0173⟩,
      ⟨1, 4, extendPacket2 0x46c010ef⟩,
      ⟨1, 5, extendPacket2 0x820082010a50000⟩,
      ⟨2, 3, extendPacket2 0x414141410a150208⟩,
      ⟨2, 4, extendPacket2 0x208⟩,
      ⟨2, 5, extendPacket2 0xa800a800000000⟩,
      ⟨3, 4, extendPacket2 0x162016200001089⟩,
      ⟨3, 5, extendPacket2 0x8200820029d00b9⟩,
      ⟨4, 5, extendPacket2 0xa800a816880066⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xb000b00180072, extendPacket2 0x350035002c000a, extendPacket2 0x4c804c8078006006⟩,
      ⟨extendPacket2 0x1700170033003b, extendPacket2 0x3f003f00110003, extendPacket2 0x909090930034803⟩,
      ⟨extendPacket2 0x5d005d00770049, extendPacket2 0x3000300130009, extendPacket2 0x1089108948032805⟩,
      ⟨extendPacket2 0x41004100180072, extendPacket2 0x90009002c000a, extendPacket2 0x5005500500000000⟩,
      ⟨extendPacket2 0x7d007d00180072, extendPacket2 0xb000b002c000a, extendPacket2 0x505050500000000⟩], [
      ⟨0, 1, extendPacket2 0x560356035a176943⟩,
      ⟨0, 2, extendPacket2 0x219021960010000⟩,
      ⟨0, 3, extendPacket2 0x1021102160010857⟩,
      ⟨0, 4, extendPacket2 0x6010601629c0000⟩,
      ⟨0, 5, extendPacket2 0x219021960010000⟩,
      ⟨1, 2, extendPacket2 0x46ec46ec18010000⟩,
      ⟨1, 3, extendPacket2 0x47e047e18014127⟩,
      ⟨1, 4, extendPacket2 0x6a906a918010000⟩,
      ⟨1, 5, extendPacket2 0xe890e8918010000⟩,
      ⟨2, 3, extendPacket2 0x4141414100000000⟩,
      ⟨2, 4, extendPacket2 0x4045404500000000⟩,
      ⟨2, 5, extendPacket2 0x4045404500000000⟩,
      ⟨3, 4, extendPacket2 0x162016200000000⟩,
      ⟨3, 5, extendPacket2 0x942094200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1118
