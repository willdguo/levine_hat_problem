import Levine.ChartWalshData.SignedPivot3_1313Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot3_1313

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0x1b001b000f0025], 6, ![
    ⟨extendPacket3 0x11001100190052, extendPacket3 0x550155012a813612⟩,
    ⟨extendPacket3 0x3c003c002a0061, extendPacket3 0x688068818c20451⟩,
    ⟨extendPacket3 0x2a002a003c0008, extendPacket3 0x18c218c206887f80⟩,
    ⟨extendPacket3 0x60006000600010, extendPacket3 0x5104510451040054⟩,
    ⟨extendPacket3 0x78007800700034, extendPacket3 0x2ed02ed051507908⟩,
    ⟨extendPacket3 0x40004000400040, extendPacket3 0x5020502050205020⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2a002a000f000f, extendPacket3 0x4000400070017, extendPacket3 0x10c210c230480483⟩,
      ⟨extendPacket3 0x440044000a004d, extendPacket3 0x120012002a001e, extendPacket3 0x2850285018060285⟩,
      ⟨extendPacket3 0xd000d00050002, extendPacket3 0x2b002b002d0029, extendPacket3 0x408c408c28050606⟩,
      ⟨extendPacket3 0xa000a0003000f, extendPacket3 0x2c002c00330017, extendPacket3 0x1806180600330000⟩,
      ⟨extendPacket3 0x40004000c000f, extendPacket3 0x32003200340017, extendPacket3 0x6018601800780000⟩], [
      ⟨0, 1, extendPacket3 0x51c051c38bf0017⟩,
      ⟨0, 2, extendPacket3 0x44f444f4008b0282⟩,
      ⟨0, 3, extendPacket3 0x443c443c30370616⟩,
      ⟨0, 4, extendPacket3 0x446e446e00d90616⟩,
      ⟨0, 5, extendPacket3 0x30bc0616⟩,
      ⟨1, 2, extendPacket3 0xc910c9118ec0616⟩,
      ⟨1, 3, extendPacket3 0x51c051c10360017⟩,
      ⟨1, 4, extendPacket3 0x44b044b00520000⟩,
      ⟨1, 5, extendPacket3 0x10640000⟩,
      ⟨2, 3, extendPacket3 0x18af18af10360295⟩,
      ⟨2, 4, extendPacket3 0x840084000d90000⟩,
      ⟨2, 5, extendPacket3 0x588a588a10bd0000⟩,
      ⟨3, 4, extendPacket3 0x17⟩,
      ⟨3, 5, extendPacket3 0x17⟩,
      ⟨4, 5, extendPacket3 0x2010201000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x70007002a0008, extendPacket3 0x7000700020004, extendPacket3 0x4b004b10c24b00⟩,
      ⟨extendPacket3 0x9000900090007, extendPacket3 0x19001900190013, extendPacket3 0x55005508c44b00⟩,
      ⟨extendPacket3 0xe000e00060008, extendPacket3 0x1e001e001e0004, extendPacket3 0x1e001e18060000⟩], [
      ⟨0, 1, extendPacket3 0x153b153b18ec0000⟩,
      ⟨0, 2, extendPacket3 0x1027102700005a08⟩,
      ⟨0, 3, extendPacket3 0x1027102710360000⟩,
      ⟨0, 4, extendPacket3 0x4190419000013a0⟩,
      ⟨1, 2, extendPacket3 0x1075107508034b2a⟩,
      ⟨1, 3, extendPacket3 0x19f019f10ef0000⟩,
      ⟨1, 4, extendPacket3 0x419041910ef0000⟩,
      ⟨2, 3, extendPacket3 0x10ef10ef10360000⟩,
      ⟨2, 4, extendPacket3 0x52005200005902⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x6700670019000a, extendPacket3 0xf000f0001002d, extendPacket3 0xa0a0a0a2a800186⟩,
      ⟨extendPacket3 0x69006900790005, extendPacket3 0x1100110009003a, extendPacket3 0x2a802a8061800505⟩,
      ⟨extendPacket3 0x520052004a000d, extendPacket3 0x140014000a003e, extendPacket3 0x1212121209420285⟩,
      ⟨extendPacket3 0x43004300530042, extendPacket3 0x150015000b0009, extendPacket3 0x2211221142420606⟩,
      ⟨extendPacket3 0x1f001f0019000a, extendPacket3 0x1f001f0001002d, extendPacket3 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket3 0x12a512a51a6e0000⟩,
      ⟨0, 2, extendPacket3 0x11ea11ea000016ab⟩,
      ⟨0, 3, extendPacket3 0x41904193ba20000⟩,
      ⟨0, 4, extendPacket3 0x520052000015a1⟩,
      ⟨0, 5, extendPacket3 0x616⟩,
      ⟨1, 2, extendPacket3 0xac20ac200000789⟩,
      ⟨1, 3, extendPacket3 0x601060141200000⟩,
      ⟨1, 4, extendPacket3 0x24a024a00000000⟩,
      ⟨2, 3, extendPacket3 0x19aa19aa00000000⟩,
      ⟨2, 4, extendPacket3 0x28022802000013a0⟩,
      ⟨3, 5, extendPacket3 0x17⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x4a004a0070005a, extendPacket3 0xc000c00100005, extendPacket3 0x942094250504092⟩,
      ⟨extendPacket3 0x760076005c0018, extendPacket3 0xe000e000c000c, extendPacket3 0x410a410a52801980⟩,
      ⟨extendPacket3 0x5500550076004a, extendPacket3 0x130013000e000d, extendPacket3 0x5050505003480942⟩,
      ⟨extendPacket3 0x240024004c0055, extendPacket3 0x1a001a00140012, extendPacket3 0x1818181801985050⟩], [
      ⟨0, 1, extendPacket3 0x586058600001228⟩,
      ⟨0, 2, extendPacket3 0x44f444f4000049a8⟩,
      ⟨0, 3, extendPacket3 0x500250020000127a⟩,
      ⟨0, 4, extendPacket3 0x443c443c00000000⟩,
      ⟨1, 2, extendPacket3 0xc0b0c0b02094278⟩,
      ⟨1, 3, extendPacket3 0x11700052⟩,
      ⟨1, 4, extendPacket3 0x44b044b10640052⟩,
      ⟨2, 3, extendPacket3 0x50890282⟩,
      ⟨2, 4, extendPacket3 0x840084000d95002⟩,
      ⟨3, 4, extendPacket3 0x52005241200000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x3000300660033, extendPacket3 0x35003500160003, extendPacket3 0x300330030a0a3003⟩,
      ⟨extendPacket3 0x2d002d007f0079, extendPacket3 0x300030017000e, extendPacket3 0x10891089208a1980⟩,
      ⟨extendPacket3 0x6e006e006a002b, extendPacket3 0x1600160022000f, extendPacket3 0x208a208a08a20483⟩,
      ⟨extendPacket3 0x3000300730045, extendPacket3 0x3500350023001a, extendPacket3 0x22222d00⟩], [
      ⟨0, 1, extendPacket3 0x10bd10bd12b40000⟩,
      ⟨0, 2, extendPacket3 0x40774077220815b6⟩,
      ⟨0, 3, extendPacket3 0x34a3⟩,
      ⟨0, 4, extendPacket3 0x306530652a802581⟩,
      ⟨0, 5, extendPacket3 0x41904193ab60000⟩,
      ⟨1, 2, extendPacket3 0x9a009a0a810017⟩,
      ⟨1, 3, extendPacket3 0x483⟩,
      ⟨1, 4, extendPacket3 0x208a208a00000000⟩,
      ⟨1, 5, extendPacket3 0x483048300000000⟩,
      ⟨2, 4, extendPacket3 0x900⟩,
      ⟨2, 5, extendPacket3 0x50ca50ca00000000⟩,
      ⟨4, 5, extendPacket3 0x2042204200000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x16001600160069, extendPacket3 0x6000600060006, extendPacket3 0xa0a0a0a0a0a2a80⟩,
      ⟨extendPacket3 0x780078006f0066, extendPacket3 0x100010000f0011, extendPacket3 0x2a802a80208a0a0a⟩,
      ⟨extendPacket3 0x7f007f0069006e, extendPacket3 0x17001700110015, extendPacket3 0x208a208a2a80208a⟩], [
      ⟨0, 1, extendPacket3 0x9a009a28022208⟩,
      ⟨0, 2, extendPacket3 0x52005222080b82⟩,
      ⟨0, 3, extendPacket3 0x208a0000⟩,
      ⟨0, 4, extendPacket3 0x204220422a802380⟩,
      ⟨1, 2, extendPacket3 0xa900a900a810888⟩,
      ⟨1, 3, extendPacket3 0x8b0000⟩,
      ⟨1, 4, extendPacket3 0x2208220800000000⟩,
      ⟨2, 3, extendPacket3 0x8b0000⟩,
      ⟨2, 4, extendPacket3 0x2802280200000888⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x11001100450052, extendPacket3 0x10001000d0001, extendPacket3 0x5500550028051212⟩,
      ⟨extendPacket3 0x5c005c00350024, extendPacket3 0xa000a001d0018, extendPacket3 0x5280528028051818⟩,
      ⟨extendPacket3 0x18001800450076, extendPacket3 0x180018000d0019, extendPacket3 0x780078000000a0a⟩], [
      ⟨0, 1, extendPacket3 0x5002500200000644⟩,
      ⟨0, 2, extendPacket3 0x1170117000000c1c⟩,
      ⟨0, 3, extendPacket3 0x412041200000127a⟩,
      ⟨0, 4, extendPacket3 0x54e054e2889123f⟩,
      ⟨1, 2, extendPacket3 0x616⟩,
      ⟨1, 3, extendPacket3 0x483048311700000⟩,
      ⟨1, 4, extendPacket3 0x282028211a90000⟩,
      ⟨2, 3, extendPacket3 0x11b811b800000000⟩,
      ⟨3, 4, extendPacket3 0x10640000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1313
