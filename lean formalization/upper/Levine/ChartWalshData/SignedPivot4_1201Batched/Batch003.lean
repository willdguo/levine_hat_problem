import Levine.ChartWalshData.SignedPivot4_1201Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1201

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x550055007200b2], 7, ![
    ⟨extendPacket1 0xd200d200310031, extendPacket1 0x6942694255015501⟩,
    ⟨extendPacket1 0x31003100e400e4, extendPacket1 0x5501550177087708⟩,
    ⟨extendPacket1 0x8000800080008, extendPacket1 0x7f807f807f807f80⟩,
    ⟨extendPacket1 0x700070007200b2, extendPacket1 0x644064460226f02⟩,
    ⟨extendPacket1 0x20002000d00070, extendPacket1 0x5000500f240644⟩,
    ⟨extendPacket1 0xe400e400600040, extendPacket1 0x7708770806400610⟩,
    ⟨extendPacket1 0xa000a0008000a0, extendPacket1 0x960096009300960⟩], [
    ⟨16, [
      ⟨extendPacket1 0x31003100310039, extendPacket1 0x2000200010005, extendPacket1 0x5500550055002a80⟩,
      ⟨extendPacket1 0xe300e300e10017, extendPacket1 0x300030011001b, extendPacket1 0x3003300350050a0a⟩,
      ⟨extendPacket1 0x800080005002e, extendPacket1 0x400040013001e, extendPacket1 0x660066000505208a⟩,
      ⟨extendPacket1 0xeb00eb00310039, extendPacket1 0x7000700010005, extendPacket1 0x303030300000000⟩], [
      ⟨0, 1, extendPacket1 0x70887088655125be⟩,
      ⟨0, 2, extendPacket1 0x632663260000029e⟩,
      ⟨0, 3, extendPacket1 0x619c1122⟩,
      ⟨0, 4, extendPacket1 0x555207aa⟩,
      ⟨1, 2, extendPacket1 0x60106010000029e⟩,
      ⟨1, 3, extendPacket1 0x41203b94⟩,
      ⟨1, 4, extendPacket1 0x362720⟩,
      ⟨2, 3, extendPacket1 0x8a2⟩,
      ⟨2, 4, extendPacket1 0x8a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x39003900e40008, extendPacket1 0x6000600020004, extendPacket1 0x2a802a8055001e00⟩,
      ⟨extendPacket1 0xe400e400e90026, extendPacket1 0x2000200015001a, extendPacket1 0x6600660005051e00⟩,
      ⟨extendPacket1 0x70007000d0008, extendPacket1 0x23002300170004, extendPacket1 0x4803480350050000⟩,
      ⟨extendPacket1 0xf000f00e40008, extendPacket1 0x27002700020004, extendPacket1 0x483048300000000⟩], [
      ⟨0, 1, extendPacket1 0x648c648c65511122⟩,
      ⟨0, 2, extendPacket1 0x2983298355521416⟩,
      ⟨0, 3, extendPacket1 0x619c0534⟩,
      ⟨0, 4, extendPacket1 0x55521122⟩,
      ⟨0, 5, extendPacket1 0x2121212100000000⟩,
      ⟨1, 2, extendPacket1 0x601060100000335⟩,
      ⟨1, 3, extendPacket1 0x41201ab5⟩,
      ⟨1, 4, extendPacket1 0x360601⟩,
      ⟨2, 3, extendPacket1 0x909⟩,
      ⟨2, 4, extendPacket1 0x909⟩,
      ⟨2, 5, extendPacket1 0xb850b8500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1100110008001f, extendPacket1 0x1200120004001f, extendPacket1 0x111111110780140a⟩,
      ⟨extendPacket1 0x28002800230016, extendPacket1 0x1400140029002a, extendPacket1 0x198019800303140a⟩,
      ⟨extendPacket1 0x190019002b001f, extendPacket1 0x160016002d001f, extendPacket1 0x891089104830000⟩], [
      ⟨0, 1, extendPacket1 0xd840d846600029e⟩,
      ⟨0, 2, extendPacket1 0x5500550019d1416⟩,
      ⟨0, 3, extendPacket1 0x64cc029e⟩,
      ⟨0, 4, extendPacket1 0x1688⟩,
      ⟨0, 5, extendPacket1 0x1688⟩,
      ⟨1, 2, extendPacket1 0x1089108922460909⟩,
      ⟨1, 3, extendPacket1 0x63501980⟩,
      ⟨1, 4, extendPacket1 0x1ab⟩,
      ⟨1, 5, extendPacket1 0x60101ab⟩,
      ⟨2, 3, extendPacket1 0x208a1122⟩,
      ⟨2, 4, extendPacket1 0x76007600000000⟩,
      ⟨2, 5, extendPacket1 0x19d0000⟩,
      ⟨3, 4, extendPacket1 0x1ab⟩,
      ⟨3, 5, extendPacket1 0x1ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1201

namespace Levine.ChartWalshPrice.SignedPivot4_1201

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1201 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1201 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1201

namespace Levine.ChartWalshPrice.SignedPivot4_1201

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1201 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1201

namespace Levine.ChartWalshPrice.SignedPivot4_1201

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

end Levine.ChartWalshPrice.SignedPivot4_1201

namespace Levine.ChartWalshPrice.SignedPivot4_1201

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0xb800bc], 7, ![
    ⟨extendPacket2 0x310031, extendPacket2 0x55015501⟩,
    ⟨extendPacket2 0xba00ba, extendPacket2 0x10821082⟩,
    ⟨extendPacket2 0xe400ec, extendPacket2 0x77080888⟩,
    ⟨extendPacket2 0x180018, extendPacket2 0x7f847f84⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x6100610⟩,
    ⟨extendPacket2 0x680068, extendPacket2 0x79c079c0⟩,
    ⟨extendPacket2 0xc800c8, extendPacket2 0x70a070a0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x3100b5, extendPacket2 0x10025, extendPacket2 0x55002409⟩,
      ⟨extendPacket2 0xe4000f, extendPacket2 0x40027, extendPacket2 0x33000483⟩,
      ⟨extendPacket2 0x180017, extendPacket2 0x8002f, extendPacket2 0x7800a0a⟩,
      ⟨extendPacket2 0x1e0028, extendPacket2 0x160030, extendPacket2 0x61802a80⟩], [
      ⟨0, 1, extendPacket2 0x412015d9⟩,
      ⟨0, 2, extendPacket2 0x41201980⟩,
      ⟨0, 3, extendPacket2 0x147234f8⟩,
      ⟨0, 4, extendPacket2 0x50021666⟩,
      ⟨1, 2, extendPacket2 0x30e51089⟩,
      ⟨1, 3, extendPacket2 0x10891b7a⟩,
      ⟨1, 4, extendPacket2 0x10891089⟩,
      ⟨2, 3, extendPacket2 0x3512b79⟩,
      ⟨2, 4, extendPacket2 0x212108a2⟩,
      ⟨3, 4, extendPacket2 0x268b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x290029, extendPacket2 0x90009, extendPacket2 0x2852805⟩,
      ⟨extendPacket2 0x460027, extendPacket2 0xe0017, extendPacket2 0x18064803⟩,
      ⟨extendPacket2 0x2f00e2, extendPacket2 0x17001a, extendPacket2 0x10896006⟩,
      ⟨extendPacket2 0x60029, extendPacket2 0x1e0009, extendPacket2 0xa0a0000⟩], [
      ⟨0, 1, extendPacket2 0x14d01ab⟩,
      ⟨0, 2, extendPacket2 0x153f4065⟩,
      ⟨0, 3, extendPacket2 0x14d60ef⟩,
      ⟨0, 4, extendPacket2 0x6011067⟩,
      ⟨1, 2, extendPacket2 0x129508a2⟩,
      ⟨1, 3, extendPacket2 0x11c421cf⟩,
      ⟨1, 4, extendPacket2 0x106f1089⟩,
      ⟨2, 3, extendPacket2 0x14d08a2⟩,
      ⟨2, 4, extendPacket2 0x60108a2⟩,
      ⟨3, 4, extendPacket2 0x8a22064⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe30031, extendPacket2 0x230001, extendPacket2 0x24425500⟩,
      ⟨extendPacket2 0x7000e, extendPacket2 0x27001e, extendPacket2 0xa41410a⟩,
      ⟨extendPacket2 0x1f0026, extendPacket2 0x2f002e, extendPacket2 0x483140a⟩,
      ⟨extendPacket2 0x280031, extendPacket2 0x300001, extendPacket2 0x2a800000⟩], [
      ⟨0, 1, extendPacket2 0x55bc⟩,
      ⟨0, 2, extendPacket2 0x22704470⟩,
      ⟨0, 3, extendPacket2 0xea35552⟩,
      ⟨0, 4, extendPacket2 0x74c4120⟩,
      ⟨0, 5, extendPacket2 0x149c⟩,
      ⟨1, 2, extendPacket2 0x229618c5⟩,
      ⟨1, 3, extendPacket2 0x8a20909⟩,
      ⟨1, 4, extendPacket2 0xee⟩,
      ⟨1, 5, extendPacket2 0x1ab⟩,
      ⟨2, 3, extendPacket2 0x8a20000⟩,
      ⟨2, 4, extendPacket2 0x272000ee⟩,
      ⟨2, 5, extendPacket2 0xe601ab⟩,
      ⟨3, 4, extendPacket2 0x8a20000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe20018, extendPacket2 0x1a0008, extendPacket2 0x60061e00⟩,
      ⟨extendPacket2 0x2e0016, extendPacket2 0x2e0016, extendPacket2 0x60061e00⟩], [
      ⟨0, 1, extendPacket2 0x550⟩,
      ⟨0, 2, extendPacket2 0x50020550⟩,
      ⟨0, 4, extendPacket2 0x41200000⟩,
      ⟨0, 5, extendPacket2 0x50020000⟩,
      ⟨1, 2, extendPacket2 0x112218c5⟩,
      ⟨1, 3, extendPacket2 0x13d8⟩,
      ⟨1, 4, extendPacket2 0xe61089⟩,
      ⟨1, 5, extendPacket2 0x11220000⟩,
      ⟨2, 3, extendPacket2 0xe60bf3⟩,
      ⟨2, 4, extendPacket2 0x212108a2⟩,
      ⟨2, 5, extendPacket2 0x22960000⟩,
      ⟨3, 4, extendPacket2 0xe60601⟩,
      ⟨3, 5, extendPacket2 0x21c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1201

namespace Levine.ChartWalshPrice.SignedPivot4_1201

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1201 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1201 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1201
