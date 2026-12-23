import Levine.ChartWalshData.SignedPivot4_3706Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3706 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706


namespace Levine.ChartWalshPrice.SignedPivot4_3706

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

end Levine.ChartWalshPrice.SignedPivot4_3706


namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x3e003f], 7, ![
    ⟨extendPacket1 0xd90051, extendPacket1 0x24c15041⟩,
    ⟨extendPacket1 0xe200e2, extendPacket1 0x68026802⟩,
    ⟨extendPacket1 0xbc00bc, extendPacket1 0xc880c88⟩,
    ⟨extendPacket1 0xa800a8, extendPacket1 0x74e474e4⟩,
    ⟨extendPacket1 0x300030, extendPacket1 0x700070⟩,
    ⟨extendPacket1 0x400040, extendPacket1 0x5000500⟩,
    ⟨extendPacket1 0xc000c0, extendPacket1 0xe000e00⟩], [
    ⟨16, [
      ⟨extendPacket1 0xd9001b, extendPacket1 0x1000b, extendPacket1 0x20c108a2⟩,
      ⟨extendPacket1 0x870014, extendPacket1 0x7000c, extendPacket1 0x4b2828⟩,
      ⟨extendPacket1 0x4a001e, extendPacket1 0xa0026, extendPacket1 0x8a2208a⟩,
      ⟨extendPacket1 0x14001b, extendPacket1 0xc000b, extendPacket1 0x28280000⟩], [
      ⟨0, 1, extendPacket1 0x20df0a0a⟩,
      ⟨0, 2, extendPacket1 0x20df0000⟩,
      ⟨0, 3, extendPacket1 0xb8⟩,
      ⟨1, 2, extendPacket1 0xa0a0a0a⟩,
      ⟨1, 3, extendPacket1 0x20332032⟩,
      ⟨1, 5, extendPacket1 0x2006⟩,
      ⟨2, 3, extendPacket1 0xb900b8⟩,
      ⟨2, 5, extendPacket1 0x8c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb000f, extendPacket1 0x130007, extendPacket1 0x48310c2⟩,
      ⟨extendPacket1 0x1f004a, extendPacket1 0x1f000a, extendPacket1 0x48310c2⟩], [
      ⟨0, 1, extendPacket1 0x60540a0a⟩,
      ⟨0, 2, extendPacket1 0x27875a84⟩,
      ⟨0, 3, extendPacket1 0x67811050⟩,
      ⟨1, 2, extendPacket1 0x20074007⟩,
      ⟨1, 3, extendPacket1 0x20520a0a⟩,
      ⟨2, 3, extendPacket1 0xad3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706


namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3706 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3706 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706
