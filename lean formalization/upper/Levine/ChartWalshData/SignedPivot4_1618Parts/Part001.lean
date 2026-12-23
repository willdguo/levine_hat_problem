import Levine.ChartWalshData.SignedPivot4_1618Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1618

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1618 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1618


namespace Levine.ChartWalshPrice.SignedPivot4_1618

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1618 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1618


namespace Levine.ChartWalshPrice.SignedPivot4_1618

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x59005500e300e20082001200910061]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31003100310031003100310031003100f200f2003100710031002100f200f2, fill 0x550155015501550155015501550155013902390255015f215501550539023902⟩,
  ⟨fill 0xf200f200f200f200f200f200f200f2006c0031006400640064006400640064, fill 0x390239023902390239023902390239020d885501720872087208720872087208⟩,
  ⟨fill 0x64006400640064006400640064006400310008000800f20008000800080008, fill 0x7208720872087208720872087208720855017f807f8039027f807f807f807f80⟩,
  ⟨fill 0x6400f2000000f200f200310031, fill 0x7208390200003902390255015501⟩], [
  ⟨0, 1, fill 0x7088708870887088708870887088708815751c8c1390318213a013a013a013a0⟩,
  ⟨0, 2, fill 0x318231823182318231823182318231820d0c065d0a0a32c80a0a0a0a062d0619⟩,
  ⟨0, 3, fill 0x13845890000058a058a034803480⟩,
  ⟨1, 2, fill 0x51d151d151d151d151d151d151d151d119060a0a000013910000000000000000⟩,
  ⟨1, 3, fill 0x138451d10000518151d131823182⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1618


namespace Levine.ChartWalshPrice.SignedPivot4_1618

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1618 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1618
