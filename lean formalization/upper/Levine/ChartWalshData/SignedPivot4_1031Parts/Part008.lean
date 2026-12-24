import Levine.ChartWalshData.SignedPivot4_1031Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1031 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1031 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1031 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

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

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x71007100730035], 7, ![
    ⟨extendPacket3 0xb200b2007100b2, extendPacket3 0x4e024e0250014e02⟩,
    ⟨extendPacket3 0x840084008400d1, extendPacket3 0x5048504850487861⟩,
    ⟨extendPacket3 0x8000800080048, extendPacket3 0x7f807f807f807a80⟩,
    ⟨extendPacket3 0x71007100f200b0, extendPacket3 0x500150014b022864⟩,
    ⟨extendPacket3 0x50005000500024, extendPacket3 0x504050405047828⟩,
    ⟨extendPacket3 0x60006000600040, extendPacket3 0x550055005500500⟩,
    ⟨extendPacket3 0xe000e000e00080, extendPacket3 0x2d602d602d602830⟩], [
    ⟨16, [
      ⟨extendPacket3 0xd400d400f200d1, extendPacket3 0x12001200080002, extendPacket3 0x114411444b001860⟩,
      ⟨extendPacket3 0xdc00dc00fa0048, extendPacket3 0x160016000c0004, extendPacket3 0x2244224434802a80⟩,
      ⟨extendPacket3 0x21002100d400fa, extendPacket3 0x18001800120005, extendPacket3 0x505050555003480⟩,
      ⟨extendPacket3 0x29002900160002, extendPacket3 0x1c001c002a0009, extendPacket3 0x28502850a0a0660⟩,
      ⟨extendPacket3 0x1f001f001e00d1, extendPacket3 0x1f001f002e0002, extendPacket3 0x34803480208a0000⟩], [
      ⟨0, 1, extendPacket3 0x54b454b40000306c⟩,
      ⟨0, 2, extendPacket3 0x649d649d00000780⟩,
      ⟨0, 3, extendPacket3 0x780⟩,
      ⟨0, 4, extendPacket3 0x50020000⟩,
      ⟨1, 2, extendPacket3 0x43c543c53ebd1816⟩,
      ⟨1, 3, extendPacket3 0x51b40078⟩,
      ⟨2, 3, extendPacket3 0x331f331f05020000⟩,
      ⟨2, 4, extendPacket3 0x5020000⟩,
      ⟨2, 5, extendPacket3 0x2a800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd200d20021004a, extendPacket3 0x2100210011000d, extendPacket3 0x942094205050066⟩,
      ⟨extendPacket3 0xe000e00290029, extendPacket3 0x3700370015000e, extendPacket3 0x4092409202852805⟩,
      ⟨extendPacket3 0x41004100260024, extendPacket3 0x380038001a0010, extendPacket3 0x5050505006062828⟩,
      ⟨extendPacket3 0xd600d6002e000f, extendPacket3 0x430043001e0017, extendPacket3 0x112211220186004b⟩,
      ⟨extendPacket3 0xde00de0021004a, extendPacket3 0x4700470011000d, extendPacket3 0x8a208a200000000⟩], [
      ⟨0, 1, extendPacket3 0x185318530000089f⟩,
      ⟨0, 2, extendPacket3 0x4829482946bd0000⟩,
      ⟨0, 3, extendPacket3 0x51b440b6⟩,
      ⟨0, 4, extendPacket3 0x28202820000089f⟩,
      ⟨0, 5, extendPacket3 0x4851485100000000⟩,
      ⟨0, 6, extendPacket3 0x4851485100000000⟩,
      ⟨1, 2, extendPacket3 0x7802802⟩,
      ⟨1, 3, extendPacket3 0x5002500200007845⟩,
      ⟨1, 4, extendPacket3 0x10f110f10000209d⟩,
      ⟨1, 5, extendPacket3 0x51b651b600000000⟩,
      ⟨1, 6, extendPacket3 0x5002500200000000⟩,
      ⟨2, 3, extendPacket3 0x57820000⟩,
      ⟨2, 4, extendPacket3 0x28202820000003d⟩,
      ⟨2, 5, extendPacket3 0x1b401b400000000⟩,
      ⟨2, 6, extendPacket3 0x1b401b400000000⟩,
      ⟨3, 4, extendPacket3 0x10f1⟩,
      ⟨3, 5, extendPacket3 0x78007800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6000600019002b, extendPacket3 0x20002000250007, extendPacket3 0x550055028504c80⟩,
      ⟨extendPacket3 0xda00da004100d3, extendPacket3 0x2500250031000b, extendPacket3 0x3480348000550606⟩,
      ⟨extendPacket3 0x11001100150047, extendPacket3 0x28002800430013, extendPacket3 0x1111111128284242⟩,
      ⟨extendPacket3 0x190019004500dc, extendPacket3 0x2c002c0053001c, extendPacket3 0x20c120c1002d08c4⟩], [
      ⟨0, 1, extendPacket3 0x5280528040f30a58⟩,
      ⟨0, 2, extendPacket3 0x649d649d00004589⟩,
      ⟨0, 3, extendPacket3 0x51b4053f⟩,
      ⟨0, 4, extendPacket3 0x40b6⟩,
      ⟨0, 5, extendPacket3 0x11470000⟩,
      ⟨0, 6, extendPacket3 0x10890000⟩,
      ⟨1, 2, extendPacket3 0x42714271280202fa⟩,
      ⟨1, 3, extendPacket3 0x51b4186e⟩,
      ⟨1, 4, extendPacket3 0x1ce08a2⟩,
      ⟨2, 3, extendPacket3 0x319d319d000002bf⟩,
      ⟨2, 4, extendPacket3 0x282⟩,
      ⟨2, 5, extendPacket3 0x393d0000⟩,
      ⟨2, 6, extendPacket3 0x39450000⟩,
      ⟨3, 4, extendPacket3 0x10b4⟩,
      ⟨3, 5, extendPacket3 0x78007800000000⟩,
      ⟨4, 5, extendPacket3 0x1b60000⟩,
      ⟨4, 6, extendPacket3 0x1b60000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x49004900080061, extendPacket3 0x3c003c0004000a, extendPacket3 0x2a802a8007805005⟩,
      ⟨extendPacket3 0x6c006c00d30026, extendPacket3 0x46004600190019, extendPacket3 0x2a802a806061806⟩,
      ⟨extendPacket3 0x23002300db00f2, extendPacket3 0x490049001d0021, extendPacket3 0x2121212101864b00⟩,
      ⟨extendPacket3 0x15001500080023, extendPacket3 0x4a004a00040023, extendPacket3 0x909090900000303⟩], [
      ⟨0, 1, extendPacket3 0xa200a20000057bf⟩,
      ⟨0, 2, extendPacket3 0x693d693d07800000⟩,
      ⟨0, 3, extendPacket3 0x420942090000089f⟩,
      ⟨0, 4, extendPacket3 0xa200a20000008a2⟩,
      ⟨0, 5, extendPacket3 0xa200a200000408b⟩,
      ⟨0, 6, extendPacket3 0xa200a2000000000⟩,
      ⟨1, 2, extendPacket3 0x408b408b00000000⟩,
      ⟨1, 3, extendPacket3 0x408b408b0000503f⟩,
      ⟨1, 4, extendPacket3 0x10b4⟩,
      ⟨1, 5, extendPacket3 0xd9d⟩,
      ⟨1, 6, extendPacket3 0x1b401b400000000⟩,
      ⟨2, 3, extendPacket3 0x1b401b402820000⟩,
      ⟨2, 4, extendPacket3 0x20a020a004b40000⟩,
      ⟨2, 5, extendPacket3 0x20a020a000000000⟩,
      ⟨2, 6, extendPacket3 0x20a020a000000000⟩,
      ⟨3, 4, extendPacket3 0x78010b4⟩,
      ⟨3, 5, extendPacket3 0x1cc01cc00000000⟩,
      ⟨3, 6, extendPacket3 0x78007800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x27002700dc00de, extendPacket3 0x2b002b00160015, extendPacket3 0xa0a0a0a2a8008a2⟩,
      ⟨extendPacket3 0x2f002f00120045, extendPacket3 0x2f002f0048001a, extendPacket3 0x140a140a22222828⟩,
      ⟨extendPacket3 0x60006001a000d, extendPacket3 0x330033004c001e, extendPacket3 0x1e001e0008a2408c⟩,
      ⟨extendPacket3 0x27002700dc0042, extendPacket3 0x2b002b00160029, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x52805280500268b4⟩,
      ⟨0, 2, extendPacket3 0x50205025002408b⟩,
      ⟨0, 3, extendPacket3 0x5e945e94000002bf⟩,
      ⟨0, 4, extendPacket3 0x4fa94fa9000040b6⟩,
      ⟨0, 5, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x120b120b3bc708a2⟩,
      ⟨1, 3, extendPacket3 0x5002500251b41816⟩,
      ⟨1, 4, extendPacket3 0x50025002000020a0⟩,
      ⟨1, 5, extendPacket3 0x20a0⟩,
      ⟨2, 3, extendPacket3 0x7a8202bf⟩,
      ⟨2, 4, extendPacket3 0x2a80003d⟩,
      ⟨2, 6, extendPacket3 0x2af80000⟩,
      ⟨3, 4, extendPacket3 0x10b4⟩,
      ⟨3, 5, extendPacket3 0x3d⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x47004700490021, extendPacket3 0xb000b0035002a, extendPacket3 0x4b004b02855005⟩,
      ⟨extendPacket3 0x4f004f006c00db, extendPacket3 0xf000f0046002f, extendPacket3 0x4b004b02a86006⟩,
      ⟨extendPacket3 0x470047004d00d6, extendPacket3 0xb000b00570031, extendPacket3 0x2d3300⟩,
      ⟨extendPacket3 0x47004700490007, extendPacket3 0xb000b00350033, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x408b0d9d⟩,
      ⟨0, 2, extendPacket3 0x5002500202825002⟩,
      ⟨0, 3, extendPacket3 0x5280528051b440b6⟩,
      ⟨0, 4, extendPacket3 0x8a2⟩,
      ⟨0, 5, extendPacket3 0x11470000⟩,
      ⟨0, 6, extendPacket3 0x10f10000⟩,
      ⟨1, 2, extendPacket3 0x507a507a02822222⟩,
      ⟨1, 3, extendPacket3 0x5002500251b4602b⟩,
      ⟨1, 4, extendPacket3 0x1ce38f3⟩,
      ⟨1, 5, extendPacket3 0x502⟩,
      ⟨2, 3, extendPacket3 0x120b120b0000003d⟩,
      ⟨2, 4, extendPacket3 0x2820000⟩,
      ⟨2, 5, extendPacket3 0x13c50000⟩,
      ⟨2, 6, extendPacket3 0x13c50000⟩,
      ⟨3, 4, extendPacket3 0x10f1⟩,
      ⟨4, 5, extendPacket3 0x1ce0000⟩,
      ⟨4, 6, extendPacket3 0x1b60000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8000800070008, extendPacket3 0x40004000b0024, extendPacket3 0x4b004b00004b1980⟩,
      ⟨extendPacket3 0x170017000f00d9, extendPacket3 0x1b001b000f0026, extendPacket3 0x4b004b00004b01e0⟩,
      ⟨extendPacket3 0x800080007000a, extendPacket3 0x40004000b002d, extendPacket3 0x1860⟩], [
      ⟨0, 1, extendPacket3 0x58a058a00000174c⟩,
      ⟨0, 2, extendPacket3 0x4e1d4e1d413d0000⟩,
      ⟨0, 3, extendPacket3 0x58a058a051b44829⟩,
      ⟨0, 4, extendPacket3 0x4fa94fa900000000⟩,
      ⟨1, 2, extendPacket3 0x336033600780282⟩,
      ⟨1, 3, extendPacket3 0x507a⟩,
      ⟨1, 5, extendPacket3 0x502⟩,
      ⟨2, 3, extendPacket3 0x336033650020000⟩,
      ⟨2, 4, extendPacket3 0x502050200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2b002b0046004f, extendPacket3 0x4d004d003a0037, extendPacket3 0x44224422001e3048⟩,
      ⟨extendPacket3 0x20002004e00d4, extendPacket3 0x510051003e0038, extendPacket3 0x44224422001e1144⟩,
      ⟨extendPacket3 0x2b002b00460005, extendPacket3 0x4d004d003a003a, extendPacket3 0x210c⟩], [
      ⟨0, 1, extendPacket3 0x5280528000003dcc⟩,
      ⟨0, 2, extendPacket3 0x502050200000000⟩,
      ⟨0, 3, extendPacket3 0x5636563600004829⟩,
      ⟨0, 4, extendPacket3 0x50205020000003d⟩,
      ⟨1, 2, extendPacket3 0x427142710078306c⟩,
      ⟨1, 3, extendPacket3 0x68cc⟩,
      ⟨1, 4, extendPacket3 0x40f340f300000000⟩,
      ⟨1, 5, extendPacket3 0x502⟩,
      ⟨2, 3, extendPacket3 0x336033605020000⟩,
      ⟨2, 4, extendPacket3 0x334003d⟩,
      ⟨2, 5, extendPacket3 0x780000⟩,
      ⟨2, 6, extendPacket3 0x78007800000000⟩,
      ⟨3, 4, extendPacket3 0x7801089⟩,
      ⟨3, 5, extendPacket3 0x1cc01cc00000000⟩,
      ⟨3, 6, extendPacket3 0x78007800000000⟩,
      ⟨4, 6, extendPacket3 0x78007800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031
