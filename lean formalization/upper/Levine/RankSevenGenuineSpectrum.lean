import Levine.RankSevenTetrahedralPrice
import Levine.RankSevenCaps

/-! An eleven-bit chart reads twelve coordinates of the physical cut. The
verified tetrahedral score table gives every primal value in these coordinates.
A bit-plane Walsh transform then gives the coefficient at each frequency. -/

namespace Levine.RankSeven.GenuineSpectrum

open Anchor Quotient GraphicMinor RankEight.Fourier RankSeven.TetrahedralRows
open SpaceCensus SpaceCensus.Packed Finset
open scoped BigOperators Classical
open private sum_coordinates from Levine.RankEightFourier
open private inputs inputs_eq from Levine.RankEightTetrahedronTransform

private theorem encode_sum {d : ℕ} (l : List (Cube d)) :
    encode l.sum=(l.map encode).foldr (· ^^^ ·) 0 := by
  induction l with
  | nil => simp [encode]
  | cons x l ih => simp [encode_add,ih]

def applyColumns (cols : Fin 11→ℕ) (w : Code) : ℕ :=
  (List.ofFn fun j : Fin 11=>if w.val.testBit j.val then cols j else 0).foldr (· ^^^ ·) 0

theorem columns_correct (L : Q→ₗ[Bit] Cube 12) (cols : Fin 11→ℕ)
    (hc : ∀ j,encode (L (coordinate j))=cols j) (x : Q) :
    applyColumns cols (encoded x)=encode (L x) := by
  let terms (j : Fin 11) := x j • L (coordinate j)
  have basis : (List.ofFn terms).sum=L x := by
    rw [List.sum_ofFn,←sum_coordinates x]
    change (∑ j,x j • L (coordinate j)) = L (∑ j,x j • coordinate j)
    simp only [map_sum,map_smul]
  rw [←basis,encode_sum,List.map_ofFn]
  apply congrArg (List.foldr (· ^^^ ·) 0)
  apply congrArg List.ofFn
  funext j
  change (if (encode x).testBit j.val then cols j else 0)=encode (x j • L (coordinate j))
  rw [QuotientBridge.encode_testBit]
  rcases bit_cases (x j) with eq|eq
  · simp [eq,encode]
  · simpa [eq] using (hc j).symm

def primal (cols : Fin 11→ℕ) (w : Code) := RankEight.atWord 12 inputs (applyColumns cols w)

theorem primal_correct (a : Fin 16) (s : Fin 3) (cols : Fin 11→ℕ)
    (hc : ∀ j,encode (genuineMap a s (coordinate j))=cols j) (x : Q) :
    primal cols (encoded x)=TetrahedralRows.score a s x := by
  rw [primal,columns_correct _ _ hc,RankEight.atWord_encode,inputs_eq,lookup_tabulate]
  rfl

def start (p : List ℕ) : Walsh.Tables := (p,List.replicate p.length 0)

private theorem nil_read (n : ℕ) (w : Code) : value (List.replicate n 0) w=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ,value,ih,bitVal]

theorem spectrum (a : Fin 16) (s : Fin 3) (cols : Fin 11→ℕ)
    (hc : ∀ j,encode (genuineMap a s (coordinate j))=cols j)
    (p : List ℕ) (input : ∀ w : Code,(value p w:ℤ)=primal cols w)
    (q : List ℕ) (offset : ℕ) (t : Walsh.Tables) (transform : t=Walsh.transform (start p))
    (representation : GradientPacked.plus t.1 (Caps.constant 15 offset)=GradientPacked.plus t.2 q)
    (small : offset<2^15) (x : Q) :
    (value q (encoded x):ℤ)-offset=coefficient (TetrahedralRows.score a s) x := by
  have e := congrArg (fun l=>value l (encoded x)) representation
  simp only [GradientPacked.plus_value,Caps.constant_at _ _ _ small] at e
  have base : Walsh.readAt (start p)=TetrahedralRows.score a s := by
    funext y
    simp only [Walsh.readAt,start,nil_read,Nat.cast_zero,sub_zero,input,primal_correct a s cols hc]
  have ht : Walsh.readAt t x=coefficient (TetrahedralRows.score a s) x := by
    rw [transform,Walsh.transform_correct,base]
    simp [Walsh.valid,start]
  rw [←ht]
  unfold Walsh.readAt
  omega

end Levine.RankSeven.GenuineSpectrum
