import Levine.RankSevenData.LocalPrice
import Levine.RankSevenData.CoreProfile

/-! A newly marked edge can be assigned a fresh label for its unmarked
endpoint. Different labels may name the same physical hat. The signed
upper bound uses only the resulting vertex colors and therefore holds for
every such map of labeled vertices into the diagram. -/

namespace Levine.RankSeven.MappedProfile

open Anchor CutSpace FiniteGame Quotient QuotientBridge GradientMask WeightedCuts SpaceCensus Finset LowSigned CoreProfile
open scoped BigOperators Classical
open private cut_word from Levine.RankSevenData.CoreProfile

def Placed {n m : ℕ} (d : Levine.Catalogue.Diagram n) (L : Layout) (e : Fin L.count → Fin n)
    (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (o : Fin m → Bool) :=
  ∀ u : Fin m,
    let a:=e (L.hat L.first (r u))
    let b:=e (L.hat L.second (r u))
    (d.first (numbered (p u)),d.second (numbered (p u)))=if o u then (b,a) else (a,b)

theorem price {n m : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (L : Layout) (e : Fin L.count → Fin n) (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (o : Fin m→Bool)
    (placed : Placed d L e p r o)
    (ref : WordCode m) (shift : Fin 16) (rev : Bool) (orient : Switch p (word o) ref shift rev)
    (g : Q→ℤ) (fits : Fits k L p r ref g)
    (small : let T:=Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap d.first d.second))
      (∑ z:T,g z.val)≤6*(Fintype.card T:ℤ)) : VisibleCensus.priceCheck d (fun _=>1) := by
  let U:=Function.invFun (Ambient.packed 7 k.val)
  have back (z : Q) : U (Ambient.packed 7 k.val z)=z :=
    Function.leftInverse_invFun (Ambient.packed_injective (Ambient.seven_rank k)) z
  apply CoreScore.price d k image (fun c=>g (U c)) _ (by simpa only [back] using small)
  intro x a b
  let c:=cutMap d.first d.second ((physicalWord n).symm x)
  have seen : coordinates c∈decode (Archive.basis 7 k.val) := image ▸ LinearMap.mem_range_self _ _
  obtain ⟨z,hz⟩ := (Ambient.packed_range c).mpr seen
  change _≤8*g (U c)
  rw [←hz,back]
  let cut:=pack (Ambient.packed 7 k.val z)
  have activeCut : cutBits cut=active d.first d.second x := by
    change cutBits (pack _)=_
    rw [cut_word,hz]
    simp only [c,bits_cutMap,Equiv.apply_symm_apply]
  let y:=word (x ∘ e)
  have observed (u : Fin m) :
      x (d.first (numbered (p u)))=first L (r u) (o u) y ∧
      active d.first d.second x (numbered (p u))=crossing L (r u) y := by
    have ends:=placed u
    cases sw:o u <;> simp only [sw,Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at ends <;>
      simp only [first,crossing,color,y,bit_word,Function.comp_apply,active,ends.1,ends.2] <;>
      constructor <;> first | trivial | exact (by decide : ∀ a b : Bool,(a != b)=(b != a)) _ _
  have cutAt (u : Fin m) : cut.testBit (p u).val=crossing L (r u) y := by
    simpa only [cutBits,numbered.symm_apply_apply] using (congrFun activeCut (numbered (p u))).trans (observed u).2
  let marked:=spread p (fun _=>true)
  let sign:=spread p (fun u=>first L (r u) (ref.val.testBit u.val) y)
  have same (v : Point) (hcut : cutBits cut v=true) (hmarked : cutBits marked v=true) :
      x (d.first v)=(cutBits sign v ^^ member (pointOfNat shift.val) v ^^ rev) := by
    obtain ⟨u,slot,_⟩ := (spread_mem p _ _).mp hmarked
    have vEq : numbered (p u)=v := (congrArg numbered slot).trans (numbered.apply_symm_apply v)
    subst v
    have crossing_ : crossing L (r u) y=true := (cutAt u).symm.trans (by simpa only [cutBits,numbered.symm_apply_apply] using hcut)
    have dir := orient u
    rw [bit_word] at dir
    simp only [simplex_bit] at dir
    rw [(observed u).1]
    simp only [cutBits,numbered.symm_apply_apply,sign,spread_at]
    exact (by decide : ∀ (f s d r t c : Bool), (f != s)=true → d=(r ^^ t ^^ c) →
      (if d then s else f)=((if r then s else f) ^^ t ^^ c)) _ _ _ _ _ _ crossing_ dir
  have local_ := CoreScore.switched_bound d x a b (pointOfNat shift.val) rev cut marked sign activeCut same
  exact local_.trans (mul_le_mul_of_nonneg_left (fits z y cutAt _ _) (by decide))

theorem by_frequency {n m : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (L : Layout) (e : Fin L.count → Fin n) (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (o : Fin m→Bool)
    (placed : Placed d L e p r o) (ref : WordCode m) (shift : Fin 16) (rev : Bool)
    (orient : Switch p (word o) ref shift rev) (primal q : List ℕ) (offset : ℕ)
    (fits : Fits k L p r ref (fun z=>(SpaceCensus.Packed.value primal (encoded z):ℤ)))
    (law : ∀ x,FrequencyTree.score q offset x=
      Quotient.coefficient (fun z=>(SpaceCensus.Packed.value primal (encoded z):ℤ)) x)
    (xs : List Code) (nd : xs.Nodup) (full : LocalPrice.Exact d k xs)
    (paid : (xs.map (fun u=>(SpaceCensus.Packed.value q u:ℤ)-offset)).sum≤12288) :
    VisibleCensus.priceCheck d (fun _=>1) :=
  price d k image L e p r o placed ref shift rev orient _ fits
    (FrequencyTotals.unweighted _ primal q offset law xs nd full paid)

end Levine.RankSeven.MappedProfile
