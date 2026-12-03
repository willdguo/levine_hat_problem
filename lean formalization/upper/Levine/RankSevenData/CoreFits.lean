import Levine.RankSevenData.CoreProfile
import Levine.RankSevenGenuineSpectrum

namespace Levine.RankSeven.CoreProfile

open Anchor CutSpace Quotient QuotientBridge GradientMask GraphicMinor SpaceCensus SpaceCensus.Packed Finset LowSigned
open scoped BigOperators Classical
open private pop_sum from Levine.RankSevenCoreScore
open private encode_sum from Levine.RankSevenGenuineSpectrum
open private sum_coordinates from Levine.RankEightFourier

def sample {m : ℕ} (p : Fin m ↪ Fin 15) (cut : ℕ) := word (fun u=>cut.testBit (p u).val)
def support {m : ℕ} (p : Fin m ↪ Fin 15) := spread p (fun _=>true)
def localCut {m : ℕ} (L : Layout) (r : Fin m→Fin 15) (y : WordCode L.count) := word (fun u=>crossing L (r u) y)
def crossings {m : ℕ} (L : Layout) (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (y : WordCode L.count) :=
  spread p (fun u=>crossing L (r u) y)
def reference {m : ℕ} (L : Layout) (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (o : WordCode m) (y : WordCode L.count) :=
  spread p (fun u=>first L (r u) (o.val.testBit u.val) y)

def loss (core sign : ℕ) (a b : Fin 16) := pop15 (core &&& simplexMask a.val &&& (sign ^^^ simplexMask b.val))

private theorem marked_bit {m : ℕ} (p : Fin m ↪ Fin 15) (f : Fin m→Bool) (cut : ℕ)
    (same : ∀ u,cut.testBit (p u).val=f u) (j : Fin 15) :
    (cut &&& support p).testBit j.val=(spread p f).testBit j.val := by
  apply Bool.eq_iff_iff.mpr
  rw [Nat.testBit_and,Bool.and_eq_true_iff,support,spread_mem,spread_mem]
  constructor
  · rintro ⟨h,⟨u,eq,_⟩⟩
    exact ⟨u,eq,(same u).symm.trans (eq ▸ h)⟩
  · rintro ⟨u,eq,h⟩
    exact ⟨eq ▸ (same u).trans h,u,eq,rfl⟩

theorem fit_of_losses {m : ℕ} (k : Fin 37) (L : Layout) (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15)
    (o : WordCode m) (g : Q→ℤ) (price : WordCode m→Fin 16→ℕ)
    (lower : ∀ (y : WordCode L.count) (a b : Fin 16),price (localCut L r y) a≤
      loss (crossings L p r y) (reference L p r o y) a b)
    (upper : ∀ (z : Q) (a : Fin 16),let c:=pack (Ambient.packed 7 k.val z)
      (pop15 (c &&& simplexMask a.val):ℤ)-2*price (sample p c) a≤g z) : Fits k L p r o g := by
  intro z y _cut same a b
  let c:=pack (Ambient.packed 7 k.val z)
  let core:=crossings L p r y
  let sign:=reference L p r o y
  have matches_ : sample p c=localCut L r y := congrArg word (funext same)
  have eql : (pop15 ((c &&& simplexMask a.val) &&& support p &&& (sign ^^^ simplexMask b.val)):ℤ)=
      loss core sign a b := by
    rw [loss,pop_sum,pop_sum]
    apply sum_congr rfl
    intro v _
    apply congrArg indicator
    change (_:ℕ).testBit (numbered.symm v).val=_
    simp only [cutBits,Nat.testBit_and]
    have eq:=marked_bit p (fun u=>crossing L (r u) y) c same (numbered.symm v)
    rw [Nat.testBit_and] at eq
    change _ = core.testBit (numbered.symm v).val at eq
    rw [←eq]
    ac_rfl
  have lb : ((price (localCut L r y) a):ℤ)≤loss core sign a b := by exact_mod_cast lower y a b
  have ub:=upper z a
  change (pop15 (c &&& simplexMask a.val):ℤ)-2*price (sample p c) a≤_ at ub
  rw [matches_] at ub
  change (pop15 (c &&& simplexMask a.val):ℤ)-2*pop15 ((c &&& simplexMask a.val) &&& support p &&& (sign ^^^ simplexMask b.val))≤_
  rw [eql]
  linarith

def cutRead (k : Fin 37) : Q→ₗ[Bit] Cube 15 := LinearMap.pi (fun v=>BitScores.form k.val v)

theorem cutRead_encode (k : Fin 37) (z : Q) : encode (cutRead k z)=pack (Ambient.packed 7 k.val z) := rfl

theorem cut_columns (k : Fin 37) (cols : Fin 11→ℕ) (hc : ∀ j,encode (cutRead k (coordinate j))=cols j) (z : Q) :
    GenuineSpectrum.applyColumns cols (encoded z)=pack (Ambient.packed 7 k.val z) := by
  let L:=cutRead k
  let terms (j : Fin 11) := z j • L (coordinate j)
  have basis : (List.ofFn terms).sum=L z := by
    rw [List.sum_ofFn,←sum_coordinates z]
    change (∑ j,z j • L (coordinate j))=L (∑ j,z j • coordinate j)
    simp only [map_sum,map_smul]
  rw [←cutRead_encode,←basis,encode_sum,List.map_ofFn]
  apply congrArg (List.foldr (· ^^^ ·) 0)
  apply congrArg List.ofFn
  funext j
  change (if (encode z).testBit j.val then cols j else 0)=encode (z j • L (coordinate j))
  rw [encode_testBit]
  rcases bit_cases (z j) with eq|eq
  · simp [eq,encode]
  · simpa [eq,L] using (hc j).symm

end Levine.RankSeven.CoreProfile
