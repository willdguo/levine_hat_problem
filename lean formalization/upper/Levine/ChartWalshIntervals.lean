import Levine.GraphSpanKernelRoots

/-! Split the lift test into consecutive intervals of syndrome images.
Only the kernel evaluations for individual intervals need to fit in memory.
The combined certificate must run from zero through all 67 images. -/
namespace Levine.ChartWalsh.Intervals

open GraphCutSpan.Kernel

def atIndex (f : Fin 67 → Bool) (j : Nat) : Bool :=
  if h : j < 67 then f ⟨j, h⟩ else false

theorem all {f : Fin 67 → Bool}
    (done : Segment (atIndex f) 0 67) (p : Fin 67) : f p = true := by
  simpa only [atIndex, dif_pos p.isLt] using done p.val (Nat.zero_le _) p.isLt

end Levine.ChartWalsh.Intervals
