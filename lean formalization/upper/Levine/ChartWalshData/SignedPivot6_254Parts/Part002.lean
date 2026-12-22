import Levine.ChartWalshData.SignedPivot6_254Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot6_254

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

def fill := widen 10 4 0

def blocks := masks 10 4 [
  0x172017201720012001200120062001201720172006201720012001201720261,
  0x6d032902b802a802a8026802580118006802b402a402240012]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x264026402640069026402640264026400640171037103710288028800880064, fill 0x2828282828282a85282828282828282878287c012c012c012a802a807a807828⟩,
  ⟨fill 0x2880288028800ec03d201d203d203d203d202640264026401d203d201d20088, fill 0x2a802a802a8002a81a224a221a221a221a222828282828284a221a224a227a80⟩,
  ⟨fill 0x1d201d201d2035a0300008800880088028801d201d2035a00640064006403d2, fill 0x4a224a224a2260a279007a807a807a802a804a224a2260a27828782878281a22⟩,
  ⟨fill 0x30803280000000000000000, fill 0x68006900000000000000000⟩], [
  ⟨0, 1, fill 0xa770a770a7725a23d112a802a802a802a8048b20da0257028282828186d0f22⟩,
  ⟨0, 2, fill 0x2a802a802a8002a818b30f220f220f220a772828282828280f220f220a772a80⟩,
  ⟨1, 2, fill 0x28282828282827d12828282828282828282868452a8028d02a802a801ac52828⟩,
  ⟨1, 3, fill 0x70705870000000000000000⟩]⟩

theorem noGraph : casesByBlock.test 6 254 4 blocks = true := by kernel_check_true

def guard (a b : ℕ) := decide (a < 16) && (lane 10 a blocks == b)

theorem guard_ok : Pivot.Spaces.Safe 6 254 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns6 casesByBlock noGraph


end Representatives
end Levine.ChartWalshPrice.SignedPivot6_254
