import Levine.CensusOutputs
import Levine.Classification

/-! A signed leaf of the exhaustive search may be relabeled to a
published graph or to a graph with a verified exterior price. This
certificate uses only the finite formal coordinates, the signed
incidence records, and an injective relabeling of their vertices. -/

namespace Levine.CensusStars

open Anchor CutSpace FiniteGame Terminal QuotientBridge GraphRelabel SpaceCensus
open scoped Classical

private theorem compose (d c : Change) :
    ∃ e : Change, ∀ (n : ℕ) (i j : Point → Fin n),
      e.head i j=c.head (d.head i j) (d.head j i) := by
  obtain ⟨z,hz⟩ := represent ((linear d.offset).comp c.basis.toLinearMap+linear c.offset)
  let e : Change := ⟨c.basis.trans d.basis,z,d.reverseAll != c.reverseAll⟩
  have bit : ∀ a b : Bit, decide (a+b≠0)=(decide (a≠0) != decide (b≠0)) := by decide
  have flip (v : Point) : e.swap v=(c.swap v != d.swap (QuotientSymmetry.points c.basis v)) := by
    simp only [Change.swap,e,member,hz,LinearMap.add_apply,LinearMap.comp_apply,
      LinearEquiv.coe_coe,linear_apply,bit]
    exact (by decide : ∀ p q r s : Bool, ((p != q) != (r != s))=((q != s) != (p != r))) _ _ _ _
  refine ⟨e,fun n i j => ?_⟩
  funext v
  have mapped : QuotientSymmetry.points e.basis v =
      QuotientSymmetry.points d.basis (QuotientSymmetry.points c.basis v) := Subtype.ext rfl
  simp only [Change.head,flip,mapped]
  cases c.swap v <;> cases d.swap (QuotientSymmetry.points c.basis v) <;> rfl

private def rename {m k : ℕ} (p : Fin m ↪ Fin k) (i : ℕ) : ℕ :=
  if h : i<m then (p ⟨i,h⟩).val else 0

structure Reindex (s t : Signature) where
  change : Change
  vertices : Fin t.stars.length ↪ Fin s.stars.length
  edges : ∀ v : Slot,
    let p := QuotientSymmetry.points change.basis (numbered v)
    let old := GraphRecord.ends s.orientation s.stars ((numbered.symm p).val+1)
    (GraphRecord.ends t.orientation t.stars (v.val+1)).map (rename vertices) =
      if change.swap (numbered v) then old.reverse else old

theorem Reindex.realizes {s t : Signature} (r : Reindex s t) {n : ℕ} (i j : Point → Fin n)
    (h : s.Realizes i j) : t.Realizes (r.change.head i j) (r.change.head j i) := by
  obtain ⟨place,inj,endpoints⟩ := h
  refine ⟨place ∘ rename r.vertices,?_,fun v => ?_⟩
  · intro a ha b hb eq
    change a<t.stars.length at ha
    change b<t.stars.length at hb
    change place (rename r.vertices a)=place (rename r.vertices b) at eq
    simp only [rename,dif_pos ha,dif_pos hb] at eq
    exact congrArg Fin.val (r.vertices.injective (Fin.ext
      (inj (r.vertices ⟨a,ha⟩).isLt (r.vertices ⟨b,hb⟩).isLt eq)))
  · let p := QuotientSymmetry.points r.change.basis (numbered v)
    have e := endpoints (numbered.symm p)
    rw [numbered.apply_symm_apply] at e
    rw [←List.map_map,r.edges]
    cases h : r.change.swap (numbered v)
    · simpa only [Bool.false_eq_true,if_false,Change.head,h] using e
    · simp only [if_true,List.map_reverse,e,List.reverse_cons,List.reverse_nil,
        List.nil_append,List.cons_append,Change.head,h,p]

def leafChecked (s : Signature) : Prop :=
  (∃ t∈Catalogue.published, Nonempty (Reindex s t)) ∨
    ∃ price : Terminal.Verified, Nonempty (Reindex s price.signature)

/-- It suffices to discharge the finite leaves of any complete
quotient roster in ranks two through eight. Endpoint colors and the
decoder of the original game can use any number of further hats. -/
theorem terminalCoverage_of_leaves (rosters : ℕ → List Basis)
    (complete : ∀ r, 2≤r → r≤8 → Covers r ((rosters r).map decode))
    (pruned : ∀ r, 2≤r → r≤8 → ∀ b∈rosters r, ∀ s∈signedLeaves b,leafChecked s) :
    Classification.TerminalCoverage := by
  intro n i j f dist _
  dsimp only
  intro small large high
  let r := Module.finrank Bit (LinearMap.range (projected i j))
  obtain ⟨b,hb,s,hs,d,occ⟩ := reaches_signed_leaf i j f dist high _ (complete r small large)
  rcases pruned r small large b hb s hs with ⟨t,ht,⟨rel⟩⟩ | ⟨price,⟨rel⟩⟩
  · obtain ⟨e,he⟩ := compose d rel.change
    exact ⟨t,ht,e,by rw [he,he]; exact rel.realizes _ _ occ⟩
  · have low := price.not_high_after_change _ _ (d.selector f) rel.change (rel.realizes _ _ occ)
    exact (low (high_change d i j f high)).elim

theorem terminalCoverage_of_unpruned
    (pruned : ∀ r, 2≤r → r≤8 → ∀ b∈allLayers r, ∀ s∈signedLeaves b,leafChecked s) :
    Classification.TerminalCoverage :=
  terminalCoverage_of_leaves allLayers (fun r _ _ => allLayers_cover r) pruned

end Levine.CensusStars
