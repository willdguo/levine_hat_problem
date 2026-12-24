import Levine.ChartWalshData.SignedPivot5_4128Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_4128

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 4128 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x12008200c20052], 8, ![
    ⟨extendPacket0 0xc1015100110151, extendPacket0 0x5951314155413141⟩,
    ⟨extendPacket0 0x24013400f400f4, extendPacket0 0x78181a0874087408⟩,
    ⟨extendPacket0 0x1c8014801c80088, extendPacket0 0x11801b8011807580⟩,
    ⟨extendPacket0 0x1f2010000c00062, extendPacket0 0x81262040c046002⟩,
    ⟨extendPacket0 0x20002000200020, extendPacket0 0x60006000600060⟩,
    ⟨extendPacket0 0x1800110006200d0, extendPacket0 0x6804621060020c10⟩,
    ⟨extendPacket0 0x8000e200d00080, extendPacket0 0xa006a020c100a00⟩,
    ⟨extendPacket0 0x140014001c00180, extendPacket0 0x640064006e006804⟩], [
    ⟨16, [
      ⟨extendPacket0 0x24014801f90088, extendPacket0 0x2000400150004, extendPacket0 0x7800198040a15500⟩,
      ⟨extendPacket0 0xc5001900140024, extendPacket0 0x130005001a0022, extendPacket0 0x21210a4178007800⟩,
      ⟨extendPacket0 0x1e8002d00050004, extendPacket0 0x14000f001b0032, extendPacket0 0x1e0528028282828⟩,
      ⟨extendPacket0 0x12901710096008c, extendPacket0 0x15001100220036, extendPacket0 0x40a12121140a0528⟩,
      ⟨extendPacket0 0x56012001bb0088, extendPacket0 0x2a001800250004, extendPacket0 0x1806606004830000⟩,
      ⟨extendPacket0 0x1be014801f90088, extendPacket0 0x3e000400150004, extendPacket0 0x66000000000000⟩], [
      ⟨0, 1, extendPacket0 0x61e12f82067c3006⟩,
      ⟨0, 2, extendPacket0 0x4ff913f7426a1470⟩,
      ⟨0, 3, extendPacket0 0x7088426a0000⟩,
      ⟨0, 4, extendPacket0 0x4e0211691715210e⟩,
      ⟨0, 5, extendPacket0 0x1092000053031f84⟩,
      ⟨0, 7, extendPacket0 0x281e3a12⟩,
      ⟨1, 2, extendPacket0 0x13962417410f⟩,
      ⟨1, 3, extendPacket0 0x3485600110890000⟩,
      ⟨1, 4, extendPacket0 0x24171217067c0000⟩,
      ⟨1, 5, extendPacket0 0x420b4e02⟩,
      ⟨1, 7, extendPacket0 0x3a12⟩,
      ⟨2, 3, extendPacket0 0x1b468800000000⟩,
      ⟨2, 4, extendPacket0 0x61000001e00061⟩,
      ⟨2, 5, extendPacket0 0xa0f0000238b0000⟩,
      ⟨3, 4, extendPacket0 0x7a46e900610000⟩,
      ⟨3, 5, extendPacket0 0x2e18000000000000⟩,
      ⟨4, 5, extendPacket0 0xa6e000000000e8c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6c012d00870046, extendPacket0 0x2600070023002a, extendPacket0 0x19820c1004b1818⟩,
      ⟨extendPacket0 0x8d001d00560129, extendPacket0 0x370037002a0035, extendPacket0 0x5028420918060891⟩,
      ⟨extendPacket0 0x148002900240125, extendPacket0 0x44003d00420043, extendPacket0 0x19802a8018180909⟩,
      ⟨extendPacket0 0x1b301b300010008, extendPacket0 0x49004100490044, extendPacket0 0x4803480300551980⟩,
      ⟨extendPacket0 0x1b7008700870046, extendPacket0 0x5b00430023002a, extendPacket0 0x33004b00000000⟩], [
      ⟨0, 1, extendPacket0 0x549f1217226b0519⟩,
      ⟨0, 2, extendPacket0 0x4e78127600000181⟩,
      ⟨0, 3, extendPacket0 0x446c360016f50000⟩,
      ⟨0, 4, extendPacket0 0x549f351f00000181⟩,
      ⟨0, 5, extendPacket0 0x5eea378134ff1411⟩,
      ⟨0, 6, extendPacket0 0x54fe10e816f50181⟩,
      ⟨1, 2, extendPacket0 0x1811a9d00001411⟩,
      ⟨1, 3, extendPacket0 0x2417780224171089⟩,
      ⟨1, 4, extendPacket0 0x1b1a9d00000000⟩,
      ⟨1, 5, extendPacket0 0x3e8a061d0498⟩,
      ⟨1, 6, extendPacket0 0x3e8a061d1089⟩,
      ⟨2, 3, extendPacket0 0x468800000000⟩,
      ⟨2, 4, extendPacket0 0x61018100000181⟩,
      ⟨2, 5, extendPacket0 0x181018100000498⟩,
      ⟨2, 6, extendPacket0 0x181000000000181⟩,
      ⟨3, 4, extendPacket0 0x7a468800000000⟩,
      ⟨3, 5, extendPacket0 0x2e184688281e0a14⟩,
      ⟨3, 6, extendPacket0 0x46880a140000⟩,
      ⟨4, 5, extendPacket0 0x61000000000a14⟩,
      ⟨4, 6, extendPacket0 0x61000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x12d001401e8012d, extendPacket0 0x7001a00140007, extendPacket0 0x20c1186001e01089⟩,
      ⟨extendPacket0 0x89000d01280096, extendPacket0 0x25001f001c000a, extendPacket0 0x55002d0924140a⟩,
      ⟨extendPacket0 0x720024012c01bf, extendPacket0 0x280022004e003f, extendPacket0 0x6006181820940483⟩,
      ⟨extendPacket0 0x1ba00090004012d, extendPacket0 0x2c002d00520007, extendPacket0 0x4092005528500000⟩], [
      ⟨0, 1, extendPacket0 0x1ae7276901e0210e⟩,
      ⟨0, 2, extendPacket0 0x5e900000067c3006⟩,
      ⟨0, 3, extendPacket0 0x1b1c000010e8208f⟩,
      ⟨0, 4, extendPacket0 0x61079c3187⟩,
      ⟨0, 5, extendPacket0 0x25f713f700003f0b⟩,
      ⟨0, 6, extendPacket0 0x1e00000⟩,
      ⟨0, 7, extendPacket0 0x3a12⟩,
      ⟨1, 2, extendPacket0 0x3485031f25960519⟩,
      ⟨1, 3, extendPacket0 0x34851a9d38971089⟩,
      ⟨1, 4, extendPacket0 0x1a9d24171411⟩,
      ⟨1, 5, extendPacket0 0x2e032c9d00001e05⟩,
      ⟨1, 7, extendPacket0 0x3a12⟩,
      ⟨2, 3, extendPacket0 0x19a00000d88208f⟩,
      ⟨2, 4, extendPacket0 0x6101810181⟩,
      ⟨2, 5, extendPacket0 0xb8e031f00000181⟩,
      ⟨2, 6, extendPacket0 0x79c0000⟩,
      ⟨3, 4, extendPacket0 0x29e067c208f⟩,
      ⟨3, 5, extendPacket0 0xa14029e0000208f⟩,
      ⟨3, 6, extendPacket0 0xa140000⟩,
      ⟨4, 6, extendPacket0 0x61d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e005c0011001e, extendPacket0 0xe00160001000e, extendPacket0 0x208a01e01441410a⟩,
      ⟨extendPacket0 0x40124012d01b3, extendPacket0 0x12002a00070049, extendPacket0 0x2828181830484b00⟩,
      ⟨extendPacket0 0x1a006c00250016, extendPacket0 0x1c002e000b004a, extendPacket0 0x8a2019824090a0a⟩,
      ⟨extendPacket0 0x1e00040011001e, extendPacket0 0xe00320001000e, extendPacket0 0x186000000000⟩], [
      ⟨0, 1, extendPacket0 0xbf4259625f70000⟩,
      ⟨0, 2, extendPacket0 0xa6e0000067c210e⟩,
      ⟨0, 3, extendPacket0 0x1afc00000c096180⟩,
      ⟨0, 4, extendPacket0 0x19a000000000000⟩,
      ⟨0, 5, extendPacket0 0x110800000000⟩,
      ⟨0, 6, extendPacket0 0x2b1a⟩,
      ⟨0, 7, extendPacket0 0x281e0000⟩,
      ⟨1, 2, extendPacket0 0x258d031f351f410f⟩,
      ⟨1, 3, extendPacket0 0x349e1803220a0000⟩,
      ⟨1, 4, extendPacket0 0x246d180300000000⟩,
      ⟨1, 5, extendPacket0 0x360000000000⟩,
      ⟨1, 6, extendPacket0 0x4a9a⟩,
      ⟨2, 3, extendPacket0 0x1810000210e⟩,
      ⟨2, 4, extendPacket0 0x1e001e000000000⟩,
      ⟨2, 5, extendPacket0 0x29e00000000⟩,
      ⟨3, 4, extendPacket0 0x7a000000000000⟩,
      ⟨3, 6, extendPacket0 0x208f⟩,
      ⟨4, 5, extendPacket0 0x6100000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4128

namespace Levine.ChartWalshPrice.SignedPivot5_4128

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 4128 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 4128 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4128

namespace Levine.ChartWalshPrice.SignedPivot5_4128

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 4128 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4128
