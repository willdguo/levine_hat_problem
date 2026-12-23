import Levine.ChartWalshData.SignedPivot4_5583Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5583 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5583 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5583 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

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

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x74007400c40056, 0x3a003a008a0018], 6, ![
    ⟨extendPacket1 0x59005900110059, extendPacket1 0x20c120c1554120c1⟩,
    ⟨extendPacket1 0xe200e200e200e2, extendPacket1 0x7902790279027902⟩,
    ⟨extendPacket1 0xe800e800200020, extendPacket1 0x60e460e401640164⟩,
    ⟨extendPacket1 0x300030003000bc, extendPacket1 0x170017001701288⟩,
    ⟨extendPacket1 0x740074007400f8, extendPacket1 0x73087308730860f0⟩,
    ⟨extendPacket1 0x80008000c80080, extendPacket1 0x1400140061801400⟩], [
    ⟨16, [
      ⟨extendPacket1 0x59005900110007, extendPacket1 0x100010001000b, extendPacket1 0x20c120c15500004b⟩,
      ⟨extendPacket1 0xa000a00d30043, extendPacket1 0x6000600070013, extendPacket1 0x10c210c22d000033⟩,
      ⟨extendPacket1 0xd200d200d20044, extendPacket1 0xa000a000a0018, extendPacket1 0x3030303078000078⟩,
      ⟨extendPacket1 0x8b008b00110007, extendPacket1 0xb000b0001000b, extendPacket1 0x33003300000000⟩], [
      ⟨0, 1, extendPacket1 0x20df20df7c5c218c⟩,
      ⟨0, 2, extendPacket1 0xd000d0140a0132⟩,
      ⟨0, 3, extendPacket1 0x203b203b508020df⟩,
      ⟨0, 4, extendPacket1 0x20df⟩,
      ⟨1, 2, extendPacket1 0x140a140a39490061⟩,
      ⟨1, 3, extendPacket1 0x140a140a2888208a⟩,
      ⟨1, 4, extendPacket1 0x2013⟩,
      ⟨2, 3, extendPacket1 0x61⟩,
      ⟨3, 4, extendPacket1 0x99⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583
