import Levine.RankSevenData.CoreSwitch
import Levine.RankSevenData.CoreLayouts

/-! A marked graph can be read in any of its certified vertex and orientation
coordinates. Its observed vertex colors determine the crossing mask and a
reference first color on every marked crossing. -/

namespace Levine.RankSeven.CoreProfile

open Anchor CutSpace FiniteGame Quotient QuotientBridge GradientMask WeightedCuts SpaceCensus Finset LowSigned
open scoped BigOperators Classical

abbrev WordCode (d : ℕ) := Fin (2^d)

def word {d : ℕ} (y : Fin d→Bool) : WordCode d :=
  ⟨LowSigned.bits y % 2^d,Nat.mod_lt _ (by positivity)⟩

theorem bit_word {d : ℕ} (y : Fin d→Bool) (i : Fin d) : (word y).val.testBit i.val=y i := by
  simp only [word,Nat.testBit_mod_two_pow,decide_eq_true i.isLt,Bool.true_and,CoreScore.word_bits]

def spread {m : ℕ} (p : Fin m ↪ Fin 15) (f : Fin m→Bool) := LowSigned.bits (fun j : Fin 15=>
  (List.finRange m).any (fun u=>(p u==j) && f u))

theorem spread_mem {m : ℕ} (p : Fin m ↪ Fin 15) (f : Fin m→Bool) (j : Fin 15) :
    (spread p f).testBit j.val=true ↔ ∃ u,p u=j ∧ f u=true := by
  simp [spread,CoreScore.word_bits,List.any_eq_true]

theorem spread_at {m : ℕ} (p : Fin m ↪ Fin 15) (f : Fin m→Bool) (u : Fin m) :
    (spread p f).testBit (p u).val=f u := by
  apply Bool.eq_iff_iff.mpr
  rw [spread_mem]
  constructor
  · rintro ⟨v,eq,h⟩;simpa [p.injective eq] using h
  · exact fun h=>⟨u,rfl,h⟩

def color (L : Layout) (cols : ℕ) (u : Fin 15) (y : WordCode L.count) :=
  y.val.testBit (L.hat cols u).val

def crossing (L : Layout) (u : Fin 15) (y : WordCode L.count) :=
  color L L.first u y != color L L.second u y

def first (L : Layout) (u : Fin 15) (flip : Bool) (y : WordCode L.count) :=
  if flip then color L L.second u y else color L L.first u y

def Switch {m : ℕ} (p : Fin m ↪ Fin 15) (obs ref : WordCode m) (shift : Fin 16) (rev : Bool) :=
  ∀ u : Fin m,obs.val.testBit u.val=(ref.val.testBit u.val ^^ (simplexMask shift.val).testBit (p u).val ^^ rev)

instance {m : ℕ} (p : Fin m ↪ Fin 15) (obs ref : WordCode m) (shift : Fin 16) (rev : Bool) :
    Decidable (Switch p obs ref shift rev) := by unfold Switch;infer_instance

private theorem cut_word (z : Point→Bit) : cutBits (pack z)=QuotientBridge.bits z := by
  funext v
  change (encode (fun j=>z (numbered j))).testBit (numbered.symm v).val=_
  rw [encode_testBit,numbered.apply_symm_apply];rfl

def Fits {m : ℕ} (k : Fin 37) (L : Layout) (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15)
    (ref : WordCode m) (g : Q→ℤ) :=
  ∀ (z : Q) (y : WordCode L.count),
    let cut:=pack (Ambient.packed 7 k.val z)
    (∀ u : Fin m,cut.testBit (p u).val=crossing L (r u) y) →
    ∀ a b : Fin 16,CoreScore.signedTerm cut (spread p (fun _=>true))
      (spread p (fun u=>first L (r u) (ref.val.testBit u.val) y)) a b ≤ g z

theorem price {n m : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (L : Layout) (loc : Fin 15→Point) (e : Fin L.count ↪ Fin n) (o : Fin 15→Bool)
    (matches_ : Cores.Matches L loc d.first d.second e o)
    (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15) (positions : ∀ u,loc (r u)=numbered (p u))
    (ref : WordCode m) (shift : Fin 16) (rev : Bool) (orient : Switch p (word (o ∘ r)) ref shift rev)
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
      x (d.first (numbered (p u)))=first L (r u) (o (r u)) y ∧
      active d.first d.second x (numbered (p u))=crossing L (r u) y := by
    have ends := matches_ (r u)
    rw [positions] at ends
    cases sw:o (r u) <;> simp only [sw,Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at ends <;>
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
    simp only [Function.comp_apply,simplex_bit] at dir
    rw [(observed u).1]
    simp only [cutBits,numbered.symm_apply_apply,sign,spread_at]
    exact (by decide : ∀ (f s d r t c : Bool), (f != s)=true → d=(r ^^ t ^^ c) →
      (if d then s else f)=((if r then s else f) ^^ t ^^ c)) _ _ _ _ _ _ crossing_ dir
  have local_ := CoreScore.switched_bound d x a b (pointOfNat shift.val) rev cut marked sign activeCut same
  exact local_.trans (mul_le_mul_of_nonneg_left (fits z y cutAt _ _) (by decide))

end Levine.RankSeven.CoreProfile
