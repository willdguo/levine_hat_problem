import Levine.PhysicalCutEdgeColumns
import Levine.PhysicalCutMaskCoordinates
import Levine.RankSevenCoreClosure

/-! Each of the fifteen edge columns is a vector in the dual of the
quotient chart. A linear relation between these columns is also a
relation between the endpoint pairs, viewed as binary incidence vectors.
Consequently the endpoints at a basis of columns determine the other
unordered pairs, including pairs that use the same two physical hats. -/

namespace Levine.PhysicalEdgeEquations

open Anchor CutSpace QuotientBridge SpaceCensus
open GraphicMinor.Codes (Code vector word unit xor)
open PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open private edge_pair from Levine.PhysicalCutEdgeColumns

abbrev Slot := Fin 15

def column (r k : ℕ) : Slot → Code (r + 4) := edgeKey (field (r := r) k)

def pair {m : ℕ} (a b : Fin m) : Code m := xor (unit a) (unit b)

def combine {d : ℕ} {α : Type*} (f : α → Code d) : List α → Code d
  | [] => 0
  | a :: l => xor (f a) (combine f l)

private theorem vec_zero {d : ℕ} : vector (0 : Code d) = 0 := by
  funext i
  simp [GraphicMinor.Codes.vector]

private theorem pair_at {m : ℕ} (a b q : Fin m) :
    vector (pair a b) q = (if q = a then 1 else 0) + (if q = b then 1 else 0) := by
  simp only [pair, GraphicMinor.Codes.vector_xor, GraphicMinor.Codes.vector_unit, Pi.add_apply]
  simp [GraphicMinor.coordinate, Pi.single_apply, eq_comm]

/-- The same map on all fifteen columns recovers their binary endpoint
vectors. Naming the hats is arbitrary, so this also applies while only
some vertex names have been fixed. -/
theorem physical_map {r k n m : ℕ} (i j : Point → Fin n)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (name : Fin n → Fin m) :
    ∃ L : Quotient.Cube (r+4) →ₗ[Bit] Quotient.Cube m, ∀ v : Slot,
      L (vector (column r k v)) = vector (pair (name (i (numbered v))) (name (j (numbered v)))) := by
  let color (q : Fin m) (a : Fin n) : Bit := if q = name a then 1 else 0
  have inside (q : Fin m) : cutMap i j (color q) ∈ LinearMap.range (packed r k) := by
    apply (packed_range _).mpr
    exact image ▸ LinearMap.mem_range_self (projected i j) (color q)
  choose rows agrees using inside
  let L := LinearMap.pi fun q => pairing (rows q)
  refine ⟨L, fun v => funext fun q => ?_⟩
  change pairing (rows q) (vector (column r k v)) = _
  rw [show pairing (rows q) (vector (column r k v)) =
    pairing (vector (column r k v)) (rows q) by simp [pairing, Quotient.dot, mul_comm]]
  have h := edge_pair (field (r := r) k) (field_read k) v (word (rows q))
  simp only [GraphicMinor.Codes.vector_word] at h
  rw [column, h, agrees, pair_at]
  rfl

private theorem map_combine {d m : ℕ} {α : Type*} (L : Quotient.Cube d →ₗ[Bit] Quotient.Cube m)
    (f : α → Code d) (g : α → Code m) (same : ∀ t, L (vector (f t)) = vector (g t))
    (xs : List α) : L (vector (combine f xs)) = vector (combine g xs) := by
  induction xs with
  | nil => simp [combine, vec_zero]
  | cons a xs ih => simp only [combine, GraphicMinor.Codes.vector_xor, map_add, same, ih]

/-- Compute a dependent edge by XOR of already assigned endpoint pairs.
When the XOR has any number of nonzero bits other than two it cannot be
an edge between distinct vertices under an injective naming. -/
theorem forces {r k n m : ℕ} (i j : Point → Fin n)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (name : Fin n → Fin m) (v : Slot) (xs : List Slot)
    (eq : column r k v = combine (column r k) xs) :
    pair (name (i (numbered v))) (name (j (numbered v))) =
      combine (fun t => pair (name (i (numbered t))) (name (j (numbered t)))) xs := by
  obtain ⟨L, same⟩ := physical_map i j image name
  apply GraphicMinor.Codes.vector_injective
  calc _ = L (vector (column r k v)) := (same v).symm
       _ = _ := eq ▸ map_combine L _ _ same xs

private theorem combine_off {m : ℕ} {α : Type*} (f : α → Code m) (q : Fin m)
    (xs : List α) (off : ∀ t ∈ xs, vector (f t) q = 0) : vector (combine f xs) q = 0 := by
  induction xs with
  | nil => simp [combine, vec_zero]
  | cons a xs ih =>
    rw [combine, GraphicMinor.Codes.vector_xor, Pi.add_apply, off a List.mem_cons_self,
      ih (fun t ht => off t (List.mem_cons_of_mem a ht)), zero_add]

/-- Every hat on an edge determined by the displayed slots already
occurs at one of their ends. -/
theorem endpoints_seen {r k n : ℕ} (i j : Point → Fin n)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (v : Slot) (distinct : i (numbered v) ≠ j (numbered v)) (xs : List Slot)
    (eq : column r k v = combine (column r k) xs) (a : Fin n)
    (onEdge : a = i (numbered v) ∨ a = j (numbered v)) :
    ∃ t ∈ xs, a = i (numbered t) ∨ a = j (numbered t) := by
  by_contra! no
  have absent := combine_off (fun t => pair (i (numbered t)) (j (numbered t))) a xs
    (fun t ht => by simp [pair_at, (no t ht).1, (no t ht).2])
  have h := forces i j image id v xs eq
  simp only [id_eq] at h
  rw [← h, pair_at] at absent
  rcases onEdge with rfl | rfl <;> simp [distinct, Ne.symm distinct] at absent

end Levine.PhysicalEdgeEquations
