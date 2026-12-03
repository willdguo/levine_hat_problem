import Levine.PhysicalCutMasks

/-! The tails of the independent equations form the digits of a single
index. Reading the digits directly makes each mask available without
traversing the other assignments in the same subspace. -/
namespace Levine.PhysicalCutMasks
open Anchor CutSpace QuotientBridge SpaceCensus
open GraphicMinor.Codes (Code)

def atIndex {r : ℕ} (normal : Normal → Code r → ℕ) : List Normal → ℕ → ℕ
  | [], _ => 2^(2^(r+4))-1
  | s::ss, i => normal s (GraphicMinor.Codes.fromNat r i) &&& atIndex normal ss (i / 2^r)

theorem index_of_mem {r : ℕ} (normal : Normal → Code r → ℕ) (ss : List Normal) (m : ℕ)
    (member : m∈possible normal ss) : ∃ a : Fin ((2^r)^ss.length), atIndex normal ss a.val=m := by
  induction ss generalizing m with
  | nil =>
    have e : 2^(2^(r+4))-1=m := (List.mem_singleton.mp member).symm
    exact ⟨0,e⟩
  | cons s ss ih =>
    obtain ⟨u,_,tail⟩ := List.mem_flatMap.mp member
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp tail
    obtain ⟨a,ha⟩ := ih v hv
    have pos : 0 < 2^r := by positivity
    have small : 2^r*a.val+u.val<(2^r)^(s::ss).length := by
      rw [List.length_cons,pow_succ']
      exact (Nat.add_lt_add_left u.isLt _).trans_le
        (by simpa only [Nat.mul_succ] using Nat.mul_le_mul_left (2^r) a.isLt)
    refine ⟨⟨_,small⟩,?_⟩
    change normal s (GraphicMinor.Codes.fromNat r (2^r*a.val+u.val)) &&&
      atIndex normal ss ((2^r*a.val+u.val)/(2^r))=_
    have unit : GraphicMinor.Codes.fromNat r (2^r*a.val+u.val)=u := by
      apply Fin.ext
      simp [GraphicMinor.Codes.fromNat,Nat.mod_eq_of_lt u.isLt]
    rw [unit,Nat.mul_add_div pos,Nat.div_eq_of_lt u.isLt,Nat.add_zero,ha]

theorem indexed {r k n : ℕ} (i j : Point → Fin n) (normal : Normal → Code r → ℕ)
    (good : Columns r normal) (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    ∃ p : FourSubspaces.Index,∃ a : Fin ((2^r)^(FourSubspaces.basis p).length),
      Represents r k (atIndex normal (FourSubspaces.basis p) a.val) i j := by
  obtain ⟨p,m,hm,h⟩ := actual i j normal good image rank
  obtain ⟨a,eq⟩ := index_of_mem normal _ m hm
  exact ⟨p,a,eq ▸ h⟩

end Levine.PhysicalCutMasks
