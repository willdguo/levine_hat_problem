import Levine.ChartWalshData.SignedPivot4_1284Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1284 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1284 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1284 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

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

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xb90093009f00d1], 7, ![
    ⟨extendPacket1 0x92003100310052, extendPacket1 0x2542550155016042⟩,
    ⟨extendPacket1 0xa4006400520024, extendPacket1 0x3b087e0860427828⟩,
    ⟨extendPacket1 0xf1000800a400c8, extendPacket1 0x10017f803b083a80⟩,
    ⟨extendPacket1 0xd0005200d000f1, extendPacket1 0x4504604245041001⟩,
    ⟨extendPacket1 0xe0002000200020, extendPacket1 0x4550005000500050⟩,
    ⟨extendPacket1 0x40004000400050, extendPacket1 0x620062006200624⟩,
    ⟨extendPacket1 0xc800d000c800c0, extendPacket1 0x3a8045043a804500⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1a003100230024, extendPacket1 0x61000100230002, extendPacket1 0x1980550033002828⟩,
      ⟨extendPacket1 0x2c0016000500c8, extendPacket1 0x62001a002d0004, extendPacket1 0x5280c122d002a80⟩,
      ⟨extendPacket1 0xfc001e006000f7, extendPacket1 0x6a001e0030003b, extendPacket1 0x408c409206600618⟩,
      ⟨extendPacket1 0xd001500f5001b, extendPacket1 0x6e00230035003d, extendPacket1 0x50050909007804b0⟩,
      ⟨extendPacket1 0xfa001d00140024, extendPacket1 0x710027003c0002, extendPacket1 0xc12108918180000⟩,
      ⟨extendPacket1 0xb003100230024, extendPacket1 0x75000100230002, extendPacket1 0x33000000000000⟩], [
      ⟨0, 1, extendPacket1 0x227078041184287c⟩,
      ⟨0, 2, extendPacket1 0x10db54ab190c2ad4⟩,
      ⟨0, 3, extendPacket1 0x618005280000⟩,
      ⟨0, 4, extendPacket1 0x528410a14fe0000⟩,
      ⟨0, 5, extendPacket1 0x2a8000002a80000⟩,
      ⟨0, 6, extendPacket1 0x2194000000000000⟩,
      ⟨1, 2, extendPacket1 0x1221052822700a20⟩,
      ⟨1, 3, extendPacket1 0x2a80c2520d8002c⟩,
      ⟨1, 4, extendPacket1 0x1be50c250000007e⟩,
      ⟨1, 5, extendPacket1 0x436180100000528⟩,
      ⟨1, 6, extendPacket1 0x2194000000000000⟩,
      ⟨2, 3, extendPacket1 0x509d01d710890284⟩,
      ⟨2, 4, extendPacket1 0x10db01d70a2002d6⟩,
      ⟨2, 5, extendPacket1 0x2a8018504250780⟩,
      ⟨3, 4, extendPacket1 0x520000⟩,
      ⟨3, 6, extendPacket1 0x2a8000000000000⟩,
      ⟨4, 5, extendPacket1 0x2a8000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x21003900f90004, extendPacket1 0xc000500410012, extendPacket1 0x50052a8066001818⟩,
      ⟨extendPacket1 0x170024000f0019, extendPacket1 0xf00220047001c, extendPacket1 0x410a282824090891⟩,
      ⟨extendPacket1 0x11002c00290008, extendPacket1 0x14002600490044, extendPacket1 0x1111052802851980⟩,
      ⟨extendPacket1 0x60023001e0015, extendPacket1 0x1b00290056004a, extendPacket1 0x1e030340920909⟩,
      ⟨extendPacket1 0x21002b00ff0004, extendPacket1 0xc002d005f0012, extendPacket1 0x483001e0000⟩], [
      ⟨0, 1, extendPacket1 0x4e0265f72850⟩,
      ⟨0, 2, extendPacket1 0x52032d30032850⟩,
      ⟨0, 3, extendPacket1 0x40146180108920d8⟩,
      ⟨0, 4, extendPacket1 0x11e000041580000⟩,
      ⟨0, 6, extendPacket1 0x11840000⟩,
      ⟨1, 2, extendPacket1 0x11e090d62252222⟩,
      ⟨1, 3, extendPacket1 0x40146600015f302f⟩,
      ⟨1, 4, extendPacket1 0x11e0000000008da⟩,
      ⟨1, 5, extendPacket1 0x280200000780⟩,
      ⟨1, 6, extendPacket1 0x2a80d8c⟩,
      ⟨2, 3, extendPacket1 0x1197208a14ac1089⟩,
      ⟨2, 4, extendPacket1 0x10db000002a808da⟩,
      ⟨2, 5, extendPacket1 0x2a800000528⟩,
      ⟨2, 6, extendPacket1 0x11840d8c⟩,
      ⟨3, 4, extendPacket1 0x11e0000015f10db⟩,
      ⟨3, 5, extendPacket1 0x528⟩,
      ⟨3, 6, extendPacket1 0x2a8158d⟩,
      ⟨4, 6, extendPacket1 0x2a80000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4200120031001d, extendPacket1 0x900280001000e, extendPacket1 0x6006606055004209⟩,
      ⟨extendPacket1 0x27001a00f600f3, extendPacket1 0x17002c00060029, extendPacket1 0x420901e04b004242⟩,
      ⟨extendPacket1 0xf700f00026001f, extendPacket1 0x1f0050000e002f, extendPacket1 0x60641141e00004b⟩,
      ⟨extendPacket1 0x1500f80031001d, extendPacket1 0x2600540001000e, extendPacket1 0x2409209400000000⟩], [
      ⟨0, 1, extendPacket1 0x32ab43a2752c715b⟩,
      ⟨0, 2, extendPacket1 0x3003000070046356⟩,
      ⟨0, 3, extendPacket1 0x4470000005281089⟩,
      ⟨0, 4, extendPacket1 0x4422442200000000⟩,
      ⟨0, 5, extendPacket1 0x2614578600006180⟩,
      ⟨0, 6, extendPacket1 0x442200000000⟩,
      ⟨1, 2, extendPacket1 0x222200002222⟩,
      ⟨1, 3, extendPacket1 0x6236600500000000⟩,
      ⟨1, 4, extendPacket1 0x1089242700000000⟩,
      ⟨1, 5, extendPacket1 0x108936060000388b⟩,
      ⟨1, 6, extendPacket1 0x25a200000000⟩,
      ⟨2, 3, extendPacket1 0x401401851f810000⟩,
      ⟨2, 4, extendPacket1 0x108901d700000000⟩,
      ⟨2, 5, extendPacket1 0x108902a800000a20⟩,
      ⟨2, 6, extendPacket1 0x18500000000⟩,
      ⟨3, 4, extendPacket1 0x4046000000000000⟩,
      ⟨3, 5, extendPacket1 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe00008001100ec, extendPacket1 0x10000400110006, extendPacket1 0x5501980414102a8⟩,
      ⟨extendPacket1 0xc1001100f00017, extendPacket1 0x1c00110018006b, extendPacket1 0x55111141140348⟩,
      ⟨extendPacket1 0x23001900c100fb, extendPacket1 0x2500150019006d, extendPacket1 0x3030891005501e0⟩,
      ⟨extendPacket1 0x20008001100ec, extendPacket1 0x29000400110006, extendPacket1 0x606000000000000⟩], [
      ⟨0, 1, extendPacket1 0x16456c204158287c⟩,
      ⟨0, 2, extendPacket1 0x119715a100002ad4⟩,
      ⟨0, 3, extendPacket1 0x24ee6180010d0000⟩,
      ⟨0, 4, extendPacket1 0x528142400520000⟩,
      ⟨0, 5, extendPacket1 0x780000000000000⟩,
      ⟨1, 2, extendPacket1 0x3b624270000208a⟩,
      ⟨1, 3, extendPacket1 0x378360054158002c⟩,
      ⟨1, 4, extendPacket1 0x11c50c2500000000⟩,
      ⟨1, 5, extendPacket1 0x1197000000000528⟩,
      ⟨1, 6, extendPacket1 0x528⟩,
      ⟨2, 3, extendPacket1 0x1197215d00000284⟩,
      ⟨2, 4, extendPacket1 0x10db01d700000000⟩,
      ⟨2, 5, extendPacket1 0x1089000000000780⟩,
      ⟨2, 6, extendPacket1 0x780⟩,
      ⟨3, 4, extendPacket1 0x11e000000000000⟩,
      ⟨3, 5, extendPacket1 0x11e000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf3002800030002, extendPacket1 0x2d001400330021, extendPacket1 0x2222078033000606⟩,
      ⟨extendPacket1 0x4002700c80026, extendPacket1 0x32001b00400023, extendPacket1 0x181803032a800606⟩,
      ⟨extendPacket1 0x13002f00180002, extendPacket1 0x3d001f00480021, extendPacket1 0x3333048319800000⟩,
      ⟨extendPacket1 0x25002800030002, extendPacket1 0x3e001400330021, extendPacket1 0x909000000000000⟩], [
      ⟨0, 1, extendPacket1 0x464660011842802⟩,
      ⟨0, 2, extendPacket1 0x11c5018533a66908⟩,
      ⟨0, 3, extendPacket1 0x4158618000000000⟩,
      ⟨0, 4, extendPacket1 0x609e0000508e0000⟩,
      ⟨0, 5, extendPacket1 0x508e0000⟩,
      ⟨0, 6, extendPacket1 0x410a0000⟩,
      ⟨1, 2, extendPacket1 0x191f23a700006304⟩,
      ⟨1, 3, extendPacket1 0x1d29660000000000⟩,
      ⟨1, 4, extendPacket1 0x520000608d0000⟩,
      ⟨1, 5, extendPacket1 0x608d0504⟩,
      ⟨1, 6, extendPacket1 0x62250000⟩,
      ⟨2, 3, extendPacket1 0x208a1f810000⟩,
      ⟨2, 4, extendPacket1 0x52000003a50000⟩,
      ⟨2, 5, extendPacket1 0x7800000⟩,
      ⟨2, 6, extendPacket1 0x12210000⟩,
      ⟨3, 4, extendPacket1 0x52000000000000⟩,
      ⟨3, 6, extendPacket1 0x2a80000⟩,
      ⟨4, 5, extendPacket1 0x2a8000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf5000700250022, extendPacket1 0x36000b003d0031, extendPacket1 0x4848004b09090606⟩,
      ⟨extendPacket1 0xc8000f004c0006, extendPacket1 0x40000f00540033, extendPacket1 0x2a80004b01980606⟩,
      ⟨extendPacket1 0xfe000700090022, extendPacket1 0x43000b00590031, extendPacket1 0x4c8000008910000⟩,
      ⟨extendPacket1 0x18000700250022, extendPacket1 0x48000b003d0031, extendPacket1 0x6600000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2a8078041582802⟩,
      ⟨0, 2, extendPacket1 0x14c060542af6908⟩,
      ⟨0, 3, extendPacket1 0x5280000410a0000⟩,
      ⟨0, 4, extendPacket1 0x14c000000520000⟩,
      ⟨0, 5, extendPacket1 0x14c0000010d0000⟩,
      ⟨0, 6, extendPacket1 0x3e4000003a50000⟩,
      ⟨1, 2, extendPacket1 0x888052840556304⟩,
      ⟨1, 3, extendPacket1 0x6600000041580000⟩,
      ⟨1, 4, extendPacket1 0x888000000000000⟩,
      ⟨1, 5, extendPacket1 0x888000000000504⟩,
      ⟨1, 6, extendPacket1 0x888000000000000⟩,
      ⟨2, 3, extendPacket1 0x410a005202a80000⟩,
      ⟨2, 4, extendPacket1 0x520000⟩,
      ⟨2, 5, extendPacket1 0x8880000⟩,
      ⟨2, 6, extendPacket1 0x8880000⟩,
      ⟨3, 4, extendPacket1 0x410a000000520000⟩,
      ⟨3, 5, extendPacket1 0x410a000000000000⟩,
      ⟨3, 6, extendPacket1 0x410a000002a80000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2e00030017000a, extendPacket1 0x4b0039000f0065, extendPacket1 0x6006003342420186⟩,
      ⟨extendPacket1 0x1e000b0012002e, extendPacket1 0x53003d00220067, extendPacket1 0x4092003342420186⟩,
      ⟨extendPacket1 0xf800030017000a, extendPacket1 0x580039000f0065, extendPacket1 0x2094000000000000⟩], [
      ⟨0, 1, extendPacket1 0x464000000522802⟩,
      ⟨0, 2, extendPacket1 0x60543a26908⟩,
      ⟨0, 3, extendPacket1 0x609e0000410a0000⟩,
      ⟨0, 4, extendPacket1 0x609e000000000000⟩,
      ⟨0, 5, extendPacket1 0x780410a0000⟩,
      ⟨0, 6, extendPacket1 0x2194000000000000⟩,
      ⟨1, 2, extendPacket1 0x60500526180⟩,
      ⟨1, 3, extendPacket1 0x2614000000520000⟩,
      ⟨1, 4, extendPacket1 0x52000000000000⟩,
      ⟨1, 5, extendPacket1 0x60500520504⟩,
      ⟨1, 6, extendPacket1 0x2194000000000504⟩,
      ⟨2, 3, extendPacket1 0x5207800000⟩,
      ⟨2, 4, extendPacket1 0x5200000000⟩,
      ⟨2, 5, extendPacket1 0x32d07800000⟩,
      ⟨3, 4, extendPacket1 0x4014000000000000⟩,
      ⟨3, 6, extendPacket1 0x2a8000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf00f70006002a, extendPacket1 0x47005b001e0075, extendPacket1 0x1441001e06060186⟩,
      ⟨extendPacket1 0x2800ff00f3000e, extendPacket1 0x50005f002b0077, extendPacket1 0x1e00001e06060186⟩,
      ⟨extendPacket1 0x900f70006002a, extendPacket1 0x5c005b001e0075, extendPacket1 0xa41000000000000⟩], [
      ⟨0, 1, extendPacket1 0x4640000208a2802⟩,
      ⟨0, 2, extendPacket1 0x15a1052861806908⟩,
      ⟨0, 3, extendPacket1 0x20d8000011840000⟩,
      ⟨0, 4, extendPacket1 0x464000044220000⟩,
      ⟨0, 5, extendPacket1 0x468a0000⟩,
      ⟨0, 6, extendPacket1 0x52800000000⟩,
      ⟨1, 2, extendPacket1 0x1bb7052840076180⟩,
      ⟨1, 3, extendPacket1 0x3a23000000000000⟩,
      ⟨1, 4, extendPacket1 0x40070000⟩,
      ⟨1, 5, extendPacket1 0x40070504⟩,
      ⟨1, 6, extendPacket1 0x78000000504⟩,
      ⟨2, 3, extendPacket1 0x1089005211840000⟩,
      ⟨2, 4, extendPacket1 0x1089005203a50000⟩,
      ⟨2, 5, extendPacket1 0x7800000⟩,
      ⟨2, 6, extendPacket1 0x32d00000000⟩,
      ⟨3, 4, extendPacket1 0x10d0000⟩,
      ⟨3, 5, extendPacket1 0x10d0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284
