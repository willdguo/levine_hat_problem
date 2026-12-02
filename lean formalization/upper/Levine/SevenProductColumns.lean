import Levine.SevenProductPackedSupport
import Levine.SevenProductLinear

/-! Packed columns of a fair Boolean cube. The low-order word bits
are the seven named chart hats, followed by any new product endpoints. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 60000000

abbrev Extra := Fin 5
def hats (k : Extra) := 7+k.val
def words (k : Extra) := 2^hats k

def column (m j : ℕ) : ℕ :=
  let half := 2^j
  let block := Packed.wordBase^half
  ((block-1)/(Packed.wordBase-1))*block*((Packed.wordBase^(2^m)-1)/(block^2-1))

theorem column_correct : ∀ (k : Extra) (j : Fin (hats k)), Packed.vector
    (fun z : Fin (2^hats k) => indicator (binaryWord (hats k) z j))=column (hats k) j.val := by
  decide +kernel

theorem Packed.vector_sum {n : ℕ} {I : Type*} [Fintype I] (f : I → Fin n → ℤ) :
    vector (fun j => ∑ i, f i j) = ∑ i, vector (f i) := by
  have all (t : Finset I) : vector (fun j => ∑ i∈t,f i j) = ∑ i∈t,vector (f i) := by
    induction t using Finset.induction with
    | empty => simp only [sum_empty,vector_zero]
    | insert i t hi ih => simp only [sum_insert hi,vector_add,ih]
  exact all univ

theorem Packed.vector_list {n : ℕ} {I : Type*} (t : List I) (f : I → Fin n → ℤ) :
    vector (fun j => (t.map (fun i => f i j)).sum) = (t.map (fun i => vector (f i))).sum := by
  induction t with
  | nil => simp only [List.map_nil,List.sum_nil,vector_zero]
  | cons i t ih => simp only [List.map_cons,List.sum_cons,vector_add,ih]

end Levine.SevenProduct
