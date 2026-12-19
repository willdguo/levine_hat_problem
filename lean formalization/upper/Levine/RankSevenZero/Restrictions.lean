import Levine.RankSevenRemainingCores
import Levine.SignedCoreFlags
import Levine.Quotient.CensusBoolean

/-! The parity equations involve eight edges. The ninth slot repeats
the first. A pair with second entry zero asserts that the first entry
cannot be the restriction of an active cut, since the empty exterior
cannot contain a missed edge. -/
namespace Levine.RankSeven.Zero

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus SignedCorePrice
open WeightedCuts RemainingCores
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

abbrev slot := RemainingCores.loc 0

def codes : List ℕ :=
  [0,417,194,355,244,341,54,407,248,345,58,411,12,429,206,367]

def prices : List Flags := [
  [(407,407), (407,411), (411,407), (411,411)],
  [(244,244), (244,248), (248,244), (248,248)],
  [(355,355), (355,367), (367,355), (367,206), (367,367), (206,206), (206,367)],
  [(355,355), (355,367), (367,355), (367,429), (367,367), (429,429), (429,367)],
  [(54,0), (58,0), (341,0), (345,0), (417,0), (429,0), (194,0), (206,0)]]

def price (j : Fin 7) : Flags := prices[j.val % 5]?.getD []

def weights : Fin 5 → Fin 15 → ℕ := ![
  ![1,1,1,0,1,1,3,0,1,1,3,3,1,1,0],
  ![1,1,0,2,1,1,0,2,1,1,0,2,1,1,0],
  ![1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],
  ![1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],
  ![1,1,0,0,1,0,0,0,1,0,0,1,1,1,0]]

def edges : Fin 5 → Fin 15 → ℕ := ![
  ![11,11,8,10,11,11,10,10,11,11,10,10,5,5,10],
  ![4,4,8,8,8,8,8,8,8,8,8,8,8,8,8],
  ![8,8,8,8,8,8,8,8,8,8,8,8,8,8,8],
  ![8,8,8,8,8,8,8,8,8,8,8,8,8,8,8],
  ![4,2,6,4,4,4,4,4,4,4,4,2,2,4,4]]

def index (j : Fin 7) : Fin 5 := ⟨j.val % 5, Nat.mod_lt _ (by decide)⟩
def scale (j : Fin 7) : ℕ := ![10,8,8,8,0] (index j)
def mass (j : Fin 7) : ℕ := ![18,14,15,15,7] (index j)
def weight (j : Fin 7) (t : Point) := weights (index j) (numbered.symm t)

theorem positive (j : Fin 7) : ∃ t, 0 < weight j t := by
  refine ⟨numbered 0,?_⟩
  rw [weight,Equiv.symm_apply_apply]
  exact (by decide : ∀ a : Fin 5, 0 < weights a 0) _

theorem total_mass (j : Fin 7) : (∑ t, (weight j t : ℤ)) = (mass j : ℤ) := by
  rw [← Equiv.sum_comp numbered (fun v => (weight j v : ℤ))]
  simp only [weight,Equiv.symm_apply_apply]
  exact (by decide +kernel : ∀ a, (∑ t, (weights (index a) t : ℤ)) = (mass a : ℤ)) j

theorem edge : ∀ (j : Fin 7) (v : Fin 15),
    edgeWeight (weight j) (numbered v) = (edges (index j) v : ℤ) := by
  intro j v
  unfold edgeWeight
  rw [← Equiv.sum_comp numbered (fun t => if member t.val (numbered v) then (weight j t : ℤ) else 0)]
  simp only [weight,Equiv.symm_apply_apply]
  have h : ∀ (u : Fin 5) (e : Fin 15), (∑ t : Fin 15,
      if member (numbered t).val (numbered e) then (weights u t : ℤ) else 0) = (edges u e : ℤ) :=
    by decide +kernel
  exact h _ _

private theorem complete : ∀ t : Four, core slot (member t) ∈ codes := by decide +kernel

private theorem listed : ∀ fs ∈ prices, ∃ j : Fin 7, price j = fs := by
  intro fs h
  simp only [prices,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl
  · exact ⟨0,rfl⟩
  · exact ⟨1,rfl⟩
  · exact ⟨2,rfl⟩
  · exact ⟨3,rfl⟩
  · exact ⟨4,rfl⟩

private theorem least : ∀ (j : Fin 7) (t : Four),
    (price j).any (fun p => p.2 == core slot (member t)) = true →
    ∀ v : Fin 15, member t (numbered v) = true → scale j ≤ edges (index j) v := by decide +kernel

def missing (u : Fin 7) (c : Point → Bool) := Penalty slot (price u) c 0

def charge (u : Fin 7) (c : Point → Bool) (t : Four) : ℤ :=
  if missing u c then 0 else
    raw (weight u) c t - if Penalty slot (price u) c t then 2*(scale u : ℤ) else 0

theorem one_price {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 7 0))
    (ok : (graphList 0).all (passes codes prices) = true) :
    ∃ u : Fin 7, ∀ (x : Word n) (a b : Four),
      hitsAt (weight u) i j x a - hitsAt (weight u) i j x b ≤ charge u (active i j x) (a+b) := by
  obtain ⟨hats,nd,mem,endpoints⟩ := physical_graphs i j distinct 0 image
  have pass := List.all_eq_true.mp ok _ mem
  obtain ⟨fs,hfs,safe⟩ := SignedCorePrice.covers slot distinct hats nd endpoints codes complete prices pass
  obtain ⟨u,rfl⟩ := listed _ hfs
  refine ⟨u, fun x a b => ?_⟩
  have present : missing u (active i j x) ≠ true := by
    intro h
    obtain ⟨v,_,ht,_⟩ := safe x a 0 h
    have z : ∀ p : Fin 15, member 0 (numbered p) = false := by decide +kernel
    rw [← numbered.apply_symm_apply v,z] at ht
    contradiction
  rw [charge,if_neg present]
  apply local_bound
  intro loss
  obtain ⟨v,hv,ht,ha⟩ := safe x a (a+b) loss
  refine ⟨v,hv,ht,ha,?_⟩
  have marked : (price u).any (fun p => p.2 == core slot (member (a+b))) = true :=
    List.any_eq_true.mpr ⟨_,List.contains_iff_mem.mp loss,by simp⟩
  obtain ⟨e,rfl⟩ := numbered.surjective v
  rw [edge]
  exact_mod_cast least u (a+b) marked e ht

end Levine.RankSeven.Zero
