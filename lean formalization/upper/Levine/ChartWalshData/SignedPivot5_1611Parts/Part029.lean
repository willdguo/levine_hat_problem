import Levine.ChartWalshData.SignedPivot5_1611Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_1611

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 9 2 [0xb2001201320132, 0x18c00dc018c00bc], 7, ![
    ⟨extendPacket3 0x3101e100310031, extendPacket3 0x5501100555015501⟩,
    ⟨extendPacket3 0xa400a401640164, extendPacket3 0x7c087c0839083908⟩,
    ⟨extendPacket3 0xfa00fa013a0132, extendPacket3 0x1c821c8259822602⟩,
    ⟨extendPacket3 0x1d0004801d001d0, extendPacket3 0x45047e9045044504⟩,
    ⟨extendPacket3 0x40006800400040, extendPacket3 0x1107ec001100110⟩,
    ⟨extendPacket3 0x148014800880088, extendPacket3 0x3ea03ea07ba07ba0⟩,
    ⟨extendPacket3 0x1a001c001a001a0, extendPacket3 0x4440450044404440⟩], [
    ⟨16, [
      ⟨extendPacket3 0x31014500310031, extendPacket3 0x1000300010001, extendPacket3 0x5500240955005500⟩,
      ⟨extendPacket3 0x9501f700850085, extendPacket3 0x3000f000b000b, extendPacket3 0x909001e09090909⟩,
      ⟨extendPacket3 0x71006800710071, extendPacket3 0x11001000110011, extendPacket3 0x4411660044114411⟩,
      ⟨extendPacket3 0x8b009201240124, extendPacket3 0x15001400120012, extendPacket3 0x891424218181818⟩,
      ⟨extendPacket3 0x1e01c100310031, extendPacket3 0x16001900010001, extendPacket3 0x208a005500000000⟩,
      ⟨extendPacket3 0x2f014500310031, extendPacket3 0x17000300010001, extendPacket3 0x3003000000000000⟩], [
      ⟨0, 1, extendPacket3 0x393c25071d7b1d7b⟩,
      ⟨0, 2, extendPacket3 0x19b6107e00000000⟩,
      ⟨0, 3, extendPacket3 0x1089102b1029⟩,
      ⟨0, 4, extendPacket3 0x540900f7451d451f⟩,
      ⟨1, 2, extendPacket3 0x888715b00000000⟩,
      ⟨1, 3, extendPacket3 0x107b1d7b1d7b⟩,
      ⟨1, 4, extendPacket3 0x82a2502193e193c⟩,
      ⟨2, 3, extendPacket3 0x22fa00000000⟩,
      ⟨2, 4, extendPacket3 0x11500f200000000⟩,
      ⟨3, 4, extendPacket3 0xf200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1a1005e006f0016, extendPacket3 0x19000600070016, extendPacket3 0x1111208a30031212⟩,
      ⟨extendPacket3 0x1ff0048014b01f7, extendPacket3 0x1f00080015001f, extendPacket3 0x21122a800891001e⟩,
      ⟨extendPacket3 0x1480016001e01ec, extendPacket3 0x20000e00160022, extendPacket3 0x34800a0a409202a8⟩,
      ⟨extendPacket3 0x1ec005e0088000d, extendPacket3 0x2200060020002b, extendPacket3 0x2a80000780010a4⟩,
      ⟨extendPacket3 0xd005e006f0016, extendPacket3 0x2b000600070016, extendPacket3 0x2d000000000000⟩,
      ⟨extendPacket3 0x62005e006f0016, extendPacket3 0x2c000600070016, extendPacket3 0x606000000000000⟩], [
      ⟨0, 1, extendPacket3 0x213d00007971057a⟩,
      ⟨0, 2, extendPacket3 0x57a000050ee1336⟩,
      ⟨0, 3, extendPacket3 0x1444000000000000⟩,
      ⟨0, 4, extendPacket3 0x102b00005173057a⟩,
      ⟨0, 5, extendPacket3 0x102b0000504c16ec⟩,
      ⟨1, 2, extendPacket3 0x244728f028a00758⟩,
      ⟨1, 3, extendPacket3 0x213d220800001029⟩,
      ⟨1, 4, extendPacket3 0x2552000011141029⟩,
      ⟨1, 5, extendPacket3 0x26c500002802031f⟩,
      ⟨2, 3, extendPacket3 0x11502820000031f⟩,
      ⟨2, 4, extendPacket3 0x57a0000082a0665⟩,
      ⟨2, 5, extendPacket3 0x64f000000000758⟩,
      ⟨3, 4, extendPacket3 0x13d⟩,
      ⟨3, 5, extendPacket3 0x2200000000003bf⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5e000d01ff0067, extendPacket3 0x60023001f0007, extendPacket3 0x208a002d001e4803⟩,
      ⟨extendPacket3 0x6f0045000d0143, extendPacket3 0x7002b002b0015, extendPacket3 0x483002d002d3003⟩,
      ⟨extendPacket3 0x145000d00130088, extendPacket3 0xb0023003d0020, extendPacket3 0x2409000000337800⟩], [
      ⟨0, 1, extendPacket3 0x2d78000009156867⟩,
      ⟨0, 2, extendPacket3 0xce700000915504c⟩,
      ⟨0, 3, extendPacket3 0x102b000500000000⟩,
      ⟨0, 4, extendPacket3 0x4450447⟩,
      ⟨0, 5, extendPacket3 0x504c⟩,
      ⟨1, 2, extendPacket3 0x20280000013f2802⟩,
      ⟨1, 3, extendPacket3 0x3579058800000000⟩,
      ⟨1, 4, extendPacket3 0x13f3003⟩,
      ⟨1, 5, extendPacket3 0x44d0013f2802⟩,
      ⟨2, 3, extendPacket3 0x588019d0000⟩,
      ⟨2, 4, extendPacket3 0x447⟩,
      ⟨2, 5, extendPacket3 0x588013f0000⟩,
      ⟨3, 4, extendPacket3 0x4450000⟩,
      ⟨3, 5, extendPacket3 0x41aa019d0000⟩,
      ⟨4, 5, extendPacket3 0x13f0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1611
