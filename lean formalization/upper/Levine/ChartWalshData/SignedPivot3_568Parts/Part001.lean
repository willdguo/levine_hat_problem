import Levine.ChartWalshData.SignedPivot3_568Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 5 0

def blocks := masks 7 5 [
  0x260026002600260026002600260026002600260026002600260026002600260024004100730054005500270024002600410044003700240041002100420031,
  0x3c001b001a0068002a0028003c0069000b00180028000600650042]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1100110011001100110011001100110011001100110011001100110011001100110022001900510019002900110011002a002a00190019002a001600210034, fill 0x5541554155415541554155415541554155415541554155415541554155415541554167222ac171212ac12b915541554118a218a22ac12ac118a21e0a54117928⟩,
  ⟨fill 0x6200620062006200620062006200620062006200620062006200620062006200080034003c002a002a0062005a006a003c0019006a005a003c000800080008, fill 0x43424342434243424342434243424342434243424342434243424342434243427f80792806a818a218a243423d923cc206a82ac13cc23d9206a87f807f807f80⟩,
  ⟨fill 0x800080008000800080008000800080008000800080008000800080008000800400008002a003c003c00740040007c00280028005400400028002100340011, fill 0x7f807f807f807f807f807f807f807f807f807f807f807f807f807f807f807f8024607f8018a206a806a85d48246022c87ec47ec45c0c24607ec4541179285541⟩,
  ⟨fill 0x78000000000000004000000074004000000000004000620042, fill 0x5ab0000000000000246000005d48246000000000246043424206⟩], [
  ⟨0, 1, fill 0x7a007a007a007a007a007a007a007a007a007a007a007a007a007a007a007a024600b9508a640b002b80968246020a00a85185c087424600a94602150020603⟩,
  ⟨0, 2, fill 0x3620362036203620362036203620362036203620362036203620362036203622580093c02ac10b208b20362250a04c202a900000c52248602a946a015824c82⟩,
  ⟨0, 3, fill 0x3042000008d50c5200000000348045804390⟩,
  ⟨1, 2, fill 0x549054905490549054905490549054905490549054905490549054905490549054903360a8512300a910b210549000008a314020c2120c908a3222217000a0a⟩,
  ⟨1, 3, fill 0x4209000000000000108900000c9404550000000000004d080000⟩,
  ⟨2, 3, fill 0x4c2000000000c520000000034800b804390⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 568 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 3 568 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568
