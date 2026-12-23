import Levine.ChartWalshData.SignedPivot4_2471Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2471 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2471 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2471 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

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

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x320032003200180022001700ac00bc], 7, ![
    ⟨extendPacket2 0x310031003100d900110011001100d1, extendPacket2 0x55055505550504c15541554155417b41⟩,
    ⟨extendPacket2 0xb400b400b400620084005200a200a2, extendPacket2 0x5508550855086502555865524b024b02⟩,
    ⟨extendPacket2 0xc800c800c8007c00c800c8007400b4, extendPacket2 0x5180518051800488518051807b085508⟩,
    ⟨extendPacket2 0x620062006200200010002000e000e0, extendPacket2 0x6502650265020044001400442e442e44⟩,
    ⟨extendPacket2 0x300030003000f8006200b400f00030, extendPacket2 0x500050005051d0650255082e500050⟩,
    ⟨extendPacket2 0x800080008000800080008000400040, extendPacket2 0x2d202d202d202d202d202d2003200320⟩,
    ⟨extendPacket2 0xc000c000c000c000c000c000c800c8, extendPacket2 0x2e002e002e002e002e002e0051805180⟩], [
    ⟨16, [
      ⟨extendPacket2 0x100010001001e0011002e00110016, extendPacket2 0x110011001100060001001600010006, extendPacket2 0x50505050505208a1441211214411e00⟩,
      ⟨extendPacket2 0x9a009a009a009b0094003f00360092, extendPacket2 0x1c001c001c000b000a0017000e0012, extendPacket2 0x34803480348001861144048306060942⟩,
      ⟨extendPacket2 0x2e002e002e003e0073008000260026, extendPacket2 0x1e001e001e000e0011002000160016, extendPacket2 0x208a208a208a018630032d0012121212⟩,
      ⟨extendPacket2 0x1f001f001f009a00aa000b00010001, extendPacket2 0x1f001f001f00120014002700190019, extendPacket2 0x140a140a140a10c23480003300550550⟩,
      ⟨extendPacket2 0x80008000800043003e003a00110016, extendPacket2 0x20002000200013001e002e00010006, extendPacket2 0x2d002d002d003003018608a200000000⟩,
      ⟨extendPacket2 0x3400340034001f0011002e00110016, extendPacket2 0x2200220022001f0001001600010006, extendPacket2 0x282828282828004b0000000000000000⟩,
      ⟨extendPacket2 0x500050005001e0011002e00110016, extendPacket2 0x230023002300060001001600010006, extendPacket2 0x2d002d002d00000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x16a716a716a7222210c016b0149c0000⟩,
      ⟨0, 2, extendPacket2 0x99112201ec16a20da0⟩,
      ⟨0, 3, extendPacket2 0x11221122112206e710c0000004150000⟩,
      ⟨0, 4, extendPacket2 0x785078507851122352b07c712b71970⟩,
      ⟨0, 5, extendPacket2 0x16a716a716a700000000062b00000000⟩,
      ⟨1, 2, extendPacket2 0x78007800780222201b72265000005a7⟩,
      ⟨1, 3, extendPacket2 0x62b000001ab023e0000⟩,
      ⟨1, 4, extendPacket2 0x222201b73355023e0055⟩,
      ⟨1, 5, extendPacket2 0x1b021b021b0200000000281000000000⟩,
      ⟨2, 3, extendPacket2 0x17091709170900cc01b701ab005505f2⟩,
      ⟨2, 4, extendPacket2 0x1ab352b0780005505f2⟩,
      ⟨2, 5, extendPacket2 0xb8b00000000⟩,
      ⟨3, 4, extendPacket2 0x1b7000000550272⟩,
      ⟨3, 5, extendPacket2 0xa2000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x310031003100210001001100a20031, extendPacket2 0x10001000100110009000100020009, extendPacket2 0x505050505055500550014414b000505⟩,
      ⟨extendPacket2 0xaa00aa00aa003f002e003100270093, extendPacket2 0xc000c000c001700160009000f000b, extendPacket2 0x34803480348034806018050503030606⟩,
      ⟨extendPacket2 0x9b009b009b003b0080009400430027, extendPacket2 0xd000d000d0023002000180013000f, extendPacket2 0x1860186018640a12d00114430030303⟩,
      ⟨extendPacket2 0x1e001e001e00250091001100340031, extendPacket2 0xe000e000e00250021000100240009, extendPacket2 0x208a208a208a21211860000078000000⟩,
      ⟨extendPacket2 0x2f002f002f00210004001100a20031, extendPacket2 0xf000f000f00110022000100020009, extendPacket2 0x10891089108900000078000000000000⟩], [
      ⟨0, 1, extendPacket2 0x108910891089005540c2000051fc0055⟩,
      ⟨0, 2, extendPacket2 0x50005000506e74120000072750227⟩,
      ⟨0, 3, extendPacket2 0x16a716a716a70000578216e501ab0000⟩,
      ⟨0, 4, extendPacket2 0x78051e0112210890000⟩,
      ⟨0, 5, extendPacket2 0x7801d60000050020000⟩,
      ⟨1, 2, extendPacket2 0x1c00002b9705a7⟩,
      ⟨1, 3, extendPacket2 0x222222222222000000000000026b0055⟩,
      ⟨1, 4, extendPacket2 0x756c23dc000001ab0000⟩,
      ⟨1, 5, extendPacket2 0x652901fe000000000000⟩,
      ⟨2, 3, extendPacket2 0x17091709170900000000000000000000⟩,
      ⟨2, 4, extendPacket2 0x10453300000021e20000⟩,
      ⟨2, 5, extendPacket2 0x1320000000028020000⟩,
      ⟨3, 4, extendPacket2 0x4700000000⟩,
      ⟨4, 5, extendPacket2 0x2389000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2a002a002a009e003f009a00370017, extendPacket2 0x2c002c002c0026001700060017001f, extendPacket2 0x8a208a208a208a2048310c209090909⟩,
      ⟨extendPacket2 0x1b001b001b001b0015009100250025, extendPacket2 0x2d002d002d002b0023002100250025, extendPacket2 0x8a208a208a204832828186009090909⟩,
      ⟨extendPacket2 0x2a002a002a00050014001a00370017, extendPacket2 0x2c002c002c002d002a00260017001f, extendPacket2 0xc21282808a200000000⟩,
      ⟨extendPacket2 0x2a002a002a009e003b009a00370017, extendPacket2 0x2c002c002c0026003500060017001f, extendPacket2 0x483000000000000⟩], [
      ⟨0, 1, extendPacket2 0x62b062b32ec13491925⟩,
      ⟨0, 2, extendPacket2 0x7800780078006e70662174e00000780⟩,
      ⟨0, 3, extendPacket2 0x11221122112206b201e2000000000c0b⟩,
      ⟨0, 4, extendPacket2 0x23c0000001ab0807⟩,
      ⟨0, 5, extendPacket2 0xa200a200a200a204d2b392003950807⟩,
      ⟨1, 2, extendPacket2 0x13201e2000010891089⟩,
      ⟨1, 3, extendPacket2 0x62b0049000000000000⟩,
      ⟨1, 4, extendPacket2 0x1e2000009e00000⟩,
      ⟨1, 5, extendPacket2 0xa2000000a6700000000⟩,
      ⟨2, 3, extendPacket2 0x170917091709000000000000000001ab⟩,
      ⟨2, 4, extendPacket2 0x1670000000001ab01ab⟩,
      ⟨2, 5, extendPacket2 0x7800da0081e038c⟩,
      ⟨3, 4, extendPacket2 0x2389000000000000⟩,
      ⟨3, 5, extendPacket2 0xa200a20000000000000⟩,
      ⟨4, 5, extendPacket2 0x408b000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471
