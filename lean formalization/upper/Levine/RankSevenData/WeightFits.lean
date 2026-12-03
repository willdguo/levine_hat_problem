import Levine.RankSevenData.WeightedCoreProfile
import Levine.RankSevenData.WeightCounts
import Levine.RankSevenData.CoreArithmetic

namespace Levine.RankSeven.WeightedCore

open Anchor Quotient CutSpace QuotientBridge GradientMask RankEight.Fourier SpaceCensus SpaceCensus.Packed Finset LowSigned CoreProfile
open scoped BigOperators Classical
open private marked_bit from Levine.RankSevenData.CoreFits
open private nil_read from Levine.RankSevenGenuineSpectrum

/-- A finite lower table records a sign loss for each marked cut and each
exterior. A finite upper table compares the remaining weight with the
claimed primal score. -/
theorem fit {m : ℕ} (w : Point→ℕ) (valueAt : ℕ→ℕ) (actual : ∀ v,(valueAt v:ℤ)=count w v)
    (k : Fin 37) (L : Layout) (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (o : WordCode m)
    (price : WordCode m→Fin 16→ℕ) (cut : Code→ℕ) (primal : List ℕ)
    (read : ∀ z : Q,cut (encoded z)=pack (Ambient.packed 7 k.val z))
    (tags : Code→WordCode m) (tags_ok : ∀ v,tags v=sample p (cut v))
    (colors : WordCode L.count→WordCode m) (cross sign : WordCode L.count→ℕ)
    (states : ∀ y,colors y=localCut L r y ∧ cross y=crossings L p r y ∧ sign y=reference L p r o y)
    (lower : ∀ y (a b : Fin 16),price (colors y) a≤valueAt (cross y &&& simplexMask a.val &&& (sign y ^^^ simplexMask b.val)))
    (upper : ∀ v a,valueAt (cut v &&& simplexMask a.val)≤value primal v+2*price (tags v) a) :
    Fits w k L p r o (fun z=>(value primal (encoded z):ℤ)) := by
  intro z y _cut same a b
  let c:=pack (Ambient.packed 7 k.val z)
  let marked:=support p
  obtain ⟨sy,cy,oy⟩:=states y
  have sampled : sample p c=localCut L r y := congrArg word (funext same)
  have boundL:=lower y a b
  have boundU:=upper (encoded z) a
  rw [tags_ok,read] at boundU
  have tag : sample p c=colors y := sampled.trans sy.symm
  change valueAt (c &&& simplexMask a.val)≤value primal (encoded z)+2*price (sample p c) a at boundU
  rw [tag] at boundU
  have eqc : count w (c &&& simplexMask a.val &&& marked &&& (sign y ^^^ simplexMask b.val))=
      count w (cross y &&& simplexMask a.val &&& (sign y ^^^ simplexMask b.val)) := by
    apply sum_congr rfl
    intro v _
    apply congrArg (fun h=>WeightedCuts.edgeWeight w v*indicator h)
    change (_:ℕ).testBit (numbered.symm v).val=_
    simp only [cutBits,Nat.testBit_and]
    have eq:=marked_bit p (fun u=>crossing L (r u) y) c same (numbered.symm v)
    rw [Nat.testBit_and] at eq
    change _=((cross y).testBit _ && _ && _)
    rw [cy]
    change _=((spread p _).testBit _ && _ && _)
    rw [←eq]
    dsimp only [marked]
    ac_rfl
  have ub : (valueAt (c &&& simplexMask a.val):ℤ)≤value primal (encoded z)+2*price (colors y) a := by exact_mod_cast boundU
  have lb : (price (colors y) a:ℤ)≤valueAt (cross y &&& simplexMask a.val &&& (sign y ^^^ simplexMask b.val)) := by exact_mod_cast boundL
  rw [actual] at ub lb
  change count w (c &&& simplexMask a.val) - 2*count w (c &&& simplexMask a.val &&& marked &&&
    (reference L p r o y ^^^ simplexMask b.val))≤_
  rw [←oy,eqc]
  linarith

def Small (p : List ℕ) (N : ℕ) := ∀ T : Submodule Bit Q,T⊔LinearMap.range (Ambient.formal 7)=⊤ →
  5*(∑ x:T,(value p (encoded x.val):ℤ))≤16*(Fintype.card T:ℤ)*N

theorem small_of_tree (p q : List ℕ) (offset limit norm : ℕ) (t : FrequencyTree.Tree)
    (law : ∀ x,FrequencyTree.score q offset x=coefficient (fun z=>(value p (encoded z):ℤ)) x)
    (ok : FrequencyTree.check q offset FrequencyTree.startMask limit [0] t=true)
    (bound : 5*(limit:ℤ)≤(16*norm:ℤ)*2048) : Small p norm := by
  intro T cover
  by_contra! high
  let g (z : Q) : ℤ:=value p (encoded z)
  have harm : (16*(norm:ℤ))*(Fintype.card T)<5*(∑ z:T,g z.val) := by
    rw [show (16*(norm:ℤ))*(Fintype.card T)=16*(Fintype.card T:ℤ)*norm by ring]
    exact high
  have cap:=FrequencyTree.bound cover t ok
  simp only [law] at cap
  letI:=CutSpectrum.dualFintype (V:=Q)
  let e : orthogonal T ≃ T.dualAnnihilator := dual.toEquiv.subtypeEquiv (fun _=>Iff.rfl)
  have req:=(CutSpectrum.mean_test T g (16*norm) 5).mp harm
  have eq:=Equiv.sum_comp e (fun v:T.dualAnnihilator=>CutSpectrum.coefficient g v.val)
  have id (x:orthogonal T) : CutSpectrum.coefficient g (e x).val=coefficient g x.val := rfl
  rw [←eq] at req
  simp only [id,show Fintype.card Q=2048 by simp [Q,Cube,show Fintype.card Bit=2 by decide]] at req
  change (∑ x:orthogonal T,coefficient g x.val)≤limit at cap
  have cap5:=(mul_le_mul_of_nonneg_left cap (by decide : (0:ℤ)≤5)).trans bound
  have incompatible (u v : Fintype (orthogonal T))
      (lo : (16*norm:ℤ)*2048<5*∑ x∈@univ (orthogonal T) u,coefficient g x.val)
      (hi : 5*(∑ x∈@univ (orthogonal T) v,coefficient g x.val)≤(16*norm:ℤ)*2048) : False := by
    cases Subsingleton.elim u v;exact (not_lt_of_ge hi) lo
  exact incompatible _ _ req cap5

end Levine.RankSeven.WeightedCore
