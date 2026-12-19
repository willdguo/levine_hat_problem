import Levine.PolarBatchProof

/-! Compact storage for parallel obstruction witnesses. Both conversions
produce proposals. The system checker verifies the resulting equations
and the guard compares the proposed cut mask with the actual one. -/

namespace Levine.LocalDoubleCut.Polar.Batch

open ChartWalsh.Lanes

/-- Separate adjacent 16-bit records by splitting the table into
successively smaller halves. -/
def widen (w : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, v => v
  | n+1, t, v =>
    let low := v &&& tile (w+n+1) (2^(16*2^n)-1) t
    widen w n (t+1) (low ||| ((v ^^^ low) <<< ((2^w-16)*2^n)))

def normalMask (w p : ℕ) (a : ℕ) : List (Fin w) → ℕ
  | [] => 2^(2^(w+p))-1
  | b :: bs =>
    (gate w p a b.val &&& tile w (ChartPackedColumns.stripe w b.val) p) ^^^
      normalMask w p a bs

def masks (w p : ℕ) : List ℕ → ℕ
  | [] => 2^(2^(w+p))-1
  | a :: as => normalMask w p (widen w p 0 a) (List.finRange w) &&& masks w p as

end Levine.LocalDoubleCut.Polar.Batch
