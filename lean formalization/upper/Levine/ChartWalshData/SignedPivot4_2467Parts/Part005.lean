import Levine.ChartWalshData.SignedPivot4_2467Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2467 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467


namespace Levine.ChartWalshPrice.SignedPivot4_2467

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

end Levine.ChartWalshPrice.SignedPivot4_2467


namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x3f], 7, ![
    ⟨extendPacket2 0xb9, extendPacket2 0x281⟩,
    ⟨extendPacket2 0x62, extendPacket2 0x6502⟩,
    ⟨extendPacket2 0x7c, extendPacket2 0x488⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x2804⟩,
    ⟨extendPacket2 0x98, extendPacket2 0x5790⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x320⟩,
    ⟨extendPacket2 0xa8, extendPacket2 0x57c0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x27, extendPacket2 0xf, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x11, extendPacket2 0x1111⟩,
      ⟨extendPacket2 0x43, extendPacket2 0x13, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x22, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x33, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x275f⟩,
      ⟨0, 2, extendPacket2 0x483⟩,
      ⟨0, 3, extendPacket2 0x271⟩,
      ⟨0, 4, extendPacket2 0x1ab⟩,
      ⟨0, 5, extendPacket2 0x271⟩,
      ⟨1, 2, extendPacket2 0x483⟩,
      ⟨1, 3, extendPacket2 0x172⟩,
      ⟨1, 4, extendPacket2 0x34d5⟩,
      ⟨1, 5, extendPacket2 0x2305⟩,
      ⟨2, 4, extendPacket2 0x780⟩,
      ⟨4, 5, extendPacket2 0x172⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x39, extendPacket2 0x9, extendPacket2 0x2805⟩,
      ⟨extendPacket2 0x3f, extendPacket2 0x17, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x1e, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x3c, extendPacket2 0x1818⟩], [
      ⟨0, 1, extendPacket2 0x483⟩,
      ⟨0, 2, extendPacket2 0x483⟩,
      ⟨0, 3, extendPacket2 0x8dd⟩,
      ⟨0, 4, extendPacket2 0x1089⟩,
      ⟨1, 2, extendPacket2 0x245c⟩,
      ⟨1, 3, extendPacket2 0x2006⟩,
      ⟨1, 4, extendPacket2 0x34d5⟩,
      ⟨1, 5, extendPacket2 0x245c⟩,
      ⟨2, 3, extendPacket2 0x804⟩,
      ⟨2, 4, extendPacket2 0x483⟩,
      ⟨2, 5, extendPacket2 0x45a⟩,
      ⟨3, 4, extendPacket2 0x188d⟩,
      ⟨3, 5, extendPacket2 0x2802⟩,
      ⟨4, 5, extendPacket2 0x1050⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467


namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 2467 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2467 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467
