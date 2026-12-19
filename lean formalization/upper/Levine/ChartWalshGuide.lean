import Levine.ChartWalshColumns

/-! The search program can suggest a price at a leaf or a block of
children. A pointer has no logical authority. Recursion still ranges over
every allowed direction, and a leaf has to prove its actual price bound. -/
namespace Levine.ChartWalshPrice.Adaptive

open ChartWalsh PhysicalCutMasks.Exterior

/-- Each entry below 67 names a price. Larger entries point to a block
of children. The first 67 entries are the roots for the 67 subspaces. -/
abbrev Guide := Array ℕ

def readGuide (g : Guide) (i : ℕ) :=
  ((g[i / 256]?.getD 0) >>> (32 * (i % 256))) % 4294967296

def payOne (r : ℕ) (w : Plan) (p : FourSubspaces.Index) (path : List ℕ) (i : ℕ) :=
  w.prices[i]?.any fun c =>
    decide (0 ≤ sumFloors (floorAt r (ChartWalsh.spectrum r (profit c)) path) p)

def walk (r : ℕ) (w : Plan) (g : Guide) (p : FourSubspaces.Index) :
    ℕ → List ℕ → ℕ → Bool
  | 0, path, i => payOne r w p path (readGuide g i)
  | n+1, path, i =>
    let j := readGuide g i
    if j < 67 then payOne r w p path j else
      (choices p).all fun a => walk r w g p n (a::path) (j + (choices p).idxOf a)

private theorem pays_of_payOne {r w p path i} (h : payOne r w p path i = true) :
    pays r w p path = true := by
  unfold payOne at h
  cases hc : w.prices[i]? with
  | none => simp [hc] at h
  | some c =>
    rw [hc] at h
    exact List.any_eq_true.mpr ⟨c, List.mem_of_getElem? hc, h⟩

theorem visit_of_walk {r w g p} (n : ℕ) (path : List ℕ) (i : ℕ)
    (h : walk r w g p n path i = true) :
    visit p (pays r w p) n path = true := by
  induction n generalizing path i with
  | zero =>
    rw [walk] at h
    exact pays_of_payOne h
  | succ n ih =>
    simp only [walk] at h
    rw [visit, Bool.or_eq_true]
    split at h
    · exact Or.inl (pays_of_payOne h)
    · exact Or.inr (List.all_eq_true.mpr fun a ha =>
        ih _ _ (List.all_eq_true.mp h a ha))

def guided (r : ℕ) (w : Plan) (g : Guide) :=
  (List.finRange 67).all fun p =>
    !allowed r w.lower (FourSubspaces.basis p).length || walk r w g p r [] p.val

theorem complete_of_guided {r w g} (h : guided r w g = true) :
    complete r w = true := by
  apply List.all_eq_true.mpr
  intro p hp
  rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp h p hp) with skip | pass
  · exact Bool.or_eq_true_iff.mpr (Or.inl skip)
  · exact Bool.or_eq_true_iff.mpr (Or.inr (visit_of_walk _ _ _ pass))

end Levine.ChartWalshPrice.Adaptive
