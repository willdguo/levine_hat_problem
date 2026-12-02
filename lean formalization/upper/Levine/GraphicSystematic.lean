import Levine.GraphicRecognition
import Mathlib.Data.Finset.Max

/-! Choose a smallest set of positions that determines a binary word
in a cut space. On removing any one position, a nonzero word vanishes
at all the others. The resulting point evaluations are therefore a full
coordinate isomorphism, producing a systematic basis for every space. -/

namespace Levine.GraphicMinor

open Anchor
open CutSpace (Point)
open QuotientBridge (cutMap)
open scoped BigOperators Classical

set_option maxHeartbeats 1500000

/-- Every labeled binary subspace has a systematic basis at distinct
physical positions, including the zero-dimensional space. -/
theorem systematic (S : Submodule Bit (Point → Bit)) :
    ∃ m, ∃ piv : Fin m ↪ Point, ∃ b : Module.Basis (Fin m) Bit S,
      ∀ t a, (b t).val (piv a) = if t = a then 1 else 0 := by
  classical
  let determines (s : Finset Point) := ∀ x : S, (∀ v ∈ s, x.val v = 0) → x = 0
  let choices := Finset.univ.filter determines
  have univ : Finset.univ ∈ choices := Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun x hx => by
    apply Subtype.ext
    funext v
    exact hx v (Finset.mem_univ v)⟩
  obtain ⟨s, hs, least⟩ := choices.exists_min_image Finset.card ⟨_, univ⟩
  have sufficient : determines s := (Finset.mem_filter.mp hs).2
  have witnesses (t : s) : ∃ x : S, ∀ u : s, x.val u.val = if u=t then 1 else 0 := by
    have missing : ¬determines (s.erase t.val) := by
      intro h
      have bound := least _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
      exact (not_le_of_gt (Finset.card_erase_lt_of_mem t.property)) bound
    change ¬∀ x : S, (∀ v ∈ s.erase t.val, x.val v = 0) → x = 0 at missing
    push_neg at missing
    obtain ⟨x, outside, nonzero⟩ := missing
    have one : x.val t.val = 1 := by
      have hn : x.val t.val ≠ 0 := by
        intro h
        apply nonzero (sufficient x fun v hv => ?_)
        by_cases e : v = t.val
        · simpa only [e] using h
        · exact outside v (Finset.mem_erase.mpr ⟨e, hv⟩)
      exact (by decide : ∀ y : Bit, y≠0 → y=1) _ hn
    refine ⟨x, fun u => ?_⟩
    by_cases e : u=t
    · subst u
      simpa using one
    · exact (outside _ (Finset.mem_erase.mpr ⟨fun eq => e (Subtype.ext eq), u.property⟩)).trans (if_neg e).symm
  let read : S →ₗ[Bit] (s → Bit) := LinearMap.pi fun t => (LinearMap.proj t.val).comp S.subtype
  have inj : Function.Injective read := by
    apply LinearMap.ker_eq_bot.mp
    apply eq_bot_iff.mpr
    intro x hx
    apply sufficient x
    intro v hv
    exact congrFun (show read x = 0 from hx) (⟨v, hv⟩ : s)
  have top : LinearMap.range read = ⊤ := by
    apply top_unique
    rw [← (Pi.basisFun Bit s).span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨t, rfl⟩
    obtain ⟨x, hx⟩ := witnesses t
    refine ⟨x, ?_⟩
    funext u
    rw [Pi.basisFun_apply]
    change x.val u.val = (Pi.single t 1 : s → Bit) u
    by_cases e : u=t
    · subst u
      simpa using hx t
    · simpa [Pi.single_apply, e, Ne.symm e] using hx u
  let E := LinearEquiv.ofBijective read ⟨inj, LinearMap.range_eq_top.mp top⟩
  let B := (Pi.basisFun Bit s).map E.symm
  let names := Fintype.equivFin s
  let p : Fin (Fintype.card s) ↪ Point := names.symm.toEmbedding.trans ⟨Subtype.val, Subtype.val_injective⟩
  refine ⟨_, p, B.reindex names, fun t a => ?_⟩
  have he := congrFun (E.apply_symm_apply (Pi.basisFun Bit s (names.symm t))) (names.symm a)
  change (read (E.symm _)) (names.symm a) = _ at he
  simpa [p, B, Module.Basis.reindex_apply, Module.Basis.map_apply, Pi.basisFun_apply,
    Pi.single_apply, eq_comm, read] using he

/-- Every physical cut space admits a realization on one more vertex
than its rank; there is no restriction on the original graph. -/
theorem compress_any {n : ℕ} (i j : Point → Fin n) :
    ∃ m, m = Module.finrank Bit (LinearMap.range (cutMap i j)) ∧
      ∃ i' j' : Point → Fin (m+1), LinearMap.range (cutMap i' j') = LinearMap.range (cutMap i j) := by
  obtain ⟨m, piv, b, sys⟩ := systematic (LinearMap.range (cutMap i j))
  exact ⟨m, by simpa using (Module.finrank_eq_card_basis b).symm, compress i j piv b sys⟩

end Levine.GraphicMinor
