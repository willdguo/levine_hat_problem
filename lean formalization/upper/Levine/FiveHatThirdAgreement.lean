import Levine.FiveHatThirdArrangement
import Levine.FiveHatThirdJointPhysical

/-! Apply the complete relative-placement enumeration to two physical
merged observations, with the third record as root. All six input slots
and every hidden hat are integrated against the original strategy. -/

namespace Levine.FiveHats.Third.Mixed

open Anchor CutSpace FiniteGame Finset GraphRelabel Joint
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators Classical

private theorem pair_eq {p q : Mixed.Pair} (l : p.left=q.left) (r : p.right=q.right)
    (f : p.fresh=q.fresh) : p=q := by
  cases p; cases q; dsimp at *
  subst_vars
  rfl

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {k : Kind}

theorem agree_with_third (cert : Checked.Checks) (cases : Roster.Checks) (b : Roster.Base)
    (A : Seed hn g T y (newKind b)) (B : Seed hn g T z k) : Nonempty (Agreement A B) := by
  obtain ⟨L,fresh,q,putA,putB⟩ := shared_layout b A B
  let f := firstFrame A.change b
  let rev := A.change.reverseAll
  let shift := normalizationShift A.change f
  let p := (Roster.base b).frame.position
  let dA := chartSide A f p rev shift
  let d := chartSide B f q rev shift
  have first : dA=Roster.base b := by
    exact (congrArg (Side.mk (newKind b)) (normalized A.change b A.old)).trans
      (congrArg (fun nr => Side.mk nr (Roster.base b).frame) (base_registered b).1.symm)
  have a_loc : ∀ i,L.site (dA.frame.place false i)=some (A.hats i) := by rw [first];exact putA
  have b_loc : ∀ i,L.site (d.frame.place fresh i)=some (B.hats i) := putB d.frame rfl
  have ok : Roster.Valid (Roster.normalId k) d.frame.basis :=
    second_valid A.change B.change b k A.old B.old q rev shift
  have nzA (u : Old.OldPoint) : Old.formal dA.frame.basis u≠0 := by
    rw [first]
    exact ((base_registered b).2.2.2.2.2.1 u).1
  have arrows : Roster.SameArrows d dA :=
    shared_arrows A B f p q rev shift L fresh nzA (fun u => (ok u).1) a_loc b_loc
  rw [first] at arrows
  obtain ⟨a,second_eq⟩ := Roster.enumerate cases b d fresh rfl ok q.bijective arrows
  let j := Roster.caseNumber b k a fresh
  have joint : Checked.pair j=⟨dA,d,fresh⟩ := pair_eq
    ((Roster.actual_base b k a fresh).trans first.symm) second_eq (Roster.actual_fresh b k a fresh)
  have align : (Checked.pair j).Aligned := by
    apply physical_alignment cert j (fun x h => g (L.sample rev x h)) (siteCode A.change (extend T y))
      (siteCode B.change (extend T z))
    · intro l
      rw [joint]
      exact same_old_from_changes T y z A.change B.change f shift (second (newKind b)) (second k) p q rev rev l
    · intro side v
      change (16/5 : ℚ) ≤ ∑ x : Word 6, Joint.uniform x * ∑ h : Word n, (Fintype.card (Word n) : ℚ)⁻¹ *
        (if side then ((Checked.pair j).right.score (Checked.pair j).fresh v x
          (siteCode B.change (extend T z) (g (L.sample rev x h))) : ℚ) else
          ((Checked.pair j).left.score false v x (siteCode A.change (extend T y) (g (L.sample rev x h))) : ℚ))
      rw [joint]
      cases side
      · exact A.row_in_layout f p rev shift L false a_loc v
      · exact B.row_in_layout f q rev shift L fresh b_loc v
  rw [joint] at align
  obtain ⟨_,sharedKey,sw,sets⟩ := align
  refine ⟨⟨sw,?_,?_⟩⟩
  · exact @key_of_frames A.change B.change b A.old (second (newKind b)) (second k) p q rev rev shift
      (refs (newKind b) (member (newKind b) true)) (refs k (member k true)) sharedKey
  · intro w side
    have h := sets (L.project rev w) side
    change (Mixed.cell (newKind b) (dA.frame.word false (L.project rev w)) = some (member (newKind b) side)) ↔
      (Mixed.cell k (d.frame.word fresh (L.project rev w)) = some (member k (side.xor sw))) at h
    rwa [A.cell_in_layout f p rev shift L false a_loc w,B.cell_in_layout f q rev shift L fresh b_loc w] at h

end Levine.FiveHats.Third.Mixed
