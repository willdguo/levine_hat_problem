import Levine.FiveHatOldData

/-! Exhaust the normalized second descriptions by using the actual
seven old arrows and the verified incidence calculations. -/

namespace Levine.FiveHats.Joint.Old

open Finset
open Distinct (Label)
open scoped BigOperators

theorem exists_basis {a : Fin 5} {f : Fin 3 → Label} (h : Valid a f) : ∃ u, basis a u = f := by
  have e : ![f 0, f 1, f 2] = f := by funext i; fin_cases i <;> rfl
  exact ⟨rank a (f 0) (f 1) (f 2), (rank_checked _ _ _ _ (e.symm ▸ h)).trans e⟩

private theorem equal_of_fields {d e : View} (h : EqualFields d e) : d = e := by
  cases d; cases e; rcases h with ⟨h1,h2,h3,h4,h5⟩; subst_vars; rfl

theorem case_base : ∀ (b c : Base) (a fresh : Bool),
    (Checked.pair (caseNumber b c a fresh)).left = base b := by
  intro b c a fresh
  have e : Checked.left (caseNumber b c a fresh) = (⟨b.val, by omega⟩ : Checked.Descriptor) :=
    (by decide +kernel : ∀ (b c : Base) (a fresh : Bool), Checked.left (caseNumber b c a fresh) =
      (⟨b.val, by omega⟩ : Checked.Descriptor)) b c a fresh
  exact congrArg Checked.view e

/-- Exhaustion allows an arbitrary basis of the second old kernel,
an arbitrary permutation of its five graph vertices, a global reversal,
and an arbitrary common three-bit Walsh shift. -/
theorem exists_checked_view (b c : Base) (d : View) (f : Bool)
    (hchart : d.second = chart c) (hv : Valid (anchor c) d.basis)
    (hpos : Function.Bijective d.position) (hmatch : SameArrows d (base b)) :
    ∃ a, (Checked.pair (caseNumber b c a f)).right = d := by
  obtain ⟨u,hu⟩ := exists_basis hv
  have hm (i : Head) : cachedRaw c u i = cachedBase b (d.position i) := by
    rw [← raw_checked, ← base_checked, hu, ← hchart]
    exact mask_of_same hpos.1 hmatch i
  have hfp : fingerprint (cachedRaw c u) = fingerprint (cachedBase b) := by
    unfold fingerprint
    simp only [hm]
    exact (Equiv.ofBijective d.position hpos).sum_comp (fun i : Head => 2^(cachedBase b i))
  obtain ⟨j,rfl⟩ := candidates_checked b c u hfp
  have hp : position b c j = d.position := funext fun i => positions_checked b c j i _ (hm i)
  have he : candidateView b c j d.reverse d.shift = d := equal_of_fields ⟨hchart.symm,hu,hp,rfl,rfl⟩
  obtain ⟨a, ha⟩ := directions_checked b c j d.reverse d.shift (he.symm ▸ hmatch)
  refine ⟨a, ?_⟩
  rw [show (Checked.pair (caseNumber b c a f)).right = (Checked.pair (caseNumber b c a false)).right
    from congrArg Checked.view (right_independent b c a f).symm]
  exact (equal_of_fields ha).symm.trans he

end Levine.FiveHats.Joint.Old
