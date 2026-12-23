import Levine.ChartWalshData.SignedPivot5_1881Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1881

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1881 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1881


namespace Levine.ChartWalshPrice.SignedPivot5_1881

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1881 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1881


namespace Levine.ChartWalshPrice.SignedPivot5_1881

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 5 0

def blocks := masks 9 5 [
  0x14901490149014901490149014901490149014901490149014901490149014900a9007901a700c7007701e3014301a600c701a701e5006201c301e301420142,
  0x6901c900a901c900a500e4004400e40034]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb200b200b200b200b200b200b200b200b200b200b200b200b200b200b200b200b200b20112005101720031005101120172011200ba01910071000801d101c8, fill 0x760276027602760276027602760276027602760276027602760276027602760276027602264254412702550154412642270226420982054154117f8004512e80⟩,
  ⟨fill 0xec00ec00ec00ec00ec00ec00ec00ec00ec00ec00ec00ec00ec00ec00ec00ec00e400e401c800b2000801240084005100510031003900080008011201c80024, fill 0x1688168816881688168816881688168816881688168816881688168816881688690869082e8076027f80380868485441544155012a817f807f8026422e807828⟩,
  ⟨fill 0x39003900390039003900390039003900390039003900390039003900390039003101d0008401c801d0000801c800840144014400e401e000e40144008401b2, fill 0x2a812a812a812a812a812a812a812a812a812a812a812a812a812a812a812a815501510468482e8051047f802e80684839483948690851506908394868483622⟩,
  ⟨fill 0x84012401720112000001c801c80000000000c0000001120000, fill 0x684838082702264200002e802e80000000001120000026420000⟩], [
  ⟨0, 1, fill 0x22f122f122f122f122f122f122f122f122f122f122f122f122f122f122f122f145f1516428680658395819d20c7060d8065807182928115a502821690c602236⟩,
  ⟨0, 2, fill 0x6f806f806f806f806f806f806f806f806f806f806f806f806f806f806f806f861f861f82a80170213d81b500a0a44d108d1099128c11580518022620c60283c⟩,
  ⟨0, 3, fill 0x29c413d843f000000d210c610000000015c8000004e80000⟩,
  ⟨1, 2, fill 0x2672267226722672267226722672267226722672267226722672267226722672646270a222621d081b503033060124620000000009a2054b4163238124622a80⟩,
  ⟨1, 3, fill 0x8d1301631d043f0000006580718000000001d40000024090000⟩,
  ⟨2, 3, fill 0x19d2216900000000017301730000000019c3000020e10000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1881


namespace Levine.ChartWalshPrice.SignedPivot5_1881

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1881 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1881
