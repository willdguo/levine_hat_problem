import Levine.LowSignedMatrixRecord
import Levine.LowUnsignedGeometry
import Levine.LowStarChart
import Levine.RawPhysical.Tables
import Levine.VisibleCensus

/-! A physical star multiset can realize several published orientations.
The uniform price covers the unmarked orientations. Each marked orientation
either has its own exterior price or names an exact published signature. -/
namespace Levine.SignedStarTerminal

open Anchor CutSpace FiniteGame GraphRankOne GraphRelabel LowSigned LowUnsigned

structure Data where
  row : Row
  targets : List (Fin 1024 × Fin 477)

def Data.links (d : Data) := d.targets.map fun p => (d.row.number, p.1.val)

def Data.check (d : Data) (bank : ℕ → Profile) (prices : ℕ → MatrixProfile) : Bool :=
  shapeOK d.row.layout d.row.stars &&
  d.row.matrixChecked bank prices d.links &&
  d.targets.all fun p => decide (RawPhysical.target p.2.val = ⟨p.1.val, d.row.stars⟩)

abbrev Certificate (bank : ℕ → Profile) (prices : ℕ → MatrixProfile) :=
  {d : Data // d.check bank prices = true}

/-- Carrying an unsigned layout into these stars suffices. The normalized sign
index is chosen only after carrying the actual ordered edges. -/
theorem listed {bank : ℕ → Profile} {prices : ℕ → MatrixProfile}
    (t : Certificate bank prices) {s : List ℕ}
    (move : Transport s t.val.row.stars) {n : ℕ} {i j : Point → Fin n}
    (carried : Carries s i j) (f : Word n → Four →ₗ[Bit] Bit) (high : High i j f) :
    VisibleCensus.Listed i j := by
  obtain ⟨pre, targets⟩ := Bool.and_eq_true_iff.mp t.property
  obtain ⟨shape, checked⟩ := Bool.and_eq_true_iff.mp pre
  obtain ⟨z, c, placed⟩ :=
    normalize_of_transport move t.val.row.layout (facts_of_check shape) i j carried
  have linked := t.val.row.terminal_of_matrix bank prices t.val.links checked z placed
    (c.selector f) (high_change c i j f high)
  obtain ⟨⟨w, k⟩, member, eq⟩ := List.mem_map.mp linked
  have wz : w = z := Fin.ext (congrArg Prod.snd eq)
  subst w
  have sig : RawPhysical.target k.val = ⟨z.val, t.val.row.stars⟩ :=
    of_decide_eq_true (List.all_eq_true.mp targets (z, k) member)
  exact ⟨_, RawPhysical.target_mem _ k.isLt, c, sig.symm ▸ placed⟩

/-- A search leaf may list its hats in a different order. When the reference
star masks are distinct, membership supplies an injection into the leaf. -/
theorem listed_of_members {bank : ℕ → Profile} {prices : ℕ → MatrixProfile}
    (t : Certificate bank prices) {raw s : List ℕ} (nodup : raw.Nodup)
    (move : Transport raw t.val.row.stars) {n : ℕ} {i j : Point → Fin n}
    (pattern : LowStarChart.Pattern i j s) (contains : ∀ x ∈ raw, x ∈ s)
    (f : Word n → Four →ₗ[Bit] Bit) (high : High i j f) : VisibleCensus.Listed i j := by
  obtain ⟨e, incident⟩ := pattern.carries
  have locates (a : Fin raw.length) : ∃ v : Fin s.length, s.get v = raw.get a :=
    List.mem_iff_get.mp (contains _ (List.get_mem raw a))
  choose loc eq using locates
  have inj : Function.Injective loc := fun a b h =>
    nodup.get_inj_iff.mp ((eq a).symm.trans ((congrArg s.get h).trans (eq b)))
  apply listed t move _ f high
  refine ⟨(⟨loc, inj⟩ : Fin raw.length ↪ Fin s.length).trans e, fun a v hit => ?_⟩
  exact incident (loc a) v ((eq a).symm ▸ hit)

end Levine.SignedStarTerminal
