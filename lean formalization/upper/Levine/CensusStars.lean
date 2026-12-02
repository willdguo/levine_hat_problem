import Levine.Quotient.CensusCode
import Levine.StarEnumeration
import Levine.StarPhysical
import Levine.GraphRelabel

/-! From an arbitrary high physical diagram to an enumerated list of
vertex stars. This part of the census needs no stored space counts or
physical-graph counts. -/

namespace Levine.CensusStars

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry GraphReduction SpaceCensus Finset
open scoped BigOperators

def liftMask (q : Code) (a : Fin 16) : ℕ :=
  (Quotient.sectionMask q.val ^^^ Quotient.simplexMask a.val) % (2^15)

def family (b : Basis) : List ℕ :=
  ((List.finRange 2048).filter (fun q => decide (q∈items b))).flatMap fun q =>
    (List.finRange 16).map (liftMask q)

def graphs (b : Basis) := StarSearch.enumerate (family b) 30 0 0 []

private theorem mask_small (b : Basis) {m : ℕ} (hm : m∈family b) : m < 2^15 := by
  obtain ⟨q,_,hq⟩ := List.mem_flatMap.mp hm
  obtain ⟨a,_,rfl⟩ := List.mem_map.mp hq
  exact Nat.mod_lt _ (by decide)

private theorem physical_tag (b : Basis) {n : ℕ} (i j : Point → Fin n) (k : Fin n)
    (belongs : projected i j (vertex k) ∈ decode b) :
    ∃ m∈family b, ∀ s : Fin 15, m.testBit s.val =
      (decide (k=i (numbered s)) != decide (k=j (numbered s))) := by
  let z := cutMap i j (vertex k)
  let q := encoded (coordinates z)
  have hq : q∈items b := (decode_mem b q).mp (by
    rw [vector_encoded]
    exact belongs)
  obtain ⟨a,ha⟩ := (by decide : ∀ t : Four, ∃ a : Fin 16, pointOfNat a.val=t) (axisValues z)
  refine ⟨liftMask q a,List.mem_flatMap.mpr ⟨q,List.mem_filter.mpr
    ⟨List.mem_finRange _,decide_eq_true hq⟩,List.mem_map_of_mem (List.mem_finRange a)⟩,?_⟩
  intro s
  have hb : (liftMask q a).testBit s.val = bits z (numbered s) := by
    simp only [liftMask,Nat.testBit_mod_two_pow,decide_eq_true s.isLt,Bool.true_and,
      q,encoded,Nat.testBit_xor,section_bit,simplex_bit,ha,bits,zeroSection_coordinates,member]
    exact (by decide : ∀ x y : Bit, (decide (x+y≠0) ^^ decide (y≠0))=decide (x≠0)) _ _
  rw [hb]
  simp only [z,bits,star_value]
  have h : ∀ x y : Bool, decide (((if x then 1 else 0 : Bit)+(if y then 1 else 0))≠0) = (x != y) := by decide
  simpa only [decide_eq_true_eq] using h (decide (k=i (numbered s))) (decide (k=j (numbered s)))

/-- The output list gives an ordering of the distinct physical hats,
and its bit at each slot specifies the endpoints of that actual edge. -/
theorem physical_stars (b : Basis) {n : ℕ} (i j : Point → Fin n) (hd : ∀ v, i v≠j v)
    (belongs : ∀ k, projected i j (vertex k)∈decode b) :
    ∃ (hats : List (Fin n)) (tag : Fin n → ℕ), hats.Nodup ∧ hats.map tag∈graphs b ∧
      (∀ k (s : Fin 15), (tag k).testBit s.val =
        (decide (k=i (numbered s)) != decide (k=j (numbered s)))) ∧ (∀ v, i v∈hats ∧ j v∈hats) := by
  choose tag mem eq using fun k => physical_tag b i j k (belongs k)
  obtain ⟨hats,nd,inc,all⟩ := StarSearch.order_physical i j hd tag eq (family b) (graphs b)
    (fun k _ => mem k) (fun _ hm => mask_small b hm) (StarSearch.complete (family b))
  exact ⟨hats,tag,nd,inc,eq,all⟩

private theorem admissible {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hh : GraphRelabel.High i j f) : Admissible (LinearMap.range (projected i j)) := by
  have h : 2*rangeSum (projected i j) Quotient.leader <
      7*(Nat.card (LinearMap.range (projected i j)):ℤ) := by
    simpa only [section_leader_eq] using quotient_screen_of_distance i j (distance_screen i j f hh)
  have transfer (W : Space) (a b : Fintype ↥W)
      (h : 2*(∑ q∈@univ ↥W a, Quotient.leader q.val)<7*(Nat.card W:ℤ)) :
      2*(∑ q∈@univ ↥W b, Quotient.leader q.val)<7*(Nat.card W:ℤ) := by
    cases Subsingleton.elim a b
    exact h
  unfold QuotientBridge.rangeSum at h
  unfold Admissible mass
  exact transfer _ _ _ h

/-- For every rank and every complete quotient roster, the star search
covers the original physical diagram after an invertible change of formal
coordinates. No finiteness assumption is placed on the number of outside
hats across strategies. -/
theorem graph_of_roster {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hd : ∀ v, i v≠j v) (hh : GraphRelabel.High i j f) (roster : List Basis)
    (cover : Covers (Module.finrank Bit (LinearMap.range (projected i j))) (roster.map decode)) :
    ∃ b∈roster, ∃ E : BasisChange,
      let I := i ∘ points E
      let J := j ∘ points E
      ∃ (hats : List (Fin n)) (tag : Fin n → ℕ), hats.Nodup ∧ hats.map tag∈graphs b ∧
        (∀ k (s : Fin 15), (tag k).testBit s.val =
          (decide (k=I (numbered s)) != decide (k=J (numbered s)))) ∧
        (∀ v, I v∈hats ∧ J v∈hats) := by
  let W := LinearMap.range (projected i j)
  obtain ⟨U,hu,E,he⟩ := cover W rfl (admissible i j f hh)
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hu
  refine ⟨b,hb,E.symm,physical_stars b _ _ (fun v => hd (points E.symm v)) ?_⟩
  intro k
  rw [projected_relabel]
  apply (move_mem E (decode b) _).mp
  rw [he]
  have inv : action E (action E.symm (projected i j (vertex k)))=projected i j (vertex k) :=
    action_inverse E.symm _
  rw [inv]
  exact ⟨vertex k,rfl⟩

end Levine.CensusStars
