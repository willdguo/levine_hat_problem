import Levine.FiveHatOldTables

/-! A basis contains three of the seven nonzero vectors in its plane.
All five star masks of one basis can be checked in one integer: each
endpoint contributes to its own seven-bit field. -/

namespace Levine.FiveHats.Joint.Old

open Finset
open Distinct (Label)
open scoped BigOperators

def plane (a : Fin 5) (j : OldPoint) : Label :=
  let row : ℕ := ![0xeca8642,0xfdb9642,0xfeba541,0xfedc321,0xdcba761] a
  ⟨Checked.digit row (4*j.val) 4 % 16,Nat.mod_lt _ (by decide)⟩

private theorem in_plane : ∀ a (r : Label), r.val ≠ 0 → SevenHat.oddDot (Paired.mergedNormal a).val r.val = false →
    ∃ j, r=plane a j := by decide +kernel

private def column (i : Fin 3) : OldPoint := ![0,1,3] i
private theorem formal_column (f : Fin 3 → Label) (i : Fin 3) : formal f (column i) = (f i).val := by
  fin_cases i <;> simp [formal,column,show Nat.testBit 1 1 = false by decide,
    show Nat.testBit 1 2 = false by decide,show Nat.testBit 2 1 = true by decide,
    show Nat.testBit 2 2 = false by decide,show Nat.testBit 4 1 = false by decide,
    show Nat.testBit 4 2 = true by decide]

def compactRanks (a : Fin 5) : Prop := ∀ i j k : OldPoint, let x:=plane a i; let y:=plane a j; let z:=plane a k
  Valid a ![x,y,z] → basis a (rank a x y z) = ![x,y,z]

instance (a : Fin 5) : Decidable (compactRanks a) := by unfold compactRanks; infer_instance

theorem rank_of_compact (a : Fin 5) (checked : compactRanks a) : rank_checked_at a := by
  intro x y z h
  let f := ![x,y,z]
  have covers (i : Fin 3) : ∃ j, f i = plane a j := by
    have ok : formal f (column i) ≠ 0 ∧ SevenHat.oddDot (Paired.mergedNormal a).val (formal f (column i)) = false :=
      h (column i)
    rw [formal_column] at ok
    exact in_plane a (f i) ok.1 ok.2
  obtain ⟨i,ex⟩ := covers 0
  obtain ⟨j,ey⟩ := covers 1
  obtain ⟨k,ez⟩ := covers 2
  change x=_ at ex
  change y=_ at ey
  change z=_ at ez
  subst x; subst y; subst z
  exact checked i j k h

def packMasks (m : Head → ℕ) : ℕ := m 0 + 128*(m 1 + 128*(m 2 + 128*(m 3 + 128*m 4)))

private theorem unpack_two (a b c d : ℕ) (ha : a<128) (hc : c<128) (h : a+128*b=c+128*d) :
    a=c ∧ b=d := by omega

private theorem pack_inj (m n : Head → ℕ) (hm : ∀ i, m i<128) (hn : ∀ i, n i<128)
    (h : packMasks m = packMasks n) : m=n := by
  obtain ⟨e0,h1⟩ := unpack_two _ _ _ _ (hm 0) (hn 0) h
  obtain ⟨e1,h2⟩ := unpack_two _ _ _ _ (hm 1) (hn 1) h1
  obtain ⟨e2,h3⟩ := unpack_two _ _ _ _ (hm 2) (hn 2) h2
  obtain ⟨e3,e4⟩ := unpack_two _ _ _ _ (hm 3) (hn 3) h3
  funext i
  fin_cases i <;> first | exact e0 | exact e1 | exact e2 | exact e3 | exact e4

private theorem pack_sum (m : Head → ℕ) : packMasks m = ∑ i : Head, m i*128^i.val := by
  simp [packMasks,Fin.sum_univ_succ]
  ring

private def pay (p : OldPoint) (e : Head × Head) : ℕ :=
  let a := 128^e.1.val
  let b := if e.1=e.2 then 0 else 128^e.2.val
  2^p.val*(a+b)

private theorem paid : ∀ (p : OldPoint) (a b : Head),
    (∑ i : Head, (if a=i ∨ b=i then 2^p.val else 0) * 128^i.val) = pay p (a,b) := by decide +kernel

def packedArrows (es : OldPoint → Head × Head) : ℕ := ∑ p, pay p (es p)

private theorem mask_eq_packed (es : OldPoint → Head × Head) : packMasks (mask es) = packedArrows es := by
  rw [pack_sum]
  simp only [mask,Finset.sum_mul]
  rw [Finset.sum_comm]
  exact sum_congr rfl (fun p _ => paid p (es p).1 (es p).2)

private theorem mask_lt (es : OldPoint → Head × Head) (i : Head) : mask es i < 128 := by
  apply lt_of_le_of_lt (b := (∑ p : OldPoint, 2^p.val))
  · apply sum_le_sum
    intro p _
    split <;> simp
  · decide

private theorem cached_lt (c : Base) (u : BasisNumber) (i : Head) : cachedRaw c u i < 128 := by
  unfold cachedRaw Checked.digit
  exact Nat.lt_of_le_of_lt Nat.and_le_right (by decide)

def compactRaw (c : Base) : Prop := ∀ u : BasisNumber,
  packedArrows (rawEnds (chart c) (basis (anchor c) u)) = packMasks (cachedRaw c u)

instance (c : Base) : Decidable (compactRaw c) := by unfold compactRaw; infer_instance

theorem raw_of_compact (c : Base) (h : compactRaw c) : raw_checked_at c := by
  intro u i
  exact congrFun (pack_inj _ _ (mask_lt _) (cached_lt c u) ((mask_eq_packed _).trans (h u))) i

end Levine.FiveHats.Joint.Old
