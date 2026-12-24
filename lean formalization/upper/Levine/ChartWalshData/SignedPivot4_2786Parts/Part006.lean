import Levine.ChartWalshData.SignedPivot4_2786Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_2786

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

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x480042], 7, ![
    ⟨extendPacket1 0x910091, extendPacket1 0x4410441⟩,
    ⟨extendPacket1 0xea0034, extendPacket1 0x44827828⟩,
    ⟨extendPacket1 0xfc0088, extendPacket1 0x5a882e80⟩,
    ⟨extendPacket1 0x200020, extendPacket1 0x440044⟩,
    ⟨extendPacket1 0x300030, extendPacket1 0x500050⟩,
    ⟨extendPacket1 0xc80062, extendPacket1 0x22a06a02⟩,
    ⟨extendPacket1 0x800080, extendPacket1 0x51005100⟩], [
    ⟨16, [
      ⟨extendPacket1 0x160034, extendPacket1 0x60002, extendPacket1 0x140a2828⟩,
      ⟨extendPacket1 0x260019, extendPacket1 0x160005, extendPacket1 0x121220c1⟩,
      ⟨extendPacket1 0x60004, extendPacket1 0x1e0012, extendPacket1 0x1e0078⟩,
      ⟨extendPacket1 0x220029, extendPacket1 0x220015, extendPacket1 0x44220891⟩,
      ⟨extendPacket1 0x20034, extendPacket1 0x2a0002, extendPacket1 0x660000⟩,
      ⟨extendPacket1 0x120034, extendPacket1 0x320002, extendPacket1 0x42420000⟩], [
      ⟨0, 1, extendPacket1 0x2800⟩,
      ⟨0, 2, extendPacket1 0x4560000⟩,
      ⟨0, 4, extendPacket1 0x55⟩,
      ⟨0, 5, extendPacket1 0x4560000⟩,
      ⟨1, 2, extendPacket1 0x2822800⟩,
      ⟨1, 4, extendPacket1 0x410a007d⟩,
      ⟨1, 5, extendPacket1 0x2820000⟩,
      ⟨2, 3, extendPacket1 0xff0000⟩,
      ⟨2, 4, extendPacket1 0x110808df⟩,
      ⟨2, 5, extendPacket1 0x2820000⟩,
      ⟨3, 4, extendPacket1 0x550000⟩,
      ⟨3, 5, extendPacket1 0xff0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2786 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2786 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786
