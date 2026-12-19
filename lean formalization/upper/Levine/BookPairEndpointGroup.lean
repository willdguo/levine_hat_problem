import Levine.BookPairEndpointPacked

/-! One certificate handles any list of endpoints for a fixed final
slot. The packed plane and its three possible maxima occur outside
the loop over endpoints. -/

namespace Levine.BookPair.PriceSearch.EndpointFamily
open Anchor SevenProduct
open Books.EdgeSearch (PrefixEdge)
open private width_eq from Levine.BookPairProjectedPhysical
set_option maxHeartbeats 650000

structure Variant where
  source : ℕ
  dest : ℕ
  ceiling : ℤ

def Variant.edge (offer : Variant) (u : Square) : PrefixEdge :=
  ⟨u, offer.source, offer.dest⟩

def peaks (m : ℕ) (a : Fin 3) (u : Square) (plane : ℤ) : Fin 3 → ℕ :=
  fun r => Projected.maximum m (offsetPlane m a u plane r).toNat

def checkFamily (n : ℕ) (axis : Fin 3) (base : ℤ) (ts : List Projected.Edge) (u : Square)
    (p : ℕ) (offers : List Variant) : Bool :=
  let m := Projected.width n ts
  let plane := Projected.data n axis base ts p
  let x := peaks m axis u plane
  decide (2 ≤ p ∧ p ≤ 128 ∧ ts.length ≤ 7 ∧ m ≤ 16) &&
    (List.finRange 3).all (fun r => accepts m axis u plane r (x r)) &&
    offers.all (fun t => decide (t.source < m ∧ t.dest < m) &&
      approved m p x t.source t.dest t.ceiling)

private theorem append_width (D : Diagram) (ts us : List PrefixEdge) :
    width D (ts ++ us) = max (width D ts) (width D us) := by
  induction ts with
  | nil => simp only [List.nil_append, width, max_eq_right (core_le D us)]
  | cons t ts ih => simp only [List.cons_append, width, ih, max_assoc]

theorem supports_group (D : Diagram) (cap : ℕ) (model : Projected.Bounded D cap)
    (ts : List Projected.Edge) (u : Square) (p : ℕ) (offers : List Variant)
    (ok : checkFamily D.count D.axis (Projected.baseline D.count cap) ts u p offers = true)
    (t : Variant) (member : t ∈ offers) :
    Supported D (ts.map numericEdge ++ [t.edge u]) p t.ceiling := by
  unfold checkFamily at ok
  dsimp only at ok
  rw [width_eq] at ok
  obtain ⟨first, prices⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨size, caps⟩ := Bool.and_eq_true_iff.mp first
  obtain ⟨lo, hi, len, small⟩ := of_decide_eq_true size
  obtain ⟨edge, paid⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp prices t member)
  obtain ⟨src, dst⟩ := of_decide_eq_true edge
  let m := width D (ts.map numericEdge)
  let x := peaks m D.axis u (Projected.data D.count D.axis (Projected.baseline D.count cap) ts p)
  have bounds := bounds_of_checked D ts u p cap model hi (by omega) x
    (fun r => List.all_eq_true.mp caps r (List.mem_finRange r))
  have h := core_le D (ts.map numericEdge)
  refine supported_of_approved D h small (ts.map numericEdge) [] u p lo x
    (by simpa only [List.append_nil] using bounds) t.source t.dest t.ceiling ?_ paid
  rw [append_width, width, width]
  exact max_eq_left (max_le (max_le src dst) h)

end Levine.BookPair.PriceSearch.EndpointFamily
