import Levine.GraphCutSpan
import Levine.PhysicalPrefixSearch

/-! The search carries the current chart cut mask when it adds a hat. Its
leaf predicate can thus be shared across all layouts with the same cut
space. The separate list at terminal leaves retains the labels needed for
orientation-specific certificates. -/
namespace Levine.GraphCutSpan

open Anchor CutSpace QuotientBridge SpaceCensus GraphReduction
open private address from Levine.GraphCutSpan
open GraphicMinor.Codes (Code vector)
open private mask_small physical_tag from Levine.CensusStars

/-- Normalizing shared numeric arguments once keeps kernel replay from
recomputing the same span and incidence masks along every child. -/
private def withNat {α : Type} (n : ℕ) (f : ℕ → α) : α :=
  match n with
  | 0 => f 0
  | k+1 => f (k+1)

private theorem withNat_eq {α : Type} (n : ℕ) (f : ℕ → α) : withNat n f = f n := by cases n <;> rfl

/-- `closed` records edges already having two endpoints and `once` edges
having one. The ordered choice at a repeated pivot includes equal stars. -/
def visit {d : ℕ} (family : ℕ → List ℕ) (tag : ℕ → Code d)
    (accept : ℕ → List ℕ → Bool) : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → Bool
  | 0, _, _, _, _, m, chosen => accept m chosen
  | fuel+1, once, closed, last, lower, m, chosen =>
    if closed = 32767 then accept m chosen else
      let v := LowStarSearch.pivot closed
      decide (v < 15) && !closed.testBit v && decide ((closed &&& (2^v-1))=2^v-1) &&
        (family v).all fun t =>
          if (t &&& closed)==0 && (v != last || decide (lower ≤ t)) then
            let next := m ||| SpaceCensus.Packed.shift (address (tag t)) m
            withNat (once ^^^ t) fun nextOnce =>
            withNat (closed ||| (once &&& t)) fun nextClosed =>
            withNat next fun nextMask =>
              visit family tag accept fuel nextOnce nextClosed v t nextMask (t :: chosen)
          else true

private theorem visit_eq {d : ℕ} (family : ℕ → List ℕ) (tag : ℕ → Code d)
    (accept : ℕ → List ℕ → Bool) (fuel once closed last lower : ℕ) (stars : List ℕ) :
    visit family tag accept fuel once closed last lower (mask tag stars) stars =
      LowStarSearch.visit family (fun s => accept (mask tag s) s) fuel once closed last lower stars := by
  induction fuel generalizing once closed last lower stars with
  | zero => rfl
  | succ fuel ih =>
    simp only [visit, LowStarSearch.visit, withNat_eq]
    split
    · rfl
    · congr 2
      funext t
      split
      · exact ih _ _ _ _ (t :: stars)
      · rfl

/-- Every physical endpoint assignment yields a leaf together with its
exact cut mask. The decoder does not enter the enumeration. -/
theorem reached {d n : ℕ} (b : SpaceCensus.Basis) (i j : Point → Fin n)
    (distinct : ∀ v, i v ≠ j v) (image : LinearMap.range (projected i j) = decode b)
    (family : ℕ → List ℕ)
    (cover : ∀ t ∈ LowStarChart.candidates b, ∀ e < 15,
      t.testBit e = true → t &&& (2^e-1) = 0 → t ∈ family e)
    (tag : ℕ → Code d) (accept : ℕ → List ℕ → Bool)
    (test : visit family tag accept 30 0 0 15 0 1 [] = true) :
    ∃ s, accept (mask tag s) s = true ∧ Nonempty (LowStarChart.Pattern i j s) ∧
      ∀ t ∈ s, t ∈ LowStarChart.candidates b := by
  let words := LowStarChart.candidates b
  choose physical inFamily reads using fun a => physical_tag b i j a
    (image ▸ LinearMap.mem_range_self (projected i j) (vertex a))
  have member (a : Fin n) : physical a ∈ words := (LowStarChart.candidate_iff b _).mpr (inFamily a)
  have pass := (visit_eq family tag accept 30 0 0 15 0 []).symm.trans test
  obtain ⟨hats, nd, paid, ends⟩ := StarSearch.order_physical_where i j distinct physical reads words
    (fun s => accept (mask tag s) s = true) (fun a _ => member a)
    (fun t ht => mask_small b ((LowStarChart.candidate_iff b _).mp ht)) (by
      intro xs len mem short nz counts
      exact LowStarSearch.complete family _ pass xs len (fun t ht => cover t (mem t ht)) short nz counts)
  let pattern : LowStarChart.Pattern i j (hats.map physical) := ⟨hats, physical, nd, rfl, reads, ends⟩
  refine ⟨_, paid, ⟨pattern⟩, ?_⟩
  intro t ht
  obtain ⟨a, _, rfl⟩ := List.mem_map.mp ht
  exact member a

end Levine.GraphCutSpan
