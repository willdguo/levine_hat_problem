import Levine.ChartWalshData.SignedPivot3_563Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 5 0

def blocks := masks 7 5 [
  0x4f004f004f004f004f004f004f004f004f004f004f004f004f004f004f006b0044002300140064006400710017004400140077001700260023004100410022,
  0x6c005b006a000a003c005a00690059006b006b006a0048005600160044]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1900190019001900190019001900190019001900190019001900190019001900110071002900110011006a0019002a004a0019001900110079001200120011, fill 0x2ac12ac12ac12ac12ac12ac12ac12ac12ac12ac12ac12ac12ac12ac12ac12ac1554176612b91554155413ac62ac118a23b822ac12ac1554109e1667266725541⟩,
  ⟨fill 0x4200420042004200420042004200420042004200420042004200420042005c002200540042007a007a00540054001900540074005c0022005c000800080008, fill 0x440244024402440244024402440244024402440244024402440244024402258867225a0844023ad23ad25a085a082ac15a085b4c2588672225887f807f807f80⟩,
  ⟨fill 0x54005400540054005400540054005400540054005400540054005400540060000800480054005c005400680068002800680060006000480022003400340022, fill 0x5a085a085a085a085a085a085a085a085a085a085a085a085a085a085a0823207f805de45a0825885a085ca05ca07ec45ca0232023205de46722792879286722⟩,
  ⟨fill 0x680068006800680068006800680068006800680068006800680068006800000054000000680060000000000000005c000000000000003c0000000000000054, fill 0x5ca05ca05ca05ca05ca05ca05ca05ca05ca05ca05ca05ca05ca05ca05ca000005a0800005ca02320000000000000258800000000000006a80000000000005a08⟩], [
  ⟨0, 1, fill 0x440844084408440844084408440844084408440844084408440844084408232052881836440802a8522848a018a210dc48a02320232004740536212c212d110a⟩,
  ⟨0, 2, fill 0x48a248a248a248a248a248a248a248a248a248a248a248a248a248a248a2218800001a0848a201e012624a081a0a04494a08034421880000059c238423851380⟩,
  ⟨0, 3, fill 0xe020e020e020e020e020e020e020e020e020e020e020e020e020e020e020000439600000e0203480000000000000c9400000000000005360000000000001380⟩,
  ⟨1, 2, fill 0x2295180112210000026150410a830a83140a0a832251228700c901b5222322231b08⟩,
  ⟨1, 3, fill 0x49940000000000c90000000000000c9400000000000005940000000000001203⟩,
  ⟨2, 3, fill 0xa810a810a810a810a810a810a810a810a810a810a810a810a810a810a810000000000000a810381000000000000000000000000000000000000000000000b81⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 563 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 3 563 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563
