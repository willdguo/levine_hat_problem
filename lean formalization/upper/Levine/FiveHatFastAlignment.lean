import Levine.FiveHatJointChecks
import Levine.FiveHatCells

/-! The 75 compatible placements use just fifteen relative actions on
the visible five hats. Check each action once on the 32 graph words.
An individual placement must also pass the old-frequency check. -/

namespace Levine.FiveHats.Joint.Checked

open FiniteGame Finset
open Distinct (Label)
open scoped BigOperators

abbrev Rotation := Fin 15

private def geometry (k : Case) : Rotation :=
  let ids : ℕ := 0xffffffffffffffffffffc5d786b9eaffffffffffffffffffffffffffffffa795eb6d8cffffffffffffffffffffffffffffffb68e75cad9ffffffffffffffffffffffffffffff896acde5b7ffffffffffffffffffffffffffffffedcba98765fffffffffffffffffffffffffffffffffffffffff01f4f2ff3ffffffffffffffffffffffffffffff2ff01ff3f4ffffffffffffffffffffffffffffff3ff2f0f41fffffffffffffffffffffffffffffff1ff4f3f02fffffffffffffffffffffffffffffff4ff32ff1f0
  ⟨digit ids (4*k.val) 4%15,Nat.mod_lt _ (by decide)⟩

private def shape (v : Rotation) : Bool := decide (5≤v.val)
private def flip (v : Rotation) : Bool := (0x52c0 : ℕ).testBit v.val
private def perm (v : Rotation) (i : Head) : Head :=
  let p : ℕ := ![18056,6163,12386,1305,8900,18056,8984,14346,5148,17601,10307,738,1620,12561,4259] v
  ⟨digit p (3*i.val) 3 % 5,Nat.mod_lt _ (by decide)⟩
private def cellPerm (v : Rotation) (i : Head) : Head :=
  let p : ℕ := ![18056,4378,8739,2257,13380,18056,668,16467,13380,9985,4378,2257,5344,8739,14346] v
  ⟨digit p (3*i.val) 3 % 5,Nat.mod_lt _ (by decide)⟩

private def reword (v : Rotation) (w : FlipPattern) : FlipPattern :=
  FiveHatAnchor.code (fun j => ((FiveHatAnchor.code.symm w) (perm v j)).xor (flip v))

private def graphCell (s : Bool) (w : FlipPattern) : Option Head :=
  let c := referenceCell s (cyclicWord s w)
  if h : c < 5 then some ⟨c,h⟩ else none

private def action (v : Rotation) : Prop := Function.Bijective (cellPerm v) ∧ ∀ w : FlipPattern,
  (graphCell (shape v) w).map (cellPerm v) = graphCell (shape v) (reword v w)

private instance (v : Rotation) : Decidable (action v) := inferInstanceAs (Decidable (_ ∧ _))

private theorem actions : ∀ v, action v := by decide +kernel

private def placement (k : Case) : Prop := retained k = true →
  fresh k = false ∧ (pair k).left.second = shape (geometry k) ∧ (pair k).right.second = shape (geometry k) ∧
  (pair k).right.reverse = (pair k).left.reverse.xor (flip (geometry k)) ∧
  (∀ j, (pair k).right.position j = (pair k).left.position (perm (geometry k) j)) ∧
  ∀ i, (pair k).left.old (Paired.rawLabel (pair k).left.second i) =
    (pair k).right.old (Paired.rawLabel (pair k).right.second (cellPerm (geometry k) i))

private instance (k : Case) : Decidable (placement k) := inferInstanceAs (Decidable (_ → _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

private theorem placements : ∀ k, placement k := by decide +kernel

private theorem word_action (A B : View) (v : Rotation) (phase : B.reverse=A.reverse.xor (flip v))
    (loc : ∀ j, B.position j = A.position (perm v j)) (x : Word 6) :
    B.word false x = reword v (A.word false x) := by
  unfold reword View.word
  rw [Equiv.symm_apply_apply]
  apply congrArg FiveHatAnchor.code
  funext i
  have h : B.place false i = A.place false (perm v i) := by
    simp only [View.place,loc,Bool.false_and,Bool.false_eq_true,if_false]
  rw [h,phase]
  exact (Bool.xor_assoc _ _ _).symm

/-- Each retained pair uses an explicit permutation of the five cells
on every actual six-hat word and preserves their projected frequencies. -/
theorem aligned_of_retained_fast (k : Case) (hk : retained k = true) : (pair k).Aligned := by
  let A := (pair k).left
  let B := (pair k).right
  let v := geometry k
  obtain ⟨hf,sA,sB,phase,positions,keys⟩ := placements k hk
  let e := Equiv.ofBijective (cellPerm v) (actions v).1
  refine ⟨hf,e,fun x => ?_⟩
  have hw := word_action A B v phase positions x
  have hcell : (A.cell false x).map e = B.cell (fresh k) x := by
    rw [hf]
    change (graphCell A.second (A.word false x)).map (cellPerm v) = graphCell B.second (B.word false x)
    rw [show A.second=shape v from sA,show B.second=shape v from sB,hw]
    exact (actions v).2 _
  refine ⟨?_,hcell⟩
  change (A.cell false x).map (fun i => A.old (Paired.rawLabel A.second i)) =
    (B.cell (fresh k) x).map (fun j => B.old (Paired.rawLabel B.second j))
  rw [←hcell]
  cases h : A.cell false x with
  | none => rfl
  | some i => exact congrArg some (keys i)

end Levine.FiveHats.Joint.Checked
