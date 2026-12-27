import Levine.SignedStarBridge
import Levine.LocalDoublePolarLift
import Levine.PhysicalCutMaskStars
import Levine.GraphSpanSimple

/-!
For each retained edge, the two possible restricted endpoint stars have a
unique intersection at that edge. Their order gives an orientation independent
of the hat input. If the first star is adjacent to the anchor, the cut itself
determines that endpoint's bit relative to the anchor. The other signs are
free to vary, and a widened profile covers all of them on each cut.
-/
namespace Levine.FixedSpaces.CoreCut

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open GradientOrientation GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open PhysicalCutMasks LowSigned GraphCutSpan GraphCutSpan.Kernel
open GraphReduction ChartWalshPrice.Adaptive.Pivot
open private stars_actual from Levine.PhysicalCutMaskStars
open private thin_of_unique from Levine.GraphSpanSimple
open private covers option_mem from Levine.SignedStarBridge
open private bits_xor from Levine.GradientCutIndex
open private packedRange from Levine.GradientMask
open private balanced balanced_value from Levine.LowSignedUniformArithmetic
open private total_members from Levine.PhysicalCutMaskBatch
open scoped BigOperators

set_option maxHeartbeats 2000000
set_option maxRecDepth 65536

abbrev Edge := Fin 15

structure Shape where
  keep : ℕ
  words : List ℕ
  left : Edge → ℕ
  right : Edge → ℕ
  anchor : Edge
  path : Edge → Edge
  free : List Edge

def Shape.used (a : Shape) (e : Edge) := a.keep.testBit e.val

def Shape.pair (a : Shape) (e : Edge) (u v : ℕ) :=
  (u == a.left e && v == a.right e) || (v == a.left e && u == a.right e)

def Shape.check (a : Shape) : Bool :=
  a.used a.anchor && (List.finRange 15).all fun e =>
    (!a.used e && decide (e ∈ a.free)) ||
    (a.used e && a.left e != a.right e &&
      (a.left e == a.left a.anchor ||
        (a.used (a.path e) && a.pair (a.path e) (a.left e) (a.left a.anchor))) &&
      a.words.all fun u => a.words.all fun v =>
        !(u.testBit e.val && v.testBit e.val && Table.thin (u &&& v)) || a.pair e u v)

def Shape.signs (a : Shape) (c : ℕ) (e : Edge) :=
  if a.left e == a.left a.anchor then false else c.testBit (a.path e).val

variable {r k m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}
variable {a : Shape}

def contained (r k m : ℕ) (a : Shape) :=
  (starWords m (cachedField (r:=r) k)).all fun t => decide ((a.keep &&& t) ∈ a.words)

private theorem endpointPairs (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (ne : ∀ v, i v ≠ j v)
    {test : List (ChartWords r)} (sep : Fixed.separates r k m a.keep test = true)
    (inside : contained r k m a = true) (ok : a.check = true) :
    ∃ tag : Fin n → ℕ,
      (∀ e : Edge, a.used e = true → ∀ u, (tag u).testBit e.val = true ↔
        u = i (numbered e) ∨ u = j (numbered e)) ∧
      ∀ e : Edge, a.used e = true →
        a.pair e (tag (i (numbered e))) (tag (j (numbered e))) = true := by
  choose t mem read using stars_actual rep chart rank (cachedField (r:=r) k)
    (by rw [cachedField_eq]; exact field_read k)
  let tag := fun u => a.keep &&& t u
  have touch (e : Edge) (use : a.used e = true) (u : Fin n) :
      (tag u).testBit e.val = true ↔ u = i (numbered e) ∨ u = j (numbered e) := by
    have distinct := ne (numbered e)
    change a.keep.testBit e.val = true at use
    rw [show tag u = a.keep &&& t u from rfl, Nat.testBit_and, use, Bool.true_and, read]
    by_cases l : u = i (numbered e) <;> by_cases h : u = j (numbered e) <;> simp [l,h] <;> grind
  refine ⟨tag,touch,?_⟩
  intro e he
  let u := i (numbered e)
  let v := j (numbered e)
  have du : u ≠ v := ne _
  obtain ⟨small,sep⟩ := Bool.and_eq_true_iff.mp sep
  have narrow : Table.thin (tag u &&& tag v) = true := by
    apply thin_of_unique
    · intro l yes
      by_contra! h
      have miss := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (of_decide_eq_true small)
        (Nat.pow_le_pow_right (by decide : 0 < (2:ℕ)) h))
      simp [tag,Nat.testBit_and,miss] at yes
    intro p q hp hq
    simp only [tag,Nat.testBit_and,Bool.and_eq_true,read] at hp hq
    by_contra diff
    have row := List.all_eq_true.mp (List.all_eq_true.mp sep p (List.mem_finRange _))
      q (List.mem_finRange _)
    simp only [hp.1.1,hq.1.1,bne_iff_ne.mpr diff,Bool.and_self,Bool.not_true,
      Bool.false_or,List.any_eq_true,Bool.and_eq_true,bne_iff_ne] at row
    obtain ⟨x,_,hx,clash⟩ := row
    obtain ⟨X,hX⟩ := (rep x).mp hx
    have values (w : Edge)
        (hu : (decide (u=i (numbered w)) != decide (u=j (numbered w))) = true)
        (hv : (decide (v=i (numbered w)) != decide (v=j (numbered w))) = true) :
        signBits (field k x) (numbered w) = X u + X v := by
      rw [field_read,←hX]
      change X (i (numbered w)) + X (j (numbered w)) = _
      have order : (i (numbered w) = u ∧ j (numbered w) = v) ∨
          (i (numbered w) = v ∧ j (numbered w) = u) := by grind
      rcases order with ⟨l,r⟩ | ⟨l,r⟩
      · rw [l,r]
      · rw [l,r,add_comm]
    have eq := (values p hp.1.2 hp.2.2).trans (values q hq.1.2 hq.2.2).symm
    simp only [signBits,cutBits,numbered.symm_apply_apply] at eq
    cases cp : (field k x).testBit p.val <;> cases cq : (field k x).testBit q.val <;>
      simp [cp,cq] at eq clash
  have row := List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).2 e (List.mem_finRange _)
  simp only [he,Bool.not_true,Bool.false_and,Bool.false_or,Bool.and_eq_true] at row
  have good (w : Fin n) : tag w ∈ a.words := of_decide_eq_true (List.all_eq_true.mp inside _ (mem w))
  have one := List.all_eq_true.mp (List.all_eq_true.mp row.2 _ (good u)) _ (good v)
  have hu := (touch e he u).mpr (Or.inl rfl)
  have hv := (touch e he v).mpr (Or.inr rfl)
  simpa only [hu,hv,narrow,Bool.and_self,Bool.not_true,Bool.false_or] using one

private theorem offset (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (ne : ∀ v, i v ≠ j v)
    {test : List (ChartWords r)} (sep : Fixed.separates r k m a.keep test = true)
    (inside : contained r k m a = true) (ok : a.check = true) :
    ∃ (base : Fin n) (o : Edge → Bool), ∀ (x : Word n) (c : ℕ), cutBits c = active i j x →
      ∀ e ∉ a.free, ((x (i (numbered e)) ^^ o e) ^^ x base) = a.signs c e ∨ c.testBit e.val = false := by
  obtain ⟨tag,touch,pairs⟩ := endpointPairs rep chart rank ne sep inside ok
  obtain ⟨root,rows⟩ := Bool.and_eq_true_iff.mp ok
  let s (e : Edge) := i (numbered e)
  let t (e : Edge) := j (numbered e)
  have form (e : Edge) (use : a.used e = true) :
      a.left e ≠ a.right e ∧
      (a.left e = a.left a.anchor ∨ (a.used (a.path e) = true ∧
        a.pair (a.path e) (a.left e) (a.left a.anchor) = true)) := by
    have h := List.all_eq_true.mp rows e (List.mem_finRange _)
    simp only [use,Bool.not_true,Bool.false_and,Bool.false_or,Bool.and_eq_true,
      true_and,bne_iff_ne,Bool.or_eq_true,beq_iff_eq] at h
    exact h.1
  have unique (e : Edge) (use : a.used e = true) (u v : Fin n)
      (hu : (tag u).testBit e.val = true) (same : tag u = tag v) : u = v := by
    have one := (touch e use u).mp hu
    rw [same] at hu
    have two := (touch e use v).mp hu
    have q := pairs e use
    have diff := (form e use).1
    simp only [Shape.pair,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at q
    grind
  let o (e : Edge) := decide (tag (s e) ≠ a.left e)
  let p (e : Edge) := if o e then t e else s e
  have side (e : Edge) (use : a.used e = true) : tag (p e) = a.left e := by
    have h : a.pair e (tag (s e)) (tag (t e)) = true := pairs e use
    simp only [Shape.pair,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at h
    simp only [p,o,decide_eq_true_eq]
    split <;> grind
  have meet (e : Edge) (use : a.used e = true) : (tag (p e)).testBit e.val = true := by
    apply (touch e use _).mpr
    unfold p
    split
    · exact Or.inr rfl
    · exact Or.inl rfl
  refine ⟨p a.anchor,o,?_⟩
  intro x c cut e keep
  have live : a.used e = true := by
    have h := List.all_eq_true.mp rows e (List.mem_finRange _)
    simp only [decide_eq_false keep,Bool.and_false,Bool.false_or,Bool.and_eq_true] at h
    exact h.1.1.1
  have bit (d : Edge) : c.testBit d.val = (x (s d) != x (t d)) := by
    simpa only [cutBits,active,s,t,numbered.symm_apply_apply] using congrFun cut (numbered d)
  by_cases hit : c.testBit e.val = false
  · exact Or.inr hit
  left
  have first : (x (i (numbered e)) ^^ o e) = x (p e) := by
    change (x (s e) ^^ o e) = _
    rw [bit e] at hit
    unfold p
    rw [apply_ite x]
    exact (by decide : ∀ a b s : Bool, (a != b) ≠ false →
      (a ^^ s) = (if s then b else a)) _ _ _ hit
  rw [first,Shape.signs]
  rcases (form e live).2 with eq | ⟨path,okPath⟩
  · have eq' := unique e live _ _ (meet e live)
      ((side e live).trans (eq.trans (side _ root).symm))
    simp [eq,eq']
  by_cases eq : a.left e = a.left a.anchor
  · have eq' := unique e live _ _ (meet e live)
      ((side e live).trans (eq.trans (side _ root).symm))
    simp [eq,eq']
  rw [if_neg (by simpa using eq),bit]
  have route : a.pair (a.path e) (tag (s (a.path e))) (tag (t (a.path e))) = true :=
    pairs _ path
  have order : (tag (p e) = tag (s (a.path e)) ∧ tag (p a.anchor) = tag (t (a.path e))) ∨
      (tag (p e) = tag (t (a.path e)) ∧ tag (p a.anchor) = tag (s (a.path e))) := by
    rw [side e live,side _ root]
    simp only [Shape.pair,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at route okPath
    grind
  rcases order with ⟨l,r⟩ | ⟨l,r⟩
  · rw [unique e live _ _ (meet e live) l, unique _ root _ _ (meet _ root) r]
  · rw [unique e live _ _ (meet e live) l, unique _ root _ _ (meet _ root) r]
    exact (by decide : ∀ a b : Bool, (b ^^ a) = (a != b)) _ _

private theorem range_pair (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (X : Observations n) (c : ℕ) (eq : cutBits c = active i j (physicalWord n X)) :
    LocalDoubleCut.Polar.paired i j f X ≤
      2 * distanceRange c (LowSigned.bits (fun e => physicalWord n X (i (numbered e)))) := by
  let x := physicalWord n X
  let w := LowSigned.bits (fun e => x (i (numbered e)))
  obtain ⟨a,ha⟩ := represent (f x)
  obtain ⟨b,hb⟩ := represent (f (flip x))
  have get (v : Point) : signBits w v = (if x (i v) then 1 else 0) := by
    simp only [signBits,cutBits,w,bits_read,numbered.apply_symm_apply]
  have one : ∀ p q : Bool, ∀ u v : Bit,
      (indicator p-indicator q)*hatCharacter u +
      (indicator (!p)-indicator (!q))*hatCharacter v =
      2*(indicator ((p != q) && decide ((if p then (1:Bit) else 0) ≠ u)) -
        indicator ((p != q) && decide ((if p then (1:Bit) else 0) ≠ v))) := by decide
  let h := GradientDistance.ordinary (cutBits c) (signBits w)
  have bound : h a - h b ≤ distanceRange c w := by
    rw [←packedRange]
    exact sub_le_sub (le_sup' h (mem_univ a)) (inf'_le h (mem_univ b))
  refine le_trans ?_ (mul_le_mul_of_nonneg_left bound (by decide : (0:ℤ) ≤ 2))
  apply le_of_eq
  change ((∑ v, CutSpace.value i j f x v) + ∑ v, CutSpace.value i j f (flip x) v) = _
  change cutBits c = active i j x at eq
  simp only [←sum_add_distrib,h,GradientDistance.ordinary,←sum_sub_distrib,Finset.mul_sum]
  apply sum_congr rfl
  intro v _
  simp only [CutSpace.value,FiniteGame.flip,eq,active,get,ha,hb]
  exact one _ _ _ _

def shifted (a : Shape) (p : Bridge.Sheet a.free) : Planes :=
  p.profile.table.map (SpaceCensus.Packed.shift
    (code (GradientSyndrome.key (LowSigned.bits (a.signs p.profile.cut)))))

private theorem upper (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (p : Bridge.Sheet a.free) (base : Fin n) (o : Edge → Bool)
    (agree : ∀ (x : Word n) (c : ℕ), cutBits c = active i j x →
      ∀ e ∉ a.free, ((x (i (numbered e)) ^^ o e) ^^ x base) = a.signs c e ∨ c.testBit e.val = false)
    (X : Observations n) (eq : cutBits p.profile.cut = active i j (physicalWord n X)) :
    LocalDoubleCut.Polar.paired i j f X ≤
      2*(SpaceCensus.Packed.value (shifted a p)
        (code (GradientSyndrome.key (LowSigned.bits o))) : ℤ) := by
  let c := p.profile.cut
  let x := physicalWord n X
  let z := GradientSyndrome.key (LowSigned.bits o)
  let raw (e : Edge) := x (i (numbered e))
  let tweak (e : Edge) :=
    if e ∈ a.free then raw e ^^ o e ^^ x base else a.signs c e
  have good (e : Edge) (hit : c.testBit e.val = true) :
      tweak e = (raw e ^^ o e ^^ x base) := by
    by_cases free : e ∈ a.free
    · simp [tweak,free]
    rw [show tweak e = a.signs c e by simp [tweak,free]]
    exact ((agree x c eq e free).resolve_right (by simp [hit])).symm
  have options : LowSigned.bits tweak ∈ Bridge.options a.free (LowSigned.bits (a.signs c)) :=
    option_mem _ _ _ (fun e h => by simp [tweak,h])
  have same : distanceRange c (LowSigned.bits raw) =
      distanceRange c (orientation z.val ^^^ LowSigned.bits tweak) := by
    obtain ⟨t,d,phaseOK⟩ := GradientSyndrome.key_equivalent c (LowSigned.bits o)
    apply GradientColumn.same_syndrome _ _ _ t (d + if x base then 1 else 0)
    intro v hit
    obtain ⟨e,rfl⟩ := numbered.surjective v
    have actual : c.testBit e.val = true := by simpa [cutBits] using hit
    have d1 := phaseOK (numbered e) hit
    rw [bits_xor,orientation_eq,read_pack]
    change signBits (LowSigned.bits o) (numbered e) =
      CensusOrientation.bitRepresentative z (numbered e) + phase t d (numbered e) at d1
    simp only [phase,signBits,cutBits,bits_read,numbered.symm_apply_apply,good e actual] at d1 ⊢
    have xor : ∀ p q : Bool, (if p ^^ q then (1:Bit) else 0) =
        (if p then (1:Bit) else 0) + (if q then 1 else 0) := by decide
    simp only [xor,d1]
    generalize CensusOrientation.bitRepresentative z (numbered e) = a0
    generalize dot t (numbered e).val = a1
    generalize (if raw e then (1:Bit) else 0) = a2
    generalize (if x base then (1:Bit) else 0) = a3
    exact (by decide : ∀ a b c d e : Bit, c = a + (c + (a + (b + d)) + e) + (b + (d + e))) _ _ _ _ _
  refine le_trans (range_pair i j f X c eq) ?_
  apply mul_le_mul_of_nonneg_left _ (by decide)
  rw [same,shifted,value_shift]
  exact covers p.profile _ p.stable _ _ options z

def count (r m : ℕ) :=
  (List.ofFn fun x : Cells r => if m.testBit x.val then (1:ℕ) else 0).sum

def checked {a : Shape} (k m : ℕ) (bank : Cells r → Bridge.Sheet a.free) :=
  ((List.finRange (2^(r+4))).all fun x =>
     !(m.testBit x.val) || ((bank x).profile.cut == cachedField (r:=r) k x)) &&
  passes (balanced (r+4) (List.ofFn fun x : Cells r =>
    if m.testBit x.val then shifted a (bank x) else [])) (6 * count r m)

private theorem enough {bank : Cells r → Bridge.Sheet a.free}
    (ok : checked (a:=a) k m bank = true) (z : Fin 1024) :
    (∑ x : Members r m, (SpaceCensus.Packed.value (shifted a (bank x.val)) (code z) : ℤ)) ≤
      6 * (Fintype.card (Members r m) : ℤ) := by
  have price := passes_at _ _ (Bool.and_eq_true_iff.mp ok).2 z
  rw [balanced_value,List.map_ofFn,List.sum_ofFn] at price
  have size : (count r m : ℤ) = Fintype.card (Members r m) := by
    have h := total_members (r:=r) m (fun _ => (1:ℤ))
    simp only [PhysicalCutMasks.total,one_mul,sum_const,card_univ,nsmul_eq_mul,mul_one] at h
    rw [←h,count,List.sum_ofFn,Nat.cast_sum]
    apply sum_congr rfl
    intro x _
    simp [switch]
  rw [←size,←total_members (r:=r) m (fun x =>
    (SpaceCensus.Packed.value (shifted a (bank x)) (code z) : ℤ))]
  have casted := Int.ofNat_le.mpr price
  rw [Nat.cast_mul,Nat.cast_sum] at casted
  apply le_trans _ (by simpa only [Nat.cast_ofNat] using casted)
  apply sum_le_sum
  intro x _
  cases h : m.testBit x.val <;> simp [switch,h,SpaceCensus.Packed.value]

theorem safe {bank : Cells r → Bridge.Sheet a.free} {test : List (ChartWords r)}
    (sep : Fixed.separates r k m a.keep test = true) (inside : contained r k m a = true)
    (ok : a.check = true) (bill : checked (a:=a) k m bank = true) :
    Spaces.Safe r k (Fixed.gate m) := by
  intro n i j distinct _ chart rank _ b rep picked f high
  have eq : b = m := beq_iff_eq.mp picked
  subst b
  obtain ⟨base,o,agree⟩ := offset rep chart rank distinct sep inside ok
  obtain ⟨T,cuts,large⟩ := LocalDoubleCut.Polar.high_pairs rep chart rank high
  let z := GradientSyndrome.key (LowSigned.bits o)
  have each (x : Members r m) : LocalDoubleCut.Polar.paired i j f (T x.val) ≤
      2 * (SpaceCensus.Packed.value (shifted a (bank x.val)) (code z) : ℤ) := by
    apply upper i j f (bank x.val) base o agree
    have h := List.all_eq_true.mp (Bool.and_eq_true_iff.mp bill).1 x.val (List.mem_finRange _)
    have id : (bank x.val).profile.cut = cachedField (r:=r) k x.val := by
      simpa only [x.property,Bool.not_true,Bool.false_or,beq_iff_eq] using h
    rw [id,←bits_cutMap,←cuts x.val x.property]
    funext v
    simp only [QuotientBridge.bits,signBits]
    exact (by decide : ∀ q : Bool, q = decide ((if q then (1:Bit) else 0) ≠ 0)) _
  have total := Finset.sum_le_sum (s:=Finset.univ) (fun x _ => each x)
  rw [←Finset.mul_sum] at total
  have budget := enough (a:=a) bill z
  exact (not_lt_of_ge (total.trans ((mul_le_mul_of_nonneg_left budget (by decide : (0:ℤ) ≤ 2)).trans_eq
    (by ring)))) large |>.elim

end Levine.FixedSpaces.CoreCut
