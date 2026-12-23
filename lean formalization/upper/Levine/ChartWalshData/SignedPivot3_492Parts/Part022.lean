import Levine.ChartWalshData.SignedPivot3_492Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot3_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x420028002e0043], 6, ![
    ⟨extendPacket2 0x31007900790071, extendPacket2 0x5401058105817a01⟩,
    ⟨extendPacket2 0x24003a00720024, extendPacket2 0x793818b249327938⟩,
    ⟨extendPacket2 0x8006c00240008, extendPacket2 0x7f8028b879387f80⟩,
    ⟨extendPacket2 0x10001000100010, extendPacket2 0x14001400140014⟩,
    ⟨extendPacket2 0x20006800680020, extendPacket2 0x14050c050c00140⟩,
    ⟨extendPacket2 0x72004000400072, extendPacket2 0x49322e002e004932⟩], [
    ⟨16, [
      ⟨extendPacket2 0x24001500240024, extendPacket2 0x2000500040002, extendPacket2 0x78000c2148303030⟩,
      ⟨extendPacket2 0x4002a00110008, extendPacket2 0x12000a00110004, extendPacket2 0x78180641413300⟩,
      ⟨extendPacket2 0x28001100010003, extendPacket2 0x14001100190021, extendPacket2 0x4c80144100550330⟩,
      ⟨extendPacket2 0x190004000a0024, extendPacket2 0x150014001a0002, extendPacket2 0x20c1007809240000⟩,
      ⟨extendPacket2 0x1002e00240024, extendPacket2 0x19001e00040002, extendPacket2 0x1414001e00000000⟩,
      ⟨extendPacket2 0x25001500240024, extendPacket2 0x1b000500040002, extendPacket2 0x2d000000000000⟩], [
      ⟨0, 1, extendPacket2 0x61fd0a20418031e0⟩,
      ⟨0, 2, extendPacket2 0x5483060100003a0a⟩,
      ⟨0, 3, extendPacket2 0x481000000df0000⟩,
      ⟨0, 4, extendPacket2 0x45c0164300000000⟩,
      ⟨0, 5, extendPacket2 0xa14⟩,
      ⟨1, 2, extendPacket2 0x39410adf4a740941⟩,
      ⟨1, 3, extendPacket2 0x10bd1a480b350000⟩,
      ⟨1, 4, extendPacket2 0x394110a34ab50000⟩,
      ⟨1, 5, extendPacket2 0x975⟩,
      ⟨2, 3, extendPacket2 0x1e00000000⟩,
      ⟨2, 4, extendPacket2 0x54b00d500000000⟩,
      ⟨3, 4, extendPacket2 0x1e00c10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x18000500250018, extendPacket2 0xc000d001d000c, extendPacket2 0x1e00050524244c80⟩,
      ⟨extendPacket2 0x290001002e0027, extendPacket2 0xd0019001e0023, extendPacket2 0xa141414208a4803⟩,
      ⟨extendPacket2 0xd0003001d002f, extendPacket2 0xf002300250027, extendPacket2 0x2d111102a80483⟩,
      ⟨extendPacket2 0x11000500220018, extendPacket2 0x11000d002a000c, extendPacket2 0x1441000006060000⟩,
      ⟨extendPacket2 0xc000500250018, extendPacket2 0x16000d001d000c, extendPacket2 0x78000000000000⟩], [
      ⟨0, 1, extendPacket2 0x19fd115d000043c0⟩,
      ⟨0, 2, extendPacket2 0x60107d5325e45c1⟩,
      ⟨0, 3, extendPacket2 0x481010106de4800⟩,
      ⟨0, 4, extendPacket2 0x1143168816880000⟩,
      ⟨0, 5, extendPacket2 0x10106c04800⟩,
      ⟨1, 2, extendPacket2 0x114300d5325e0e94⟩,
      ⟨1, 3, extendPacket2 0x10bd106800340000⟩,
      ⟨1, 4, extendPacket2 0x1fe108910a30000⟩,
      ⟨1, 5, extendPacket2 0x105c062b0000⟩,
      ⟨2, 3, extendPacket2 0x34001e0480⟩,
      ⟨2, 4, extendPacket2 0x54b0000001e0000⟩,
      ⟨2, 5, extendPacket2 0x61f049e⟩,
      ⟨3, 4, extendPacket2 0x1e001e0000⟩,
      ⟨3, 5, extendPacket2 0x61f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2c0014000b0004, extendPacket2 0x6001c00030012, extendPacket2 0x4b0282804833030⟩,
      ⟨extendPacket2 0x1d002c002f000b, extendPacket2 0x7002400070025, extendPacket2 0x108902a804830033⟩,
      ⟨extendPacket2 0x210029000b0013, extendPacket2 0x9002900030029, extendPacket2 0x14142a8000003003⟩,
      ⟨extendPacket2 0x50014000b0004, extendPacket2 0xb001c00030012, extendPacket2 0x2d000000000000⟩], [
      ⟨0, 1, extendPacket2 0x3406d401d43bf4⟩,
      ⟨0, 2, extendPacket2 0x481221607d50941⟩,
      ⟨0, 3, extendPacket2 0x48106ca0000388b⟩,
      ⟨0, 4, extendPacket2 0x3000⟩,
      ⟨0, 5, extendPacket2 0xa0a00003000⟩,
      ⟨1, 2, extendPacket2 0x143c0ac111430a20⟩,
      ⟨1, 3, extendPacket2 0x10bd0000000008a1⟩,
      ⟨1, 4, extendPacket2 0xa2010890034⟩,
      ⟨1, 5, extendPacket2 0xc2100000034⟩,
      ⟨2, 3, extendPacket2 0x2a00000000⟩,
      ⟨2, 4, extendPacket2 0x220800000000⟩,
      ⟨2, 5, extendPacket2 0x22080000001e⟩,
      ⟨3, 5, extendPacket2 0x6010000002a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x15002f001b002c, extendPacket2 0x30007000b0006, extendPacket2 0x2d00048308a204b0⟩,
      ⟨extendPacket2 0x8002b001a001b, extendPacket2 0x400130012002d, extendPacket2 0x2d00048308a20483⟩,
      ⟨extendPacket2 0x15002f001b0023, extendPacket2 0x30007000b0031, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x3dc000000a3e0bf4⟩,
      ⟨0, 2, extendPacket2 0x1408060110560dc1⟩,
      ⟨0, 3, extendPacket2 0x1ca088b⟩,
      ⟨0, 4, extendPacket2 0x6011182088b⟩,
      ⟨1, 2, extendPacket2 0x3941104200000ea0⟩,
      ⟨1, 3, extendPacket2 0xb2b08a1⟩,
      ⟨1, 4, extendPacket2 0x1e0b2b08a1⟩,
      ⟨1, 5, extendPacket2 0x34⟩,
      ⟨2, 3, extendPacket2 0x480⟩,
      ⟨2, 4, extendPacket2 0x109700000000⟩,
      ⟨2, 5, extendPacket2 0x49e⟩,
      ⟨3, 5, extendPacket2 0x2a⟩,
      ⟨4, 5, extendPacket2 0x1e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_492
