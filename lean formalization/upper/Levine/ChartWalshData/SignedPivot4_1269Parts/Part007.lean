import Levine.ChartWalshData.SignedPivot4_1269Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1269 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1269 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1269 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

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

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x51005100a60096, 0xfa00fa00fa002b], 6, ![
    ⟨extendPacket2 0x2c002c00b90099, extendPacket2 0x7a807a8089108c1⟩,
    ⟨extendPacket2 0xfa00fa0072005a, extendPacket2 0x3d823d8260121fc2⟩,
    ⟨extendPacket2 0x310031001800b8, extendPacket2 0x550155017f845dc4⟩,
    ⟨extendPacket2 0x88008800640028, extendPacket2 0x5d905d907e087fd0⟩,
    ⟨extendPacket2 0x50005000480040, extendPacket2 0x624062479a00620⟩,
    ⟨extendPacket2 0xa000a000a000c4, extendPacket2 0x2240224022405c48⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31003100220009, extendPacket2 0x400040016000d, extendPacket2 0x5500550006060891⟩,
      ⟨extendPacket2 0x1d001d002c001a, extendPacket2 0x5000500180012, extendPacket2 0x42094209078008a2⟩,
      ⟨extendPacket2 0x13001300190013, extendPacket2 0x1e001e0021001f, extendPacket2 0x3333333302d00033⟩,
      ⟨extendPacket2 0x4000400010009, extendPacket2 0x2900290025000d, extendPacket2 0x78007800550000⟩,
      ⟨extendPacket2 0xf000f000170009, extendPacket2 0x300030002f000d, extendPacket2 0x2424242403030000⟩,
      ⟨extendPacket2 0xa000a00220009, extendPacket2 0x3200320016000d, extendPacket2 0x66006600000000⟩], [
      ⟨0, 1, extendPacket2 0x3e103e120cb0edb⟩,
      ⟨0, 2, extendPacket2 0x4539453928e60888⟩,
      ⟨0, 3, extendPacket2 0x9a009a00130888⟩,
      ⟨0, 4, extendPacket2 0x4330433091a0ae5⟩,
      ⟨0, 5, extendPacket2 0x6c906c9000004f6⟩,
      ⟨1, 2, extendPacket2 0x6053605327bc4422⟩,
      ⟨1, 3, extendPacket2 0x70da70da00130232⟩,
      ⟨1, 4, extendPacket2 0x10a510a50013060c⟩,
      ⟨1, 5, extendPacket2 0x20422042222240d4⟩,
      ⟨2, 3, extendPacket2 0x11b011b0c210000⟩,
      ⟨2, 4, extendPacket2 0x11b011b03cd0461⟩,
      ⟨2, 5, extendPacket2 0x21ef0000⟩,
      ⟨3, 4, extendPacket2 0x9a009a0ac40232⟩,
      ⟨3, 5, extendPacket2 0x2d602d600000000⟩,
      ⟨4, 5, extendPacket2 0x260026000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2c002c00180021, extendPacket2 0x1000100040005, extendPacket2 0x780078019800505⟩,
      ⟨extendPacket2 0x22002200160007, extendPacket2 0x1a001a000a0023, extendPacket2 0x606060618180303⟩,
      ⟨extendPacket2 0xe000e000e0026, extendPacket2 0x1b001b000e0026, extendPacket2 0x186018601980606⟩], [
      ⟨0, 1, extendPacket2 0xbf30bf308880653⟩,
      ⟨0, 2, extendPacket2 0xa72005f⟩,
      ⟨0, 3, extendPacket2 0xfc00fc00ac40000⟩,
      ⟨0, 4, extendPacket2 0x357035700000000⟩,
      ⟨0, 5, extendPacket2 0x97⟩,
      ⟨1, 2, extendPacket2 0x11084367⟩,
      ⟨1, 4, extendPacket2 0x4a904a900000000⟩,
      ⟨1, 5, extendPacket2 0x4534⟩,
      ⟨2, 3, extendPacket2 0x11080000⟩,
      ⟨2, 5, extendPacket2 0x97⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xb900b900830083, extendPacket2 0xc000c00130013, extendPacket2 0x891089111221122⟩,
      ⟨extendPacket2 0x260026000f000e, extendPacket2 0x330033002b002e, extendPacket2 0xa0a0a0a3003410a⟩,
      ⟨extendPacket2 0x17001700f0001d, extendPacket2 0x37003700340031, extendPacket2 0x303030324244209⟩,
      ⟨extendPacket2 0x88008800a10014, extendPacket2 0x800080005003c, extendPacket2 0x1980198005051860⟩,
      ⟨extendPacket2 0xa400a40083007b, extendPacket2 0x9000900130007, extendPacket2 0x1818181800000a41⟩], [
      ⟨0, 1, extendPacket2 0x1089108900a51f1b⟩,
      ⟨0, 2, extendPacket2 0x35703572ddd4043⟩,
      ⟨0, 3, extendPacket2 0x9a009a00a50840⟩,
      ⟨0, 4, extendPacket2 0x9a009a09ac0a2d⟩,
      ⟨0, 5, extendPacket2 0x9a009a00130ce9⟩,
      ⟨1, 2, extendPacket2 0x993099323b0175b⟩,
      ⟨1, 3, extendPacket2 0x888088822225326⟩,
      ⟨1, 4, extendPacket2 0x8880888206e0577⟩,
      ⟨1, 5, extendPacket2 0x88808880013119f⟩,
      ⟨2, 3, extendPacket2 0x11b011b18014043⟩,
      ⟨2, 4, extendPacket2 0x11b011b17ed4422⟩,
      ⟨2, 5, extendPacket2 0x11b011b148500c8⟩,
      ⟨3, 4, extendPacket2 0xac4026d⟩,
      ⟨3, 5, extendPacket2 0xc8⟩,
      ⟨4, 5, extendPacket2 0xa5026d⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x190019002300eb, extendPacket2 0x2c002c0033000b, extendPacket2 0x891089103030891⟩,
      ⟨extendPacket2 0x430043006400f8, extendPacket2 0xe000e00080014, extendPacket2 0x111111111e0010a4⟩,
      ⟨extendPacket2 0xaa00aa00af0061, extendPacket2 0x120012000b0015, extendPacket2 0x1860186140a5005⟩,
      ⟨extendPacket2 0x86008600c50068, extendPacket2 0x130013000d0018, extendPacket2 0x1806180609094830⟩], [
      ⟨0, 1, extendPacket2 0x1db31db300a51de1⟩,
      ⟨0, 2, extendPacket2 0x1cbb419d⟩,
      ⟨0, 3, extendPacket2 0x18101810ad70097⟩,
      ⟨0, 4, extendPacket2 0x5040504089b08d7⟩,
      ⟨0, 5, extendPacket2 0x181018100a504f6⟩,
      ⟨1, 2, extendPacket2 0x5991599137900461⟩,
      ⟨1, 3, extendPacket2 0x58105810025f4271⟩,
      ⟨1, 4, extendPacket2 0x1ca81ca80013060c⟩,
      ⟨1, 5, extendPacket2 0x8880888222240d4⟩,
      ⟨2, 3, extendPacket2 0x3684043⟩,
      ⟨2, 4, extendPacket2 0x1810461⟩,
      ⟨2, 5, extendPacket2 0x11b011b23a30000⟩,
      ⟨3, 4, extendPacket2 0xac40232⟩,
      ⟨3, 5, extendPacket2 0x9a009a00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x280028002d0028, extendPacket2 0x280028003d0008, extendPacket2 0x3480348050050780⟩,
      ⟨extendPacket2 0xfa00fa00cb002f, extendPacket2 0x200020003002b, extendPacket2 0x3480348048030483⟩,
      ⟨extendPacket2 0x280028006a00c3, extendPacket2 0x28002800060003, extendPacket2 0x18060303⟩], [
      ⟨0, 1, extendPacket2 0x17c117c120cb06c4⟩,
      ⟨0, 2, extendPacket2 0x1192119230e70000⟩,
      ⟨0, 3, extendPacket2 0x485048500130149⟩,
      ⟨0, 4, extendPacket2 0x89b0000⟩,
      ⟨0, 5, extendPacket2 0x485048500130097⟩,
      ⟨1, 2, extendPacket2 0x41904190524e0000⟩,
      ⟨1, 3, extendPacket2 0x7040704042714367⟩,
      ⟨1, 4, extendPacket2 0x40980000⟩,
      ⟨1, 5, extendPacket2 0x321d321d403d4422⟩,
      ⟨2, 3, extendPacket2 0x18a40000⟩,
      ⟨2, 4, extendPacket2 0x12c50000⟩,
      ⟨2, 5, extendPacket2 0x102c0000⟩,
      ⟨3, 4, extendPacket2 0xac40000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269
