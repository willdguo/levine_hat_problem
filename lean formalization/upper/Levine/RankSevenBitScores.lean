import Levine.RankSevenPacked
import Levine.RankSevenWalsh
import Levine.GradientPacked

/-! Fifteen edge masks describe all 2,048 words of the rank-seven
packed cube. Adding and maximizing their bit planes bounds the
uniform exterior price and each of the fifteen marked-edge prices. -/

namespace Levine.RankSeven.BitScores

open Anchor CutSpace Quotient QuotientBridge FiniteGame GraphicMinor SpaceCensus Finset
open SpaceCensus.Packed
open scoped BigOperators

def mask (a : Cube 11) : ℕ :=
  (List.ofFn fun j : Fin 11=>if a j=1 then highMask j.val else 0).foldr (· ^^^ ·) 0

theorem mask_at (a x : Cube 11) : (mask a).testBit (encoded x).val=decide (Quotient.dot a x≠0) := by
  have h (js : List (Fin 11)) :
      ((js.map fun j=>if a j=1 then highMask j.val else 0).foldr (· ^^^ ·) 0).testBit (encoded x).val=
      decide ((js.map fun j=>a j*x j).sum≠0) := by
    induction js with
    | nil => simp
    | cons j l ih =>
      simp only [List.map_cons,List.foldr_cons,Nat.testBit_xor,ih,List.sum_cons]
      have val : (highMask j.val).testBit (encoded x).val=decide (x j≠0) :=
        (high_bit j _).trans (encode_testBit x j)
      rcases Quotient.bit_cases (a j) with z|z
      · simp [z]
      · simp only [z,ite_true,val,one_mul]
        exact (by decide : ∀ b c : Bit, (decide (b≠0) ^^ decide (c≠0))=decide (b+c≠0)) _ _
  simpa only [←List.ofFn_eq_map,List.sum_ofFn,mask,Quotient.dot] using h (List.finRange 11)

def form (k : ℕ) (v : Fin 15) : Module.Dual Bit Q :=
  (LinearMap.proj (numbered v) : (Point→Bit)→ₗ[Bit] Bit).comp (Ambient.packed 7 k)

def edgeMask (k : ℕ) (v : Fin 15) := mask (fun j=>form k v (coordinate j))

theorem edge_at (k : ℕ) (v : Fin 15) (x : Q) :
    (edgeMask k v).testBit (encoded x).val=bits (Ambient.packed 7 k x) (numbered v) := by
  rw [edgeMask,mask_at]
  exact congrArg (fun q : Bit=>decide (q≠0)) (RankEight.Fourier.dual_ext (form k v) x)

def weight (m : Fin 16) (v : Point) : ℤ := if m.val=(numbered.symm v).val+1 then 2 else 1

def laneWith (col : Fin 15→ℕ) (m a : Fin 16) (v : Fin 15) : List ℕ :=
  if (simplexMask a.val).testBit v.val then
    (if m.val=v.val+1 then [0,col v] else [col v]) else []

def lane (k : ℕ) := laneWith (edgeMask k)

theorem lane_at (k : ℕ) (m a : Fin 16) (v : Fin 15) (x : Q) :
    (value (lane k m a v) (encoded x) : ℤ) =
    weight m (numbered v)*indicator (bits (Ambient.packed 7 k x) (numbered v) && member (pointOfNat a.val) (numbered v)) := by
  cases fixed : member (pointOfNat a.val) (numbered v) <;>
    cases flag : bits (Ambient.packed 7 k x) (numbered v) <;>
    by_cases same : m.val=v.val+1 <;>
    simp [lane,laneWith,simplex_bit,weight,same,fixed,Packed.value,edge_at,flag,bitVal,indicator]

def termWith (col : Fin 15→ℕ) (m a : Fin 16) := GradientPacked.total (List.ofFn (laneWith col m a))

def term (k : ℕ) := termWith (edgeMask k)

theorem term_at (k : ℕ) (m a : Fin 16) (x : Q) :
    (value (term k m a) (encoded x):ℤ)=
      ∑ v,weight m v*indicator (bits (Ambient.packed 7 k x) v && member (pointOfNat a.val) v) := by
  change (value (GradientPacked.total (List.ofFn (lane k m a))) (encoded x):ℤ)=_
  rw [GradientPacked.total_value,List.map_ofFn,List.sum_ofFn,Nat.cast_sum]
  simp only [Function.comp_apply,lane_at]
  exact numbered.sum_comp (fun v : Point=>weight m v*indicator (bits (Ambient.packed 7 k x) v && member (pointOfNat a.val) v))

def fromColumns (col : Fin 15→ℕ) (m : Fin 16) := GradientPacked.maxima (List.ofFn (termWith col m))

def planes (k : ℕ) := fromColumns (edgeMask k)

theorem upper (k : ℕ) (m : Fin 16) (x : Q) (t : Four) :
    (∑ v,weight m v*indicator (bits (Ambient.packed 7 k x) v && member t v))≤
      value (planes k m) (encoded x) := by
  let a := Ambient.fourCode t
  have arg : pointOfNat a.val=t := Ambient.point_code t
  rw [←arg,←term_at]
  exact_mod_cast GradientPacked.mem_le_maxima _ _ (List.mem_ofFn.mpr ⟨a,rfl⟩) (encoded x)

def normals (m : Fin 16) (t : Point) : ℕ :=
  if m.val=0 then 1 else if member t.val (numbered ⟨m.val-1,by omega⟩) then 1 else 0

def scale (m : Fin 16) : ℤ := if m.val=0 then 8 else 4
def threshold (m : Fin 16) : ℤ := if m.val=0 then 30 else 32

private theorem edge_weights : ∀ m : Fin 16, ∀ v : Point,
    WeightedCuts.edgeWeight (normals m) v=scale m*weight m v := by decide +kernel
theorem scale_pos : ∀ m : Fin 16, 0<scale m := by decide
theorem normals_pos : ∀ m : Fin 16,0<∑ t,normals m t := by decide
theorem threshold_eq : ∀ m : Fin 16,16*(∑ t,(normals m t:ℤ))=scale m*threshold m := by decide

theorem signed_upper {n : ℕ} (i j : Point→Fin n) (k : ℕ) (m : Fin 16) (x : Word n)
    (y : Q) (cut : bits (Ambient.packed 7 k y)=active i j x) (a b : Four) :
    WeightedCuts.hitsAt (normals m) i j x a-WeightedCuts.hitsAt (normals m) i j x b≤
      scale m*(value (planes k m) (encoded y):ℤ) := by
  have hit : ∀ p q : Bool,∀ s t : Bit,
      WeightedCuts.positiveHit p q (decide (s≠0))-WeightedCuts.positiveHit p q (decide (t≠0))≤
      indicator ((p != q) && decide (s+t≠0)) := by decide
  have each (v : Point) :
      weight m v*(WeightedCuts.positiveHit (x (i v)) (x (j v)) (member a v)-
        WeightedCuts.positiveHit (x (i v)) (x (j v)) (member b v))≤
      weight m v*indicator (bits (Ambient.packed 7 k y) v && member (a+b) v) := by
    apply mul_le_mul_of_nonneg_left _ (by unfold weight;split <;> decide)
    simpa only [cut,active,member,QuotientBridge.dot_add] using hit (x (i v)) (x (j v)) (CutSpace.dot a v) (CutSpace.dot b v)
  have h := (sum_le_sum (s:=univ) fun v _=>each v).trans (upper k m y (a+b))
  apply le_trans _ (mul_le_mul_of_nonneg_left h (scale_pos m).le)
  apply le_of_eq
  simp only [WeightedCuts.hitsAt,edge_weights,←sum_sub_distrib,Finset.mul_sum,mul_sub,mul_assoc]

end Levine.RankSeven.BitScores
