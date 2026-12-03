import Levine.AffinePhysicalPrice
import Levine.PhysicalPrefixSearch
import Levine.MarkedMaskBudget

/-! A prefix certificate lists possible cuts as fifteen-bit words.
Closure under the chosen stars and every permissible remaining star
guarantees that the list contains the cut space of every completion. -/
namespace Levine.AffineWordBounds

open Anchor CutSpace QuotientBridge FiniteGame Finset AffineCutCompletions
open GraphicMinor.Codes (Code vector word xor fromNat)
open PhysicalStarPatterns (spanOf)
open scoped BigOperators Classical

abbrev CutWord := Code 15
abbrev Edges := Point → Bit

def decode : CutWord ≃ Edges where
  toFun u v := vector u (numbered.symm v)
  invFun c := word (fun j => c (numbered j))
  left_inv u := by simp
  right_inv c := by funext v; simp

theorem decodes (t : ℕ) : decode (fromNat 15 t) = LowStarChart.star t := by
  funext v
  change (if (t % 2^15).testBit (numbered.symm v).val then (1:Bit) else 0) =
    if t.testBit (numbered.symm v).val then 1 else 0
  rw [Nat.testBit_mod_two_pow, decide_eq_true (numbered.symm v).isLt, Bool.true_and]

theorem decode_xor (a b : CutWord) : decode (xor a b) = decode a + decode b := by
  funext v
  exact congrFun (GraphicMinor.Codes.vector_xor a b) (numbered.symm v)

def sums : List ℕ → Finset CutWord
  | [] => {0}
  | t :: ts =>
    let rest := sums ts
    rest ∪ rest.image (xor (fromNat 15 t))

private theorem zero_decode : decode 0 = 0 := by
  funext v
  simp [decode, GraphicMinor.Codes.vector]

private theorem sum_mem (S : Submodule Bit Edges) (chosen : List ℕ)
    (generators : ∀ t ∈ chosen, LowStarChart.star t ∈ S) :
    ∀ u ∈ sums chosen, decode u ∈ S := by
  induction chosen with
  | nil => simp [sums, zero_decode]
  | cons t ts ih =>
    have tail := ih (fun w hw => generators w (List.mem_cons_of_mem t hw))
    intro u hu
    rcases Finset.mem_union.mp hu with old | extra
    · exact tail _ old
    · obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp extra
      rw [decode_xor, decodes]
      exact S.add_mem (generators t List.mem_cons_self) (tail v hv)

def closed (allowed : List CutWord) (t : ℕ) : Bool :=
  allowed.all fun u => allowed.contains (xor u (fromNat 15 t))

private noncomputable def stable (A : Finset Edges) : Submodule Bit Edges where
  carrier := {c | ∀ x ∈ A, x+c ∈ A}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb x hx
    exact (add_assoc x a b) ▸ hb _ (ha x hx)
  smul_mem' := by
    intro a x hx
    rcases Quotient.bit_cases a with h | h
    · simp [h]
    · simpa [h] using hx

private theorem stable_span (A : List CutWord) (ts : List ℕ)
    (hs : ts.all (closed A) = true) :
    spanOf ts ≤ stable (A.toFinset.map decode.toEmbedding) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨t, ht, rfl⟩ x hx
  obtain ⟨u, hu, rfl⟩ := Finset.mem_map.mp hx
  have ok := List.all_eq_true.mp (List.all_eq_true.mp hs t ht) u (List.mem_toFinset.mp hu)
  have mem : xor u (fromNat 15 t) ∈ A := List.contains_iff_mem.mp ok
  exact Finset.mem_map.mpr ⟨_, List.mem_toFinset.mpr mem, by
    simpa only [Equiv.toEmbedding_apply, decodes] using decode_xor u (fromNat 15 t)⟩

private theorem mem_points (S : Submodule Bit Edges) (c : Edges) : c ∈ points S ↔ c ∈ S := by
  constructor
  · intro h
    obtain ⟨x, _, rfl⟩ := Finset.mem_map.mp h
    exact x.property
  · intro h
    exact Finset.mem_map.mpr ⟨⟨c, h⟩, mem_univ _, rfl⟩

def wordSum (moves : Finset CutWord) (g : CutWord → ℤ) (x : CutWord) : ℤ :=
  ∑ h ∈ moves, g (xor x h)

def budget (allowed : List CutWord) (chosen : List ℕ) (size : ℕ) (g : CutWord → ℤ) (t : ℤ) :=
  allowance allowed.toFinset (sums chosen) size (wordSum (sums chosen) g) t

private theorem same (allowed moves : Finset CutWord) (size : ℕ)
    (f : Edges → ℤ) (g : CutWord → ℤ) (read : ∀ u, f (decode u)=g u) (t : ℤ) :
    allowance (allowed.map decode.toEmbedding) (moves.map decode.toEmbedding) size
      (translateSum (moves.map decode.toEmbedding) f) t =
      allowance allowed moves size (wordSum moves g) t := by
  have value (u : CutWord) : translateSum (moves.map decode.toEmbedding) f (decode u) = wordSum moves g u := by
    simp only [translateSum, wordSum, Finset.sum_map, Equiv.toEmbedding_apply, ←decode_xor, read]
  simp only [allowance, ←Finset.map_sdiff, Finset.sum_map, Finset.card_map, Equiv.toEmbedding_apply, value]

theorem rejects {n : ℕ} (i j : Point → Fin n) (chosen permitted : List ℕ)
    (lower : spanOf chosen ≤ LinearMap.range (cutMap i j))
    (upper : LinearMap.range (cutMap i j) ≤ spanOf chosen ⊔ spanOf permitted)
    (allowed : List CutWord) (zero : (0 : CutWord) ∈ allowed)
    (left : chosen.all (closed allowed) = true) (right : permitted.all (closed allowed) = true)
    (w : Point → ℕ) (positive : ∃ v, 0 < w v) (g : CutWord → ℤ)
    (price : ∀ u, g u ≤ 16*(∑ v, (w v : ℤ)) - 5*WeightedCuts.unsigned w (bits (decode u)))
    (t : ℤ) (paid : 0 ≤ budget allowed chosen (Nat.card (LinearMap.range (cutMap i j))) g t)
    (rule : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j rule := by
  let S := LinearMap.range (cutMap i j)
  let m := (sums chosen).map decode.toEmbedding
  let A := allowed.toFinset.map decode.toEmbedding
  let f (c : Edges) := g (decode.symm c)
  have read (u : CutWord) : f (decode u)=g u := by simp [f]
  have moves (h : Edges) (hh : h ∈ m) : h ∈ S := by
    obtain ⟨u, hu, rfl⟩ := Finset.mem_map.mp hh
    exact sum_mem S chosen (fun z hz => lower (Submodule.subset_span ⟨z, hz, rfl⟩)) _ hu
  have h0 : (0 : Edges) ∈ A := Finset.mem_map.mpr ⟨0, List.mem_toFinset.mpr zero, zero_decode⟩
  have hasZero : ∀ xs : List ℕ, (0 : CutWord) ∈ sums xs := by
    intro xs
    induction xs with
    | nil => simp [sums]
    | cons a xs ih => exact Finset.mem_union_left _ ih
  refine AffineCutCompletions.excludes i j w positive f (fun c _ => by simpa [f] using price (decode.symm c))
    m A m ⟨0, Finset.mem_map.mpr ⟨0, hasZero chosen, zero_decode⟩⟩ moves ?_ ?_ t ?_ rule
  · intro h hh
    exact (mem_points S h).2 (moves h hh)
  · intro h hh
    have hv := (upper.trans (sup_le (stable_span allowed chosen left) (stable_span allowed permitted right)))
      ((mem_points S h).1 hh)
    simpa only [zero_add] using hv 0 h0
  · exact (same allowed.toFinset (sums chosen) _ f g read t).symm ▸ paid

end Levine.AffineWordBounds
