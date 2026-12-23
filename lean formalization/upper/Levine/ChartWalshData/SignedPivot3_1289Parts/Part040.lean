import Levine.ChartWalshData.SignedPivot3_1289Parts.Part039

namespace Levine.ChartWalshPrice.SignedPivot3_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 2 0

def packet6 : Section.Packet :=
  ⟨2, masks 7 2 [0x24002b001a0044], 6, ![
    ⟨extendPacket6 0x11005900590011, extendPacket6 0x5501048104815501⟩,
    ⟨extendPacket6 0x52007c007c0022, extendPacket6 0x4832288828886742⟩,
    ⟨extendPacket6 0x480062002a0008, extendPacket6 0x5180494218c27f80⟩,
    ⟨extendPacket6 0x10006800200020, extendPacket6 0x5450a401240124⟩,
    ⟨extendPacket6 0x34007800780030, extendPacket6 0x790850f050f00170⟩,
    ⟨extendPacket6 0x40004000400074, extendPacket6 0x2e002e002e005708⟩], [
    ⟨16, [
      ⟨extendPacket6 0x11006200050003, extendPacket6 0x10004000b0013, extendPacket6 0x55000942002d0033⟩,
      ⟨extendPacket6 0x520068000a000b, extendPacket6 0x20008000c0017, extendPacket6 0x483010a400660033⟩,
      ⟨extendPacket6 0xb000700010003, extendPacket6 0x7002700190013, extendPacket6 0xc124b4b00550000⟩,
      ⟨extendPacket6 0x1000d000e0003, extendPacket6 0x9002b001e0013, extendPacket6 0x114452ad001e0000⟩,
      ⟨extendPacket6 0xa006200050003, extendPacket6 0xe0004000b0013, extendPacket6 0x66000000000000⟩], [
      ⟨0, 1, extendPacket6 0x4c960000009b139c⟩,
      ⟨0, 2, extendPacket6 0xbc700000315⟩,
      ⟨0, 3, extendPacket6 0x114410bd00000000⟩,
      ⟨0, 4, extendPacket6 0xfd0000⟩,
      ⟨1, 2, extendPacket6 0x340b5a009b1116⟩,
      ⟨1, 3, extendPacket6 0x6610bd00000000⟩,
      ⟨1, 4, extendPacket6 0xa3e0000⟩,
      ⟨2, 3, extendPacket6 0x444a8100000000⟩,
      ⟨2, 4, extendPacket6 0xaf70034⟩,
      ⟨2, 5, extendPacket6 0xc0b0b5a00000000⟩,
      ⟨3, 5, extendPacket6 0x1ab700000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x3000a000f0001, extendPacket6 0x23000c00070019, extendPacket6 0x33000066004b0055⟩,
      ⟨extendPacket6 0x8000400040009, extendPacket6 0x2400120012001d, extendPacket6 0x1980606000780055⟩,
      ⟨extendPacket6 0x19000e000b0001, extendPacket6 0x25001e00150019, extendPacket6 0x2a80600600330000⟩], [
      ⟨0, 1, extendPacket6 0x5d800000009b139c⟩,
      ⟨0, 2, extendPacket6 0x578a000000000315⟩,
      ⟨0, 4, extendPacket6 0xfd0000⟩,
      ⟨1, 2, extendPacket6 0x4b0822c7009b1144⟩,
      ⟨1, 3, extendPacket6 0x283600000000⟩,
      ⟨1, 4, extendPacket6 0x238100000a3e0000⟩,
      ⟨1, 5, extendPacket6 0x601000000000000⟩,
      ⟨2, 3, extendPacket6 0x4a8100000034⟩,
      ⟨2, 4, extendPacket6 0x280200660af70034⟩,
      ⟨2, 5, extendPacket6 0x601000000000000⟩,
      ⟨3, 4, extendPacket6 0x6600000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x25002500530019, extendPacket6 0x110003000d0005, extendPacket6 0x2409240900662a80⟩,
      ⟨extendPacket6 0x660047002f002a, extendPacket6 0x120007000f0006, extendPacket6 0x3030004b004b10c2⟩,
      ⟨extendPacket6 0x77002f005d0002, extendPacket6 0x13000f0013000a, extendPacket6 0x4411300300784242⟩,
      ⟨extendPacket6 0x2e0078007d0031, extendPacket6 0x160010001b0009, extendPacket6 0x208a505000555005⟩,
      ⟨extendPacket6 0x24002100530039, extendPacket6 0x180011000d000d, extendPacket6 0x5050441100002805⟩,
      ⟨extendPacket6 0x76002500530019, extendPacket6 0x1a0003000d0005, extendPacket6 0x66000000000000⟩,
      ⟨extendPacket6 0x6c002500530019, extendPacket6 0x1c0003000d0005, extendPacket6 0x2094000000000000⟩], [
      ⟨0, 1, extendPacket6 0x56150601000043cc⟩,
      ⟨0, 2, extendPacket6 0x404400c91089⟩,
      ⟨0, 3, extendPacket6 0x5002162100001122⟩,
      ⟨0, 4, extendPacket6 0x2208063500c90066⟩,
      ⟨1, 2, extendPacket6 0xb83624c009b13ce⟩,
      ⟨1, 3, extendPacket6 0x6672a300af225a⟩,
      ⟨1, 4, extendPacket6 0x1890aa300c90000⟩,
      ⟨2, 3, extendPacket6 0x19f1a2a00fd091f⟩,
      ⟨2, 4, extendPacket6 0xa0a0a6c00000000⟩,
      ⟨3, 4, extendPacket6 0x2381108900340000⟩,
      ⟨3, 5, extendPacket6 0xc0b00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x420019002a0011, extendPacket6 0xa002100040001, extendPacket6 0x662a8010c25500⟩,
      ⟨extendPacket6 0x5300030056000a, extendPacket6 0xb00350006000e, extendPacket6 0x11220303304810c2⟩,
      ⟨extendPacket6 0x58003b002e0022, extendPacket6 0xc000500160002, extendPacket6 0x41144803208a4242⟩,
      ⟨extendPacket6 0x49001e002a0013, extendPacket6 0xd00060004000b, extendPacket6 0x55618000000303⟩,
      ⟨extendPacket6 0x340019002a001b, extendPacket6 0x1000210004000f, extendPacket6 0x7800000000000483⟩,
      ⟨extendPacket6 0x350019002a0011, extendPacket6 0x19002100040001, extendPacket6 0x2805000000000000⟩], [
      ⟨0, 1, extendPacket6 0x5a2a2802000046d8⟩,
      ⟨0, 2, extendPacket6 0x47030d940000159d⟩,
      ⟨0, 3, extendPacket6 0x1152468a00001122⟩,
      ⟨0, 4, extendPacket6 0x3281060100000066⟩,
      ⟨0, 5, extendPacket6 0x9d00000000⟩,
      ⟨1, 2, extendPacket6 0xa1c290010121144⟩,
      ⟨1, 3, extendPacket6 0x4ac54a8100000653⟩,
      ⟨1, 4, extendPacket6 0x4114000028cb0000⟩,
      ⟨1, 5, extendPacket6 0x280200000000⟩,
      ⟨2, 3, extendPacket6 0x52000000000000⟩,
      ⟨2, 4, extendPacket6 0x1020a0a0000⟩,
      ⟨2, 5, extendPacket6 0xc0b070300000000⟩,
      ⟨3, 4, extendPacket6 0x2397000000000000⟩,
      ⟨3, 5, extendPacket6 0xc0b00000000⟩,
      ⟨4, 5, extendPacket6 0x60100000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x2004d00520008, extendPacket6 0x2a000b00140004, extendPacket6 0x4242002d48307800⟩,
      ⟨extendPacket6 0x9005300770033, extendPacket6 0x2d000d00170003, extendPacket6 0x2d0180600333003⟩,
      ⟨extendPacket6 0x43005d002b003b, extendPacket6 0x30013001d0007, extendPacket6 0x33282848034803⟩,
      ⟨extendPacket6 0x1b003f00520008, extendPacket6 0xf001700140004, extendPacket6 0x40a1300300000000⟩], [
      ⟨0, 1, extendPacket6 0x4c9600000a917080⟩,
      ⟨0, 2, extendPacket6 0x601009d06c81809⟩,
      ⟨0, 3, extendPacket6 0x40d900a9009b0000⟩,
      ⟨0, 4, extendPacket6 0xa940760000⟩,
      ⟨0, 5, extendPacket6 0x4b08000000000000⟩,
      ⟨1, 2, extendPacket6 0x40a9280222932802⟩,
      ⟨1, 3, extendPacket6 0x40fb10bd0a910000⟩,
      ⟨1, 4, extendPacket6 0xa900340000⟩,
      ⟨1, 5, extendPacket6 0x617000000000000⟩,
      ⟨2, 3, extendPacket6 0x520a9700520000⟩,
      ⟨2, 4, extendPacket6 0xa0a00000000⟩,
      ⟨2, 5, extendPacket6 0x788000024090000⟩,
      ⟨3, 4, extendPacket6 0x102040420000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1a000900730028, extendPacket6 0x600390005000c, extendPacket6 0x1980280514414c80⟩,
      ⟨extendPacket6 0x6d0031006a0021, extendPacket6 0x15000900240011, extendPacket6 0x1980500524424411⟩,
      ⟨extendPacket6 0x1a001400330029, extendPacket6 0x6000a00250015, extendPacket6 0x780030030891⟩], [
      ⟨0, 1, extendPacket6 0x5a082802280202d8⟩,
      ⟨0, 2, extendPacket6 0x788000000524f95⟩,
      ⟨0, 3, extendPacket6 0x56aa00004120⟩,
      ⟨0, 4, extendPacket6 0x500200a900004466⟩,
      ⟨0, 5, extendPacket6 0x9d0c0b0000⟩,
      ⟨1, 2, extendPacket6 0x189000000000000⟩,
      ⟨1, 3, extendPacket6 0x500200000601⟩,
      ⟨1, 4, extendPacket6 0x4a81280200000000⟩,
      ⟨1, 5, extendPacket6 0x280200000000⟩,
      ⟨2, 3, extendPacket6 0xa5800000ba1⟩,
      ⟨2, 4, extendPacket6 0xb830000000008b4⟩,
      ⟨2, 5, extendPacket6 0xc0b000010400000⟩,
      ⟨3, 4, extendPacket6 0xcf00000000⟩,
      ⟨3, 5, extendPacket6 0xc9600000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1289
