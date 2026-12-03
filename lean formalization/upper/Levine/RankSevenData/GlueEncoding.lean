import Levine.RankSevenData.GlueLabels
import Levine.RankSevenGenuineSpectrum

/-! The projected frequency word selects a set of exterior slots.
The frequency in the full chart is their XOR together with the
old-hat boundary read in the marked-path basis. -/

namespace Levine.RankSeven.GlueEncoding

open Anchor Quotient QuotientBridge RankEight.Fourier SpaceCensus Finset
open scoped BigOperators Classical
open private encode_sum from Levine.RankSevenGenuineSpectrum

def applyBits {r : ℕ} (columns : Fin r→ℕ) (u : ℕ) :=
  (List.ofFn (fun j:Fin r=>if u.testBit j.val then columns j else 0)).foldr (· ^^^ ·) 0

theorem apply_mod {r : ℕ} (columns : Fin r→ℕ) (u : ℕ) :
    applyBits columns (u%2^r)=applyBits columns u := by
  unfold applyBits
  apply congrArg (List.foldr (· ^^^ ·) 0)
  apply congrArg List.ofFn
  funext j
  simp only [Nat.testBit_mod_two_pow,decide_eq_true j.isLt,Bool.true_and]

theorem apply_xor {r : ℕ} (columns : Fin r→ℕ) (u v : ℕ) :
    applyBits columns (u ^^^ v)=applyBits columns u ^^^ applyBits columns v := by
  let take (w : ℕ) (j : Fin r) := if w.testBit j.val then columns j else 0
  have slot (j : Fin r) : take (u ^^^ v) j = take u j ^^^ take v j := by
    cases a : u.testBit j.val <;> cases b : v.testBit j.val <;>
      simp [take, Nat.testBit_xor, a, b]
  have fold (l : List (Fin r)) : ((l.map (take (u ^^^ v))).foldr (· ^^^ ·) 0)=
      (l.map (take u)).foldr (· ^^^ ·) 0 ^^^ (l.map (take v)).foldr (· ^^^ ·) 0 := by
    induction l with
    | nil => simp
    | cons j l ih =>
      simp only [List.map_cons,List.foldr_cons]
      rw [ih, slot]
      ac_rfl
  simpa only [applyBits,List.ofFn_eq_map,take] using fold (List.finRange r)

def lane (z : ℕ) : Code := Fin.ofNat 2048 z

private theorem lane_xor (a b : ℕ) : lane (a ^^^ b)=wordXor (lane a) (lane b) := by
  apply Fin.ext
  exact Nat.xor_mod_two_pow (n:=11)

def key {t c : ℕ} (E : Fin t→ℕ) (A : Fin c→ℕ) (u z : ℕ) :=
  lane (applyBits E u ^^^ applyBits A z)

theorem translated {t c : ℕ} (E : Fin t→ℕ) (A : Fin c→ℕ) (u z v : ℕ) :
    key E A u (z ^^^ v)=wordXor (key E A u z) (lane (applyBits A v)) := by
  unfold key
  rw [apply_xor,←Nat.xor_assoc,lane_xor]

theorem apply_encode {r d : ℕ} (columns : Fin r→Cube d) (u : Cube r) :
    applyBits (fun j=>encode (columns j)) (encode u)=encode (∑ j,u j • columns j) := by
  rw [←List.sum_ofFn,encode_sum,List.map_ofFn]
  apply congrArg (List.foldr (· ^^^ ·) 0)
  apply congrArg List.ofFn
  funext j
  change (if (encode u).testBit j.val then _ else 0)=encode (u j • columns j)
  rw [encode_testBit]
  rcases bit_cases (u j) with eq|eq <;> simp [eq,encode]

def liftedWord {t c : ℕ} (ext : Fin t→ℕ) (old : Fin c→ℕ) (masks : Fin t→ℕ) (u : ℕ) :=
  applyBits ext u ^^^ applyBits old (applyBits masks u)

theorem reads {t c n : ℕ} (E : Fin t→Q) (A : Fin c→Q) (p q : Fin t→Fin n) (hat : Fin c ↪ Fin n)
    (u : Cube t) :
    liftedWord (fun j=>encode (E j)) (fun i=>encode (A i))
      (fun j=>GlueLabels.label hat (p j) ^^^ GlueLabels.label hat (q j)) (encode u)=
      encode (GlueCoordinates.lifted E A (GlueParity.star p q) hat u) := by
  unfold liftedWord GlueCoordinates.lifted GlueCoordinates.combination
  rw [encode_add,apply_encode,←apply_encode A,GlueLabels.boundary]
  congr 2
  rw [←apply_encode]
  simp only [GlueLabels.label,encode_add]

theorem exact_roster {t : ℕ} (P : Submodule Bit (Cube t)) (T : Submodule Bit Q)
    (f : Cube t→Q) (inj : Function.Injective f)
    (physical : ∀ z,z∈orthogonal T ↔ ∃ u∈P,z=f u)
    (L : List ℕ) (nd : L.Nodup) (rep : ∀ x,x∈L ↔ ∃ u∈P,encode u=x)
    (read : ℕ→Code) (correct : ∀ x,read (encode x)=encoded (f x)) :
    (L.map read).Nodup ∧ ∀ v : Code,v∈L.map read ↔ vector v∈orthogonal T := by
  constructor
  · apply nd.map_on
    intro a ha b hb eq
    obtain ⟨x,_,rfl⟩:=(rep _).mp ha
    obtain ⟨y,_,rfl⟩:=(rep _).mp hb
    simp only [correct] at eq
    exact congrArg encode (inj (by simpa only [vector_encoded] using congrArg vector eq))
  · intro v
    rw [List.mem_map,physical]
    constructor
    · rintro ⟨a,ha,eq⟩
      obtain ⟨x,hx,rfl⟩:=(rep _).mp ha
      rw [correct] at eq
      exact ⟨x,hx,by rw [←eq,vector_encoded]⟩
    · rintro ⟨x,hx,eq⟩
      exact ⟨encode x,(rep _).mpr ⟨x,hx,rfl⟩,by rw [correct,←eq,encoded_vector]⟩

end Levine.RankSeven.GlueEncoding
