import Levine.PhysicalMaskRanks

/-! When the mass leaves only codimension zero or one, a single binary
normal specifies the whole cut space. Its low four bits record the
restriction to the simplex coordinates. -/
namespace Levine.SingleCutMasks

open Anchor CutSpace FiniteGame Quotient QuotientBridge SpaceCensus RankSeven.Ambient
open PhysicalCutMasks
open GraphicMinor.Codes (Code fromNat vector)
open RankEight.Fourier (pairing)
open scoped BigOperators

def normalIndex {r : ℕ} (s : Normal) (u : Code r) := fromNat (r+4) (s.val+16*u.val)

def stripes {r : ℕ} (row : Fin (r+4) → ℕ) (a : Code (r+4)) :=
  (List.ofFn fun j : Fin (r+4) => if a.val.testBit j.val then row j else 0).foldr (· ^^^ ·) 0

def mask {r : ℕ} (row : Fin (r+4) → ℕ) (a : Code (r+4)) := (2^(2^(r+4))-1) ^^^ stripes row a

def StripeRows {r : ℕ} (row : Fin (r+4) → ℕ) : Prop :=
  ∀ j (x : Code (r+4)), (row j).testBit x.val=x.val.testBit j.val

private theorem stripe_read {r : ℕ} (row : Fin (r+4) → ℕ) (good : StripeRows row)
    (a x : Code (r+4)) : (stripes row a).testBit x.val=decide (pairing (vector a) (vector x)≠0) := by
  have step (l : List (Fin (r+4))) :
      ((l.map (fun j : Fin (r+4) => if a.val.testBit j.val then row j else 0)).foldr (· ^^^ ·) 0).testBit x.val=
        decide ((l.map (fun j => vector a j * vector x j)).sum≠0) := by
    induction l with
    | nil => simp
    | cons j l ih =>
      simp only [List.map_cons,List.foldr_cons,Nat.testBit_xor,List.sum_cons,ih]
      have digit : ((if a.val.testBit j.val then row j else 0):ℕ).testBit x.val =
          decide (vector a j * vector x j ≠ 0) := by
        cases h : a.val.testBit j.val <;> cases t : x.val.testBit j.val <;>
          simp [GraphicMinor.Codes.vector,h,t,good j x]
      rw [digit]
      exact (by decide : ∀ v w : Bit, (decide (v≠0) ^^ decide (w≠0))=decide (v+w≠0)) _ _
  simpa only [stripes,←List.ofFn_eq_map,List.sum_ofFn,pairing,LinearMap.coe_mk,AddHom.coe_mk,Quotient.dot]
    using step (List.finRange (r+4))

theorem columns {r : ℕ} (row : Fin (r+4) → ℕ) (good : StripeRows row)
    (read : ∀ s u,vector (normalIndex (r:=r) s u)=join (pointOfNat s.val) (vector u)) :
    Columns r (fun s u => mask row (normalIndex s u)) := by
  intro s u x
  change (mask row (normalIndex s u)).testBit x.val=true ↔ PhysicalCutMasks.column s u x=0
  have top : (2^(2^(r+4))-1).testBit x.val=true := by simp [Nat.testBit_two_pow_sub_one,x.isLt]
  rw [mask,Nat.testBit_xor,top,stripe_read row good,read]
  simp [PhysicalCutMasks.column]

private theorem basis_nonzero : ∀ a : FourSubspaces.Index, ∀ s∈FourSubspaces.basis a, s≠0 := by decide +kernel

/-- The proof keeps the uncut space, represented by the zero normal, and
every hyperplane with nonzero simplex restriction. -/
theorem high {r k n : ℕ} (i j : Point → Fin n) (d : ∀ v,i v≠j v)
    (odd : ¬∃ s : Fin n → Bool,∀ v,s (i v)≠s (j v)) (normal : Code (r+4) → ℕ)
    (good : Columns r (fun s u => normal (normalIndex s u))) (full : normal 0=2^(2^(r+4))-1)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (lower : ℕ)
    (enough : (lower:ℤ) ≤ SpaceCensus.mass (decode (Archive.basis r k)))
    (dimension : ∀ a : FourSubspaces.Index,PhysicalMaskRanks.allowed r lower (r+4-(FourSubspaces.basis a).length)=true →
      (FourSubspaces.basis a).length ≤ 1)
    (f : Word n → Four →ₗ[Bit] Bit) (large : GraphRelabel.High i j f) :
    ∃ b : Code (r+4), (b=0 ∨ ∃ s≠0,∃ u : Code r,b=normalIndex s u) ∧
      Represents r k (normal b &&& (2^(2^(r+4))-1)) i j := by
  obtain ⟨a,allowed,m,hm,rep⟩ := PhysicalMaskRanks.high_mask i j d odd _ good image rank lower enough f large
  have size := dimension a allowed
  cases h : FourSubspaces.basis a with
  | nil =>
    simp [h,possible] at hm
    subst m
    exact ⟨0,Or.inl rfl,by simpa [full] using rep⟩
  | cons s ss =>
    have hz : ss=[] := List.length_eq_zero_iff.mp (by simpa [h] using size)
    subst ss
    simp only [h,possible,List.mem_flatMap,List.mem_finRange,true_and,List.map_cons,List.map_nil,List.mem_singleton] at hm
    obtain ⟨u,hu⟩ := hm
    refine ⟨normalIndex s u,Or.inr ⟨s,basis_nonzero a s (by simp [h]),u,rfl⟩,?_⟩
    simpa [hu] using rep

end Levine.SingleCutMasks
