import Levine.LocalDoubleSpectrumStar

/-! Validate every price in a receipt by a packed Walsh transform when
its inputs fit. Keep the direct calculation for other prices. The minor
witnesses and all routing certificates are unchanged. -/
namespace Levine.LocalDoubleCut.Spectrum

open ChartWalsh ChartWalshPrice.Adaptive PhysicalCutMasks LocalStarPrice SpaceCensus
open private many from Levine.LocalDoubleMinorTable

variable {r k : ℕ}

def budget (r k : ℕ) (z : Price) :=
  match z with
  | .marked e =>
    let w := marks r k e
    if Lanes.restricted (r+4) w then
      fast r w (if e.val=0 then 30 else 32) 5
    else Reuse.budget (r:=r) k z
  | .star a =>
    let w := stars r k a
    if ready a && Lanes.restricted (r+4) w then
      fast r w 0 1
    else Reuse.budget (r:=r) k z
  | .short => Reuse.budget (r:=r) k z

theorem budget_eq (p : Patterns r) (hd : r+4 ≤ 10) (rk : Archive.rankTest r k = true)
    (zero : cachedField (r:=r) k 0 = 0) (z : Price) :
    budget r k z = Reuse.budget (r:=r) k z := by
  cases z with
  | short => rfl
  | marked e =>
    simp only [budget]
    split
    · rename_i ok
      exact fast_eq p hd k _ _ _ _ ok (read_marks k e)
    · rfl
  | star a =>
    simp only [budget]
    split
    · rename_i ok
      obtain ⟨good, small⟩ := Bool.and_eq_true_iff.mp ok
      exact fast_eq p hd k _ _ _ _ small (read_stars p rk zero a good)
    · rfl

def test (L k : ℕ) (w : Receipt r) (ts : List (List (Fin 16))) :=
  (cachedField (r:=r) k 0 == 0) &&
  (decide (L ≤ MiddleRankCosts.lookup (Archive.basis r k) 0) &&
  w.prices.all (fun z => rawValid z.1 && z.2 == budget r k z.1) &&
  many k w.minors ts)

theorem data {L : ℕ} (p : Patterns r) (hd : r+4 ≤ 10) (rk : Archive.rankTest r k = true)
    (w : Receipt r) (ts : List (List (Fin 16))) (ok : test L k w ts = true) :
    Fast.data L k w = true := by
  apply MinorTable.data w ts
  obtain ⟨zero, rest⟩ := Bool.and_eq_true_iff.mp ok
  simpa only [MinorTable.test, budget_eq p hd rk (beq_iff_eq.mp zero)] using rest

end Levine.LocalDoubleCut.Spectrum
