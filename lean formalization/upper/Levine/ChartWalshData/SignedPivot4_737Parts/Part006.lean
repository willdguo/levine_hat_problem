import Levine.ChartWalshData.SignedPivot4_737Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 737 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x56005600b700b3, 0x3b003b00d900d5], 6, ![
    ⟨extendPacket1 0xd100d100fa00f1, extendPacket1 0x4c414c4100a24c11⟩,
    ⟨extendPacket1 0x92009200b90008, extendPacket1 0x7e427e4232a17f80⟩,
    ⟨extendPacket1 0xf000f0009000b2, extendPacket1 0x1944194418247e12⟩,
    ⟨extendPacket1 0x28002800240090, extendPacket1 0x7fd07fd078281824⟩,
    ⟨extendPacket1 0x440044004800a4, extendPacket1 0x794879487eb06008⟩,
    ⟨extendPacket1 0x80008000e000e0, extendPacket1 0x1820182019401940⟩], [
    ⟨16, [
      ⟨extendPacket1 0x43004300430008, extendPacket1 0x3000300030002, extendPacket1 0x3003300330030780⟩,
      ⟨extendPacket1 0x6c006c006a0022, extendPacket1 0x1800180005000c, extendPacket1 0x618061818060606⟩,
      ⟨extendPacket1 0x2f002f0024002a, extendPacket1 0x1b001b0008000e, extendPacket1 0x140a140a28280186⟩,
      ⟨extendPacket1 0x120012000d0008, extendPacket1 0x220022000e0002, extendPacket1 0x22222222002d0000⟩,
      ⟨extendPacket1 0x1b001b00430008, extendPacket1 0x2f002f00030002, extendPacket1 0x33003300000000⟩], [
      ⟨0, 1, extendPacket1 0x24562456307b1812⟩,
      ⟨0, 2, extendPacket1 0x1d511d51183e0000⟩,
      ⟨0, 3, extendPacket1 0x83f083f00001c82⟩,
      ⟨0, 4, extendPacket1 0x11c011c00000000⟩,
      ⟨0, 5, extendPacket1 0x1061106100000000⟩,
      ⟨1, 2, extendPacket1 0x7420742105d07d2⟩,
      ⟨1, 3, extendPacket1 0x1330133020190b85⟩,
      ⟨1, 4, extendPacket1 0x103e103e00000000⟩,
      ⟨1, 5, extendPacket1 0x2208220800000000⟩,
      ⟨2, 3, extendPacket1 0x2120212085c0000⟩,
      ⟨2, 5, extendPacket1 0x860086000000000⟩,
      ⟨3, 4, extendPacket1 0x212021200000000⟩,
      ⟨3, 5, extendPacket1 0x83f083f00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x21002100290043, extendPacket1 0x5000500060005, extendPacket1 0x5005500528053003⟩,
      ⟨extendPacket1 0x280028000b0016, extendPacket1 0x8000800130014, extendPacket1 0x7800780048031212⟩,
      ⟨extendPacket1 0x9000900220019, extendPacket1 0xd000d00150023, extendPacket1 0x2805280560062211⟩], [
      ⟨0, 1, extendPacket1 0x30243024307b1257⟩,
      ⟨0, 2, extendPacket1 0x4938493810ce0013⟩,
      ⟨0, 3, extendPacket1 0x4107410708f00000⟩,
      ⟨0, 5, extendPacket1 0x13⟩,
      ⟨1, 2, extendPacket1 0x3269326928452208⟩,
      ⟨1, 3, extendPacket1 0x1061106140b40000⟩,
      ⟨1, 4, extendPacket1 0x28451244⟩,
      ⟨1, 5, extendPacket1 0x2208⟩,
      ⟨2, 3, extendPacket1 0x24d024d60010000⟩,
      ⟨2, 4, extendPacket1 0x8cf0013⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf000f000060025, extendPacket1 0x40004001d0039, extendPacket1 0x114411441806002d⟩,
      ⟨extendPacket1 0x70007001a002d, extendPacket1 0x1300130021003b, extendPacket1 0x94209421980002d⟩,
      ⟨extendPacket1 0x260026008a0025, extendPacket1 0x16001600250039, extendPacket1 0x1806180601860000⟩], [
      ⟨0, 1, extendPacket1 0x103e103e124c6001⟩,
      ⟨0, 2, extendPacket1 0x1942194218010000⟩,
      ⟨0, 3, extendPacket1 0x8630000⟩,
      ⟨0, 4, extendPacket1 0x22e6482⟩,
      ⟨0, 5, extendPacket1 0x3f0000⟩,
      ⟨1, 2, extendPacket1 0x2106210638180000⟩,
      ⟨1, 3, extendPacket1 0x10620024⟩,
      ⟨1, 4, extendPacket1 0x1061106110624408⟩,
      ⟨1, 5, extendPacket1 0x183e0000⟩,
      ⟨2, 3, extendPacket1 0x28450000⟩,
      ⟨2, 4, extendPacket1 0x2106210608cf0000⟩,
      ⟨2, 5, extendPacket1 0x91c0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xe000e00f1001e, extendPacket1 0x1e001e00120016, extendPacket1 0x198019844112112⟩,
      ⟨extendPacket1 0x150015006c0007, extendPacket1 0x31003100180035, extendPacket1 0x909090906180303⟩,
      ⟨extendPacket1 0x6b006b002f00f9, extendPacket1 0xb000b001b0003, extendPacket1 0x8910891208a2211⟩,
      ⟨extendPacket1 0xe000e0017001e, extendPacket1 0x1e001e002f0016, extendPacket1 0x48030000⟩,
      ⟨extendPacket1 0xe000e0048001e, extendPacket1 0x1e001e00100016, extendPacket1 0x2a800000⟩], [
      ⟨0, 1, extendPacket1 0x1801180132f9485f⟩,
      ⟨0, 2, extendPacket1 0x18920013⟩,
      ⟨0, 3, extendPacket1 0x9b309b340180000⟩,
      ⟨0, 4, extendPacket1 0x83f083f022e6491⟩,
      ⟨0, 5, extendPacket1 0x18011801003f0d97⟩,
      ⟨1, 2, extendPacket1 0x21592159388b221b⟩,
      ⟨1, 3, extendPacket1 0x229b0000⟩,
      ⟨1, 4, extendPacket1 0x24d024d0c736600⟩,
      ⟨1, 5, extendPacket1 0x18010f06⟩,
      ⟨2, 3, extendPacket1 0x1d301d368620000⟩,
      ⟨2, 4, extendPacket1 0x201a201a08630000⟩,
      ⟨2, 5, extendPacket1 0x143014318010013⟩,
      ⟨3, 4, extendPacket1 0x2dd02dd44370000⟩,
      ⟨3, 5, extendPacket1 0x40270000⟩,
      ⟨4, 5, extendPacket1 0x5f005f00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
