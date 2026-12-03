import Levine.RankSevenData.MappedProfile

/-! Exterior edges can carry arbitrary nonnegative weights. Giving a fresh
label to an endpoint lets the physical diagram identify it with any other hat.
The observed coloring still obeys the pointwise signed bound. -/

namespace Levine.RankSeven.MappedWeighted

open Anchor CutSpace FiniteGame Quotient QuotientBridge GradientMask WeightedCuts SpaceCensus Finset
open LowSigned CoreProfile WeightedCore
open scoped BigOperators Classical
open private cut_word from Levine.RankSevenData.CoreProfile
open private field field_bits from Levine.RankSevenChartPrice

private theorem pointBound {n m : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (w : Point→ℕ)
    (L : Layout) (e : Fin L.count → Fin n) (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15)
    (o : Fin m → Bool) (placed : MappedProfile.Placed d L e p r o)
    (ref : WordCode m) (shift : Fin 16) (rev : Bool) (orient : Switch p (word o) ref shift rev)
    (g : Q→ℤ) (fits : WeightedCore.Fits w k L p r ref g)
    (x : Word n) (a b : Four) (z : Q) (cut : ℕ) (read : cut=pack (Ambient.packed 7 k.val z))
    (activeCut : cutBits cut=active d.first d.second x) :
    hitsAt w d.first d.second x a-hitsAt w d.first d.second x b≤g z := by
  let y:=word (x ∘ e)
  have observed (u : Fin m) :
      x (d.first (numbered (p u)))=first L (r u) (o u) y ∧
      active d.first d.second x (numbered (p u))=crossing L (r u) y := by
    have ends := placed u
    cases sw:o u <;> simp only [sw,Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at ends <;>
      simp only [first,crossing,color,y,bit_word,Function.comp_apply,active,ends.1,ends.2] <;>
      constructor <;> first | trivial | exact (by decide : ∀ a b : Bool,(a != b)=(b != a)) _ _
  have cutAt (u : Fin m) : cut.testBit (p u).val=crossing L (r u) y := by
    simpa only [cutBits,numbered.symm_apply_apply] using (congrFun activeCut (numbered (p u))).trans (observed u).2
  have same (v : Point) (hcut : cutBits cut v=true) (hmarked : cutBits (spread p (fun _=>true)) v=true) :
      x (d.first v)=(cutBits (spread p (fun u=>first L (r u) (ref.val.testBit u.val) y)) v ^^ member (pointOfNat shift.val) v ^^ rev) := by
    obtain ⟨u,slot,_⟩ := (spread_mem p _ _).mp hmarked
    have vEq : numbered (p u)=v := (congrArg numbered slot).trans (numbered.apply_symm_apply v)
    subst v
    have crossing_ : crossing L (r u) y=true := (cutAt u).symm.trans (by simpa only [cutBits,numbered.symm_apply_apply] using hcut)
    have dir := orient u
    rw [bit_word] at dir
    simp only [Function.comp_apply,simplex_bit] at dir
    rw [(observed u).1]
    simp only [cutBits,numbered.symm_apply_apply,spread_at]
    exact (by decide : ∀ (f s d r t c : Bool), (f != s)=true → d=(r ^^ t ^^ c) →
      (if d then s else f)=((if r then s else f) ^^ t ^^ c)) _ _ _ _ _ _ crossing_ dir
  have local_:=bound d w x a b (pointOfNat shift.val) rev cut _ _ activeCut same
  rw [read] at cutAt local_
  exact local_.trans (fits z y cutAt _ _)

theorem price {n m : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (w : Point→ℕ)
    (pos : 0<∑ t,w t)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (L : Layout) (e : Fin L.count → Fin n) (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15)
    (o : Fin m → Bool) (placed : MappedProfile.Placed d L e p r o)
    (ref : WordCode m) (shift : Fin 16) (rev : Bool) (orient : Switch p (word o) ref shift rev)
    (g : Q→ℤ) (fits : WeightedCore.Fits w k L p r ref g)
    (small : let T:=Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap d.first d.second))
      5*(∑ z:T,g z.val)≤16*(Fintype.card T:ℤ)*(∑ t,(w t:ℤ))) : VisibleCensus.priceCheck d w := by
  let S:=LinearMap.range (cutMap d.first d.second)
  let T:=Ambient.physicalSpace (r:=7) (k:=k.val) S
  let E:=Spectrum.charts d.first d.second image (Ambient.seven_rank k)
  let cap (c : Point→Bool) : ℤ := if h:field c∈S then g (E.symm ⟨field c,h⟩).val else 0
  have valid (u:S) : cap (bits u.val)=g (E.symm u).val := by
    simp only [cap,field_bits,dif_pos u.property]
    rfl
  apply price_cut d w pos cap
  · intro x a b
    let c : S:=⟨cutMap d.first d.second ((physicalWord n).symm x),LinearMap.mem_range_self _ _⟩
    let z:=E.symm c
    have eq : Ambient.packed 7 k.val z.val=c.val :=
      (Spectrum.charts_apply d.first d.second image (Ambient.seven_rank k) z).symm.trans
        (congrArg Subtype.val (E.apply_symm_apply c))
    have real : bits c.val=active d.first d.second x := by
      change bits (cutMap d.first d.second ((physicalWord n).symm x))=_
      rw [bits_cutMap,Equiv.apply_symm_apply]
    rw [←real,valid]
    apply pointBound d k w L e p r o placed ref shift rev orient g fits x a b z.val
      (pack c.val) (congrArg pack eq.symm)
    exact (cut_word c.val).trans real
  · have align (u v : Fintype S) :
        (∑ c∈@univ S u,cap (bits c.val))=(∑ c∈@univ S v,cap (bits c.val)) := by
      cases Subsingleton.elim u v;rfl
    have sum : QuotientBridge.rangeSum (cutMap d.first d.second) (fun c=>cap (bits c))=∑ z:T,g z.val := by
      rw [show QuotientBridge.rangeSum (cutMap d.first d.second) (fun c=>cap (bits c))=(∑ c:S,cap (bits c.val)) from align _ _]
      simpa only [valid] using Equiv.sum_comp E.symm.toEquiv (fun z:T=>g z.val)
    have card : (Nat.card S:ℤ)=Fintype.card T := by
      rw [Nat.card_eq_fintype_card,Fintype.card_congr E.symm.toEquiv]
    change 5*QuotientBridge.rangeSum _ _≤16*(Nat.card S:ℤ)*_
    rw [sum,card]
    exact small

theorem by_frequency {n m : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (w : Point → ℕ)
    (norm : ℕ) (positive : 0 < ∑ t, w t) (total : (∑ t, (w t : ℤ)) = norm)
    (image : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 k.val))
    (L : Layout) (e : Fin L.count → Fin n) (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15)
    (o : Fin m → Bool) (placed : MappedProfile.Placed d L e p r o)
    (ref : WordCode m) (shift : Fin 16) (rev : Bool) (orient : Switch p (word o) ref shift rev)
    (primal q : List ℕ) (offset : ℕ)
    (fits : WeightedCore.Fits w k L p r ref (fun z => (Packed.value primal (encoded z) : ℤ)))
    (law : ∀ x, FrequencyTree.score q offset x =
      coefficient (fun z => (Packed.value primal (encoded z) : ℤ)) x)
    (xs : List Code) (nd : xs.Nodup) (full : LocalPrice.Exact d k xs)
    (paid : LocalPrice.Enough q offset norm xs) : VisibleCensus.priceCheck d w := by
  apply price d k w positive image L e p r o placed ref shift rev orient _ fits
  rw [total]
  exact FrequencyTotals.mean (Frozen.physical d k) primal q offset norm law xs nd full paid

end Levine.RankSeven.MappedWeighted
