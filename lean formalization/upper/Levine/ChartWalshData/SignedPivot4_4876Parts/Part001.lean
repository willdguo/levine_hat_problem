import Levine.ChartWalshData.SignedPivot4_4876Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0x7f001f002e0079001900280056004500640054002400a2003200d100710041]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x2200220022002200220022002200220022002200220022002200220022002200f100aa007900aa0022007900f1002200f10022009100b400b4002200620022, fill 0x6722672267226722672267226722672267226722672267226722672267226722220168a22d8168a267222d812201672222016722254109280928672261266722⟩,
  ⟨fill 0xb400b400b400b400b400b400b400b400b400b400b400b400b400b400b400b4002200b4002200b4003c00aa004200880072008800420008008800b400b400b4, fill 0x928092809280928092809280928092809280928092809280928092809280928672209286722092806a868a260620f8061320f8060627f800f80092809280928⟩,
  ⟨fill 0x88008800880088008800880088008800880088008800880088008800880088003c00d800b400c800f1003c00880020008800b4008800220022000800880088, fill 0xf800f800f800f800f800f800f800f800f800f800f800f800f800f800f800f8006a8099009280984220106a80f8001440f8009280f80672267227f800f800f80⟩,
  ⟨fill 0x6000000000000000600000002000d400b4000000b400000000000000f10000, fill 0x7400000000000000740000001440e6809280000092800000000000022010000⟩,
  ⟨fill 0xb4000000000000000000000000000000000000, fill 0x928000000000000000000000000000000000000⟩], [
  ⟨0, 1, fill 0xb950b950b950b950b950b950b950b950b950b950b950b950b950b950b950b95016c09d0096809c4315104fc000009340000092c0000033703370b9539410b95⟩,
  ⟨0, 2, fill 0x9680968096809680968096809680968096809680968096809680968096809683272096805360968017808a20000034100000b9509420b950b9509680968093c⟩,
  ⟨0, 3, fill 0x331e00000000000030290000329208d432c200000d9400000000000000000000⟩,
  ⟨0, 4, fill 0x3292000000000000000000000000000000000000⟩,
  ⟨1, 2, fill 0x337033703370337033703370337033703370337033703370337033703370337314508a20d5508a232660c95006c034109680337006909680938033703310337⟩,
  ⟨1, 3, fill 0x3029000000000000033700003029007639410000000000000000000032d20000⟩,
  ⟨1, 4, fill 0x3045000000000000000000000000000000000000⟩,
  ⟨2, 3, fill 0x337000000000000331e0000035b000003210000053600000000000000000000⟩,
  ⟨2, 4, fill 0x337000000000000000000000000000000000000⟩,
  ⟨3, 4, fill 0x1e0000000000000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4876 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4876 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876
