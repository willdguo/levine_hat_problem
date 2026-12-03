import Levine.RankSevenData.GlueEncoding
import Levine.RankSevenData.GlueBoxes

/-! A transition checks all 2,048 possible frequencies together.
A change of one old-hat label translates the coefficient table by XOR.
The bit-plane comparison certifies every entry of the translated table. -/

namespace Levine.RankSeven.GlueBoxTables

open Anchor Quotient SpaceCensus SpaceCensus.Packed
open private read_value from Levine.RankSevenCaps
set_option maxRecDepth 8192
set_option exponentiation.threshold 4096

def dominates (a b : List ℕ) (v : Code) :=
  GraphPlanes.leMask fullMask (a.map (shift v)) b == fullMask

theorem dominates_at {a b : List ℕ} {v : Code} (h : dominates a b v=true) (w : Code) :
    value a (wordXor w v)≤value b w := by
  have eq := beq_iff_eq.mp h
  have bit : (GraphPlanes.leMask fullMask (a.map (shift v)) b).testBit w.val=true := by
    rw [eq]
    exact at_fullMask w
  simpa only [read_value,value_shift] using (GraphPlanes.leMask_bit _ _ (at_fullMask w) _ _).mp bit

private theorem value_lt (p : List ℕ) (w : Code) : value p w<2^p.length := by
  induction p with
  | nil => exact Nat.zero_lt_one
  | cons a l ih =>
    simp only [value,List.length_cons,pow_succ]
    cases e:a.testBit w.val <;> simp only [bitVal] <;> omega

def peak {t : ℕ} (tables : Fin (t+1)→Fin (t+1)→List ℕ) (large : ℕ) (key : ℕ→ℕ→Code)
    (u a b z : ℕ) :=
  if h:a+b≤t then value (tables ⟨a,by omega⟩ ⟨b,by omega⟩) (key u z) else large

private theorem peak_le {t : ℕ} (tables : Fin (t+1)→Fin (t+1)→List ℕ) (large : ℕ)
    (short : ∀ i j,2^(tables i j).length≤large) (key : ℕ→ℕ→Code) (u a b z : ℕ) :
    peak tables large key u a b z≤large := by
  unfold peak
  split
  · exact (value_lt _ _).le.trans (short _ _)
  · rfl

theorem steps {t : ℕ} (tables : Fin (t+1)→Fin (t+1)→List ℕ) (large : ℕ)
    (short : ∀ i j,2^(tables i j).length≤large) (key : ℕ→ℕ→Code) (move : ℕ→Code)
    (trans : ∀ u z v,key u (z ^^^ v)=wordXor (key u z) (move v))
    (opts : Bool→List ℕ)
    (one : ∀ i j : Fin (t+1),∀ h:i.val+j.val<t,∀ v∈opts false,
      dominates (tables i j) (tables ⟨i.val+1,by omega⟩ j) (move v)=true)
    (two : ∀ i j : Fin (t+1),∀ h:i.val+j.val<t,∀ v∈opts true,
      dominates (tables i j) (tables i ⟨j.val+1,by omega⟩) (move v)=true) :
    (∀ u a b z,∀ v∈opts false,peak tables large key u a b (z ^^^ v)≤peak tables large key u (a+1) b z) ∧
    (∀ u a b z,∀ v∈opts true,peak tables large key u a b (z ^^^ v)≤peak tables large key u a (b+1) z) := by
  constructor
  · intro u a b z v hv
    by_cases h:a+b<t
    · simp only [peak,dif_pos (show a+b≤t by omega),dif_pos (show a+1+b≤t by omega),trans]
      exact dominates_at (one ⟨a,by omega⟩ ⟨b,by omega⟩ h v hv) _
    · have too : peak tables large key u (a+1) b z = large := dif_neg (show ¬a+1+b≤t by omega)
      rw [too]
      exact peak_le _ _ short _ _ _ _ _
  · intro u a b z v hv
    by_cases h:a+b<t
    · simp only [peak,dif_pos (show a+b≤t by omega),dif_pos (show a+(b+1)≤t by omega),trans]
      exact dominates_at (two ⟨a,by omega⟩ ⟨b,by omega⟩ h v hv) _
    · have too : peak tables large key u a (b+1) z = large := dif_neg (show ¬a+(b+1)≤t by omega)
      rw [too]
      exact peak_le _ _ short _ _ _ _ _

end Levine.RankSeven.GlueBoxTables
