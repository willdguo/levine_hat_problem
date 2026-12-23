import Levine.ChartWalshData.SignedPivot5_2976Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2976 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2976 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2976 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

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

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0x1d701d3], 8, ![
    ⟨extendPacket2 0x110011, extendPacket2 0x55415541⟩,
    ⟨extendPacket2 0x820114, extendPacket2 0x64424048⟩,
    ⟨extendPacket2 0x1880188, extendPacket2 0x45804580⟩,
    ⟨extendPacket2 0x200082, extendPacket2 0x446442⟩,
    ⟨extendPacket2 0x1740020, extendPacket2 0x41080044⟩,
    ⟨extendPacket2 0x500050, extendPacket2 0x1100110⟩,
    ⟨extendPacket2 0x1400140, extendPacket2 0x39203920⟩,
    ⟨extendPacket2 0x1800180, extendPacket2 0x3a003a00⟩], [
    ⟨16, [
      ⟨extendPacket2 0xa2008d, extendPacket2 0xa0007, extendPacket2 0x60061089⟩,
      ⟨extendPacket2 0x4f001e, extendPacket2 0x1f000e, extendPacket2 0x483410a⟩,
      ⟨extendPacket2 0x410031, extendPacket2 0x210011, extendPacket2 0x44115005⟩,
      ⟨extendPacket2 0x17a012a, extendPacket2 0x2e001c, extendPacket2 0x20940186⟩], [
      ⟨0, 1, extendPacket2 0x408b13df⟩,
      ⟨0, 2, extendPacket2 0x1b916ed⟩,
      ⟨0, 3, extendPacket2 0x45b14408⟩,
      ⟨0, 4, extendPacket2 0x4752e5⟩,
      ⟨0, 5, extendPacket2 0x45b10000⟩,
      ⟨1, 2, extendPacket2 0x275f40c4⟩,
      ⟨1, 3, extendPacket2 0x4f⟩,
      ⟨1, 4, extendPacket2 0x470000⟩,
      ⟨1, 5, extendPacket2 0x23dc0000⟩,
      ⟨2, 3, extendPacket2 0x4704cc⟩,
      ⟨2, 4, extendPacket2 0x48301fe⟩,
      ⟨2, 5, extendPacket2 0x1b90000⟩,
      ⟨3, 4, extendPacket2 0x4f⟩,
      ⟨3, 5, extendPacket2 0x1fe0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x310011, extendPacket2 0x90001, extendPacket2 0x5051441⟩,
      ⟨extendPacket2 0x12a009c, extendPacket2 0xe0006, extendPacket2 0x18604c8⟩,
      ⟨extendPacket2 0x6f000f, extendPacket2 0x17000f, extendPacket2 0x4831089⟩], [
      ⟨0, 1, extendPacket2 0x47531b⟩,
      ⟨0, 2, extendPacket2 0x1b952e5⟩,
      ⟨0, 3, extendPacket2 0x57d16ed⟩,
      ⟨0, 4, extendPacket2 0x470000⟩,
      ⟨1, 2, extendPacket2 0x57d4175⟩,
      ⟨1, 3, extendPacket2 0x4704cc⟩,
      ⟨1, 4, extendPacket2 0x470000⟩,
      ⟨2, 3, extendPacket2 0x1fe04cc⟩,
      ⟨2, 4, extendPacket2 0x4830000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976
