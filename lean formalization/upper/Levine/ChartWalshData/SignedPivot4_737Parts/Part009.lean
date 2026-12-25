import Levine.ChartWalshData.SignedPivot4_737Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet3 = true)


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
def block3 : Section.Block 4 737 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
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
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0xd10055, 0xce00da], 6, ![
    ⟨extendPacket4 0x720039, extendPacket4 0x67022a81⟩,
    ⟨extendPacket4 0x2c007a, extendPacket4 0x7a81882⟩,
    ⟨extendPacket4 0x3100f8, extendPacket4 0x550166c4⟩,
    ⟨extendPacket4 0xc00020, extendPacket4 0x19100050⟩,
    ⟨extendPacket4 0x98004c, extendPacket4 0x67a406c8⟩,
    ⟨extendPacket4 0xe00088, extendPacket4 0x194067a0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2c0039, extendPacket4 0x20001, extendPacket4 0x5282a80⟩,
      ⟨extendPacket4 0x310019, extendPacket4 0x40009, extendPacket4 0x55002850⟩,
      ⟨extendPacket4 0x1d004c, extendPacket4 0x60010, extendPacket4 0x108904c8⟩,
      ⟨extendPacket4 0x2a006c, extendPacket4 0x190018, extendPacket4 0x8a20618⟩,
      ⟨extendPacket4 0x1b0039, extendPacket4 0x1d0001, extendPacket4 0x48030000⟩], [
      ⟨0, 1, extendPacket4 0x5f00000⟩,
      ⟨0, 2, extendPacket4 0x170f0000⟩,
      ⟨0, 3, extendPacket4 0x51092af8⟩,
      ⟨0, 4, extendPacket4 0x41580282⟩,
      ⟨1, 2, extendPacket4 0x12ff0000⟩,
      ⟨1, 3, extendPacket4 0xa00000⟩,
      ⟨1, 4, extendPacket4 0xa00000⟩,
      ⟨2, 3, extendPacket4 0x90f0483⟩,
      ⟨2, 4, extendPacket4 0x1730000⟩,
      ⟨3, 4, extendPacket4 0x5c⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf1000f, extendPacket4 0xc0013, extendPacket4 0x4411140a⟩,
      ⟨extendPacket4 0x60016, extendPacket4 0x1b001a, extendPacket4 0xc120a0a⟩,
      ⟨extendPacket4 0x17000a, extendPacket4 0x370026, extendPacket4 0x48031980⟩,
      ⟨extendPacket4 0xf1001c, extendPacket4 0xc003c, extendPacket4 0x780⟩], [
      ⟨0, 1, extendPacket4 0x5501002⟩,
      ⟨0, 2, extendPacket4 0x170f0a72⟩,
      ⟨0, 3, extendPacket4 0x5d5608ac⟩,
      ⟨0, 4, extendPacket4 0x4408287a⟩,
      ⟨0, 5, extendPacket4 0x4d070e02⟩,
      ⟨1, 2, extendPacket4 0x422516f0⟩,
      ⟨1, 3, extendPacket4 0x17300af⟩,
      ⟨1, 4, extendPacket4 0x10f1⟩,
      ⟨1, 5, extendPacket4 0x118d⟩,
      ⟨2, 3, extendPacket4 0xc5f0483⟩,
      ⟨2, 4, extendPacket4 0x1730000⟩,
      ⟨2, 5, extendPacket4 0x40f0483⟩,
      ⟨3, 4, extendPacket4 0x17300af⟩,
      ⟨3, 5, extendPacket4 0x90f018f⟩,
      ⟨4, 5, extendPacket4 0x2105⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x43002f, extendPacket4 0x5001b, extendPacket4 0x30030483⟩,
      ⟨extendPacket4 0xc002a, extendPacket4 0x2a002e, extendPacket4 0x3300186⟩,
      ⟨extendPacket4 0x110013, extendPacket4 0x2c002f, extendPacket4 0x44110303⟩,
      ⟨extendPacket4 0xa0082, extendPacket4 0x310006, extendPacket4 0x11220606⟩,
      ⟨extendPacket4 0x72002f, extendPacket4 0x1001b, extendPacket4 0x66000000⟩], [
      ⟨0, 1, extendPacket4 0x3510000⟩,
      ⟨0, 2, extendPacket4 0x675f0483⟩,
      ⟨0, 3, extendPacket4 0x4f090282⟩,
      ⟨0, 4, extendPacket4 0x1732025⟩,
      ⟨0, 5, extendPacket4 0x4b06030d⟩,
      ⟨1, 2, extendPacket4 0x22200f3⟩,
      ⟨1, 3, extendPacket4 0x17300af⟩,
      ⟨1, 4, extendPacket4 0x17300f3⟩,
      ⟨2, 3, extendPacket4 0x15f042c⟩,
      ⟨2, 4, extendPacket4 0x11220483⟩,
      ⟨2, 5, extendPacket4 0x1501005c⟩,
      ⟨4, 5, extendPacket4 0x20d6⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
