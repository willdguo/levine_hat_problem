import Levine.ChartWalshData.SignedPivot3_676Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x73007300560046, 0x2800280028001b], 5, ![
    ⟨extendPacket1 0x110011006d0011, extendPacket1 0x5541554177c95541⟩,
    ⟨extendPacket1 0x540054006a006a, extendPacket1 0x5c685c683c823c82⟩,
    ⟨extendPacket1 0x420042003c0018, extendPacket1 0x42624262068c7f94⟩,
    ⟨extendPacket1 0x68006800280020, extendPacket1 0x5ae45ae47ee00160⟩,
    ⟨extendPacket1 0x5000500050007c, extendPacket1 0x2410241024102288⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11001100070018, extendPacket1 0x1000100030004, extendPacket1 0x1441144109091e00⟩,
      ⟨extendPacket1 0x54005400140016, extendPacket1 0x20002000c0012, extendPacket1 0x5028502828281e00⟩,
      ⟨extendPacket1 0x42004200130018, extendPacket1 0x40004000f0004, extendPacket1 0x4242424221210000⟩,
      ⟨extendPacket1 0x53005300070018, extendPacket1 0x5000500030004, extendPacket1 0x1221122100000000⟩,
      ⟨extendPacket1 0x16001600070018, extendPacket1 0x6000600030004, extendPacket1 0x140a140a00000000⟩], [
      ⟨0, 1, extendPacket1 0x4416441628701400⟩,
      ⟨0, 2, extendPacket1 0x4671467101ab1400⟩,
      ⟨0, 3, extendPacket1 0x1ab0000⟩,
      ⟨0, 4, extendPacket1 0x1400⟩,
      ⟨1, 2, extendPacket1 0x2e002e08880888⟩,
      ⟨1, 3, extendPacket1 0x8e40000⟩,
      ⟨1, 4, extendPacket1 0xa84⟩,
      ⟨2, 4, extendPacket1 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 676 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 676 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 676 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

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

end Levine.ChartWalshPrice.SignedPivot3_676
