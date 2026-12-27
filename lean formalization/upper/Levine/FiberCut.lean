import Levine.GraphCoreCut

/-!
Fix a few physical cuts vanishing on a specified set of edges. Lift the cuts
to arbitrary colorings. They assign a tag to every physical hat. Indicators
of single tags are colorings too, and their cuts still vanish on those edges.

At a tag of incidence word w, choose two incident edges e and f. Their
opposite tags have words u and v. Every edge common to u and v has column
equal to the sum of the columns of e and f. This small test can rule out a
proposed word w without enumerating the original physical graph.

The resulting labels give a family of translations of the whole hat cube.
The selector can still depend on all hat bits after every translation.
-/
namespace Levine.FixedSpaces.FiberCut

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open GradientOrientation GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open PhysicalCutMasks LowSigned GraphCutSpan GraphCutSpan.Kernel
open GraphReduction ChartWalshPrice.Adaptive.Pivot
open private covers option_mem from Levine.SignedStarBridge
open private bits_xor from Levine.GradientCutIndex
open private range_pair from Levine.GraphCoreCut
open private balanced balanced_value from Levine.LowSignedUniformArithmetic
open private total_members from Levine.PhysicalCutMaskBatch
open private sum_eq from Levine.PhysicalCutMaskPrice
open scoped BigOperators

set_option maxHeartbeats 1800000
set_option maxRecDepth 65536

abbrev Edge := Fin 15
abbrev Tag := Fin 4 → Bit
abbrev Color := Fin 5
abbrev Phase := Fin 16

structure Shape where
  keep : ℕ
  tests : Fin 4 → ℕ
  words : List ℕ
  stars : List ℕ
  witness : ℕ → Edge × Edge
  label : ℕ → Color
  left : Edge → Color
  right : Edge → Color

def Shape.used (a : Shape) (e : Edge) := a.keep.testBit e.val
def Shape.col (a : Shape) (e : Edge) : Tag :=
  fun h => if (a.tests h).testBit e.val then 1 else 0

def equal (x y : Tag) :=
  (List.finRange 4).all fun h => decide (x h = y h)

private theorem equal_iff {x y : Tag} : equal x y = true ↔ x = y := by
  constructor
  · intro h
    funext k
    exact of_decide_eq_true (List.all_eq_true.mp h k (List.mem_finRange _))
  · rintro rfl
    simp [equal]

def Shape.share (a : Shape) (w u : ℕ) (c : Tag) :=
  (List.finRange 15).all fun e =>
    !(w.testBit e.val && u.testBit e.val) || equal (a.col e) c

def Shape.link (a : Shape) (w u : ℕ) (e : Edge) :=
  u.testBit e.val && a.share w u (a.col e)

def Shape.reject (a : Shape) (w : ℕ) :=
  let e := (a.witness w).1
  let f := (a.witness w).2
  w.testBit e.val && w.testBit f.val && !equal (a.col e) (a.col f) &&
    a.words.all fun u => !(a.link w u e) ||
      a.words.all fun v => !(a.link w v f) || !(a.share u v (a.col e + a.col f))

def Shape.ends (a : Shape) (e : Edge) (u v : Color) :=
  (u = a.left e ∧ v = a.right e) ∨ (v = a.left e ∧ u = a.right e)

instance (a : Shape) (e : Edge) (u v : Color) : Decidable (a.ends e u v) := by
  unfold Shape.ends
  infer_instance

def Shape.check (a : Shape) :=
  (a.words.all fun w => decide (w ∈ a.stars) || a.reject w) &&
  (List.finRange 15).all fun e => if a.used e then
    !equal (a.col e) 0 &&
    a.stars.all fun w => !w.testBit e.val ||
      a.stars.all fun u => !(a.link w u e) || decide (a.ends e (a.label w) (a.label u))
  else equal (a.col e) 0

def restricts (a : Shape) (w : ℕ) :=
  (List.finRange 15).all fun e => a.used e || !w.testBit e.val

def fits (a : Shape) (r k m : ℕ) (ix : Fin 4 → Cells r) :=
  ((List.finRange 4).all fun h =>
     m.testBit (ix h).val && cachedField k (ix h) == a.tests h) &&
  (starWords m (cachedField (r:=r) k)).all fun w => !restricts a w || decide (w ∈ a.words)

variable {r k m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}
variable {a : Shape}

private theorem geometry (ok : a.check = true) (tag : Fin n → Tag)
    (cols : ∀ e : Edge, tag (i (numbered e)) + tag (j (numbered e)) = a.col e)
    (word : Tag → ℕ) (inside : ∀ t, word t ∈ a.words)
    (hit : ∀ (t : Tag) (e : Edge), (word t).testBit e.val = true ↔
      (tag (i (numbered e)) = t ∧ tag (j (numbered e)) ≠ t) ∨
      (tag (j (numbered e)) = t ∧ tag (i (numbered e)) ≠ t)) :
    ∃ L : Fin n → Color, ∀ e : Edge,
      (a.used e = true → a.ends e (L (i (numbered e))) (L (j (numbered e)))) ∧
      (a.used e = false → L (i (numbered e)) = L (j (numbered e))) := by
  have both (t s : Tag) (ne : t ≠ s) (e : Edge)
      (h : (word t).testBit e.val = true) (g : (word s).testBit e.val = true) :
      a.col e = t + s := by
    rw [←cols e]
    have l := (hit t e).mp h
    have r := (hit s e).mp g
    have cases : (tag (i (numbered e)) = t ∧ tag (j (numbered e)) = s) ∨
        (tag (j (numbered e)) = t ∧ tag (i (numbered e)) = s) := by grind
    rcases cases with ⟨p,q⟩ | ⟨p,q⟩
    · rw [p,q]
    · rw [p,q,add_comm]
  have shares (t s : Tag) (ne : t ≠ s) : a.share (word t) (word s) (t+s) = true := by
    apply List.all_eq_true.mpr
    intro e _
    cases h : (word t).testBit e.val <;> cases g : (word s).testBit e.val <;>
      simp only [Bool.false_and,Bool.and_false,Bool.and_self,Bool.not_true,Bool.not_false,
        Bool.true_or,Bool.false_or,equal_iff]
    exact both t s ne e h g
  have next (t : Tag) (e : Edge) (h : (word t).testBit e.val = true) :
      ∃ s, a.col e = t + s ∧ a.link (word t) (word s) e = true := by
    obtain ⟨s,ne,g⟩ : ∃ s, t ≠ s ∧ (word s).testBit e.val = true := by
      rcases (hit t e).mp h with ⟨l,r⟩ | ⟨l,r⟩
      · exact ⟨_,Ne.symm r,(hit _ e).mpr (Or.inr ⟨rfl,by rw [l]; exact Ne.symm r⟩)⟩
      · exact ⟨_,Ne.symm r,(hit _ e).mpr (Or.inl ⟨rfl,by rw [l]; exact Ne.symm r⟩)⟩
    have eq := both t s ne e h g
    exact ⟨s,eq,by rw [Shape.link,g,eq,shares t s ne,Bool.and_self]⟩
  have selected (t : Tag) : word t ∈ a.stars := by
    have row := List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).1 _ (inside t)
    rcases Bool.or_eq_true_iff.mp row with got | bad
    · exact of_decide_eq_true got
    let e := (a.witness (word t)).1
    let d := (a.witness (word t)).2
    simp only [Shape.reject,Bool.and_eq_true] at bad
    obtain ⟨s,hs,linkS⟩ := next t e bad.1.1.1
    obtain ⟨u,hu,linkU⟩ := next t d bad.1.1.2
    have ne : s ≠ u := by
      intro eq
      have q : equal (a.col e) (a.col d) = true := equal_iff.mpr (by rw [hs,hu,eq])
      have miss : (!equal (a.col e) (a.col d)) = true := bad.1.2
      rw [q] at miss
      contradiction
    have sum : a.col e + a.col d = s + u := by
      rw [hs,hu]
      funext h
      exact (by decide : ∀ x y z : Bit, x+y+(x+z) = y+z) _ _ _
    have one := List.all_eq_true.mp bad.2 _ (inside s)
    change (!(a.link (word t) (word s) e) || _) = true at one
    rw [linkS,Bool.not_true,Bool.false_or] at one
    have two := List.all_eq_true.mp one _ (inside u)
    change (!(a.link (word t) (word u) d) || !(a.share (word s) (word u) (a.col e + a.col d))) = true at two
    rw [linkU,sum,shares s u ne] at two
    contradiction
  refine ⟨fun v => a.label (word (tag v)),fun e => ?_⟩
  have rule := List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).2 e (List.mem_finRange _)
  have bz : a.col e = 0 ↔ tag (i (numbered e)) = tag (j (numbered e)) := by
    rw [←cols e]
    constructor
    · intro h
      funext x
      exact (by decide : ∀ b c : Bit, b+c=0 → b=c) _ _ (congrFun h x)
    · intro h
      rw [h]
      funext x
      exact (by decide : ∀ b : Bit, b+b=0) _
  constructor
  · intro use
    simp only [use,if_true,Bool.and_eq_true] at rule
    have ne : tag (i (numbered e)) ≠ tag (j (numbered e)) := by
      intro eq
      have no := rule.1
      rw [equal_iff.mpr (bz.mpr eq)] at no
      contradiction
    let t := tag (i (numbered e))
    let s := tag (j (numbered e))
    have h := (hit t e).mpr (Or.inl ⟨rfl, Ne.symm ne⟩)
    have g := (hit s e).mpr (Or.inr ⟨rfl, ne⟩)
    have l := List.all_eq_true.mp rule.2 _ (selected t)
    rw [h,Bool.not_true,Bool.false_or] at l
    have r := List.all_eq_true.mp l _ (selected s)
    have linked : a.link (word t) (word s) e = true := by
      rw [Shape.link,g,both t s ne e h g,shares t s ne,Bool.and_self]
    rw [linked,Bool.not_true,Bool.false_or] at r
    exact of_decide_eq_true r
  · intro unused
    simp only [unused,Bool.false_eq_true,if_false,equal_iff] at rule
    exact congrArg a.label (congrArg word (bz.mp rule))

private theorem labels (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    {ix : Fin 4 → Cells r} (fit : fits a r k m ix = true) (ok : a.check = true) :
    ∃ L : Fin n → Color, ∀ e : Edge,
      (a.used e = true → a.ends e (L (i (numbered e))) (L (j (numbered e)))) ∧
      (a.used e = false → L (i (numbered e)) = L (j (numbered e))) := by
  classical
  have test (h : Fin 4) : ∃ X, cutMap i j X = signBits (a.tests h) := by
    have row := List.all_eq_true.mp (Bool.and_eq_true_iff.mp fit).1 h (List.mem_finRange _)
    obtain ⟨inside,eq⟩ := Bool.and_eq_true_iff.mp row
    rw [←beq_iff_eq.mp eq,cachedField_eq,field_read]
    exact (rep (ix h)).mp inside
  choose X hx using test
  let tag : Fin n → Tag := fun v h => X h v
  have cols (e : Edge) : tag (i (numbered e)) + tag (j (numbered e)) = a.col e := by
    funext h
    have hh := congrFun (hx h) (numbered e)
    simp only [signBits,cutBits,numbered.symm_apply_apply] at hh
    exact hh
  have same (e : Edge) (unused : a.used e = false) :
      tag (i (numbered e)) = tag (j (numbered e)) := by
    have rule := List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).2 e (List.mem_finRange _)
    simp only [unused,Bool.false_eq_true,if_false,equal_iff] at rule
    funext x
    exact (by decide : ∀ b c : Bit, b+c=0 → b=c) _ _ (congrFun ((cols e).trans rule) x)
  have indicator (t : Tag) : ∃ w ∈ a.words, ∀ e : Edge, w.testBit e.val = true ↔
      (tag (i (numbered e)) = t ∧ tag (j (numbered e)) ≠ t) ∨
      (tag (j (numbered e)) = t ∧ tag (i (numbered e)) ≠ t) := by
    let Y : Observations n := fun v => if tag v = t then 1 else 0
    let q : LinearMap.range (cutMap i j) := ⟨cutMap i j Y,LinearMap.mem_range_self _ _⟩
    let b := cuts rep chart rank
    let x := b.symm q
    let w := cachedField k x.val
    have eq : signBits w = cutMap i j Y := by
      unfold w
      rw [cachedField_eq,field_read]
      exact congrArg Subtype.val (b.apply_symm_apply q)
    have read (e : Edge) : w.testBit e.val = true ↔
        (tag (i (numbered e)) = t ∧ tag (j (numbered e)) ≠ t) ∨
        (tag (j (numbered e)) = t ∧ tag (i (numbered e)) ≠ t) := by
      have h := congrFun eq (numbered e)
      change signBits w (numbered e) = Y (i (numbered e)) + Y (j (numbered e)) at h
      simp only [signBits,cutBits,numbered.symm_apply_apply,Y] at h
      generalize w.testBit e.val = z at h ⊢
      by_cases l : tag (i (numbered e)) = t <;> by_cases r : tag (j (numbered e)) = t <;>
        cases z <;> simp [l,r] at h ⊢
    have vanishes : restricts a w = true := by
      apply List.all_eq_true.mpr
      intro e _
      cases u : a.used e with
      | true => rfl
      | false =>
        have neg : w.testBit e.val ≠ true := by
          intro hit
          have clash := (read e).mp hit
          rw [same e u] at clash
          rcases clash with ⟨eq,ne⟩ | ⟨eq,ne⟩ <;> exact ne eq
        simp [neg]
    have listed : w ∈ starWords m (cachedField (r:=r) k) :=
      List.mem_map.mpr ⟨x.val,List.mem_filter.mpr ⟨List.mem_finRange _,x.property⟩,rfl⟩
    have good := List.all_eq_true.mp (Bool.and_eq_true_iff.mp fit).2 w listed
    rw [vanishes,Bool.not_true,Bool.false_or] at good
    exact ⟨w,of_decide_eq_true good,read⟩
  choose word inside hit using indicator
  exact geometry ok tag cols word inside hit

open LocalDoubleCut.Polar RankSeven.Ambient

private def block (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (D : Phase → Observations n) (X : Observations n) :=
  ∑ y, paired i j f (X + D y)

private theorem high_translates (D : Phase → Observations n) (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (high : GraphRelabel.High i j f) :
    ∃ T : Cells r → Observations n,
      (∀ x, m.testBit x.val = true → signBits (cachedField k x) = cutMap i j (T x)) ∧
      192*(Fintype.card (Members r m) : ℤ) < ∑ x : Members r m, block i j f D (T x.val) := by
  classical
  let F := cutMap i j
  have choose (c : Point → Bit) : ∃ X,
      ∀ Y, F Y = c → F X = c ∧ block i j f D Y ≤ block i j f D X := by
    by_cases h : c ∈ LinearMap.range F
    · obtain ⟨Y,hy⟩ := h
      let s := univ.filter (fun X => F X = c)
      have inside (Z : Observations n) : Z ∈ s ↔ F Z = c := by simp [s]
      obtain ⟨X,hx,top⟩ := exists_mem_eq_sup' (show s.Nonempty from ⟨Y,(inside Y).mpr hy⟩)
        (block i j f D)
      exact ⟨X,fun Z hz => ⟨(inside X).mp hx, (Finset.le_sup' _ ((inside Z).mpr hz)).trans_eq top⟩⟩
    · exact ⟨0,fun Y hy => (h ⟨Y,hy⟩).elim⟩
  choose B hB using choose
  let g := fun c => block i j f D (B c)
  refine ⟨fun x => B (packed r k (GraphicMinor.Codes.vector x)), ?_, ?_⟩
  · intro x hx
    rw [cachedField_eq,field_read]
    obtain ⟨Y,hy⟩ := (cuts rep chart rank ⟨x,hx⟩).property
    exact (hB _ Y hy).1.symm
  have law := uniform_image_sum F g
  have comp := sum_le_sum (s:=univ) (fun X _ => (hB (F X) X rfl).2)
  change (∑ X, block i j f D X) ≤ ∑ X, g (F X) at comp
  rw [law] at comp
  let score := fun x => ∑ v, CutSpace.value i j f x v
  have count : (∑ X, paired i j f X) = (∑ x, score x) + (∑ x, score x) := by
    change (∑ X, (score (physicalWord n X) + score (flip (physicalWord n X)))) = _
    rw [sum_add_distrib, Equiv.sum_comp (physicalWord n) score,
      Equiv.sum_comp (physicalWord n) (fun x => score (flip x)), sum_flip score]
  have scaled : (∑ X, block i j f D X) = 16 * ∑ X, paired i j f X := by
    unfold block
    rw [sum_comm]
    have each (y : Phase) : (∑ X, paired i j f (X + D y)) = ∑ X, paired i j f X :=
      Equiv.sum_comp (Equiv.addRight (D y)) _
    simp only [each,sum_const,card_univ,nsmul_eq_mul,Fintype.card_fin,Phase,Nat.cast_ofNat]
  rw [scaled,count] at comp
  have large : 6*(wordCount n : ℤ) < ∑ x, score x := FullCutCharts.high_total high
  have sizes := uniform_image_sum F (fun _ => (1 : ℤ))
  simp only [QuotientBridge.rangeSum,sum_const,card_univ,nsmul_eq_mul,mul_one,
    ←Nat.card_eq_fintype_card] at sizes
  have card : (wordCount n : ℤ) = (Nat.card (LinearMap.ker F) : ℤ)*Nat.card (LinearMap.range F) := by
    simpa only [Nat.card_eq_fintype_card,observation_count] using sizes
  have hk : (0 : ℤ) < Nat.card (LinearMap.ker F) := by
    rw [Nat.card_eq_fintype_card]
    exact_mod_cast Fintype.card_pos (α:=LinearMap.ker F)
  have screen : 192*(Nat.card (LinearMap.range F) : ℤ) < QuotientBridge.rangeSum F g := by
    rw [card] at large
    apply (mul_lt_mul_iff_right₀ hk).mp
    linarith only [large,comp]
  unfold F at screen
  rw [←sum_eq rep chart rank,←Nat.card_congr (cuts rep chart rank),Nat.card_eq_fintype_card] at screen
  exact screen

def Shape.delta (a : Shape) (y : Phase) :=
  LowSigned.bits (fun e : Edge =>
    a.used e && (y.val.testBit (a.left e).val ^^ y.val.testBit (a.right e).val))

def move (L : Fin n → Color) (y : Phase) : Observations n :=
  fun u => if y.val.testBit (L u).val then 1 else 0

private theorem reads (L : Fin n → Color) (y : Phase) (X : Observations n) (u : Fin n) :
    physicalWord n (X + move L y) u = (physicalWord n X u ^^ y.val.testBit (L u).val) :=
  (by decide : ∀ b : Bit, ∀ v : Bool, bitToHat (b + if v then 1 else 0) = (bitToHat b ^^ v)) _ _

private def join (x y : Phase) : Phase :=
  ⟨x.val ^^^ y.val, Nat.xor_lt_two_pow (n:=4) x.isLt y.isLt⟩

private theorem invol (x : Phase) : Function.Involutive (join x) := by
  intro y
  apply Fin.ext
  change x.val ^^^ (x.val ^^^ y.val) = y.val
  rw [←Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]

private theorem recenter (L : Fin n → Color) (X : Observations n) (s : Phase) :
    block i j f (move L) X = block i j f (move L) (X + move L s) := by
  let swap := Equiv.ofBijective (join s) (invol s).bijective
  unfold block
  rw [←Equiv.sum_comp swap (fun y => paired i j f (X + move L y))]
  apply sum_congr rfl
  intro y _
  have plus : move L (swap y) = move L s + move L y := by
    funext u
    change (if (s.val ^^^ y.val).testBit (L u).val then (1 : Bit) else 0) = _
    rw [Nat.testBit_xor]
    exact (by decide : ∀ b c : Bool,
      (if b ^^ c then (1 : Bit) else 0) = (if b then 1 else 0) + (if c then 1 else 0)) _ _
  rw [plus,add_assoc]

def Aligned (a : Shape) (i j : Point → Fin n) (L : Fin n → Color) :=
  ∀ e : Edge, (a.used e = true → a.ends e (L (i (numbered e))) (L (j (numbered e)))) ∧
    (a.used e = false → L (i (numbered e)) = L (j (numbered e)))

private theorem changed {L : Fin n → Color} (aligned : Aligned a i j L)
    (X : Observations n) (y : Phase) (c : ℕ)
    (eq : cutBits c = active i j (physicalWord n X)) :
    cutBits (c ^^^ a.delta y) = active i j (physicalWord n (X + move L y)) := by
  funext v
  obtain ⟨e,rfl⟩ := numbered.surjective v
  have hit := congrFun eq (numbered e)
  simp only [cutBits,numbered.symm_apply_apply,active] at hit
  simp only [cutBits,Nat.testBit_xor,Shape.delta,bits_read,numbered.symm_apply_apply,hit,active,reads]
  have flip : ∀ b c d g : Bool, ((b != c) ^^ (d ^^ g)) = ((b ^^ d) != (c ^^ g)) := by decide
  cases use : a.used e with
  | false =>
    rw [(aligned e).2 use,Bool.false_and]
    exact (by decide : ∀ b c d : Bool, ((b != c) ^^ false) = ((b ^^ d) != (c ^^ d))) _ _ _
  | true =>
    rw [Bool.true_and]
    rcases (aligned e).1 use with ⟨l,r⟩ | ⟨l,r⟩
    · rw [l,r,flip]
    · rw [l,r,Bool.xor_comm (y.val.testBit (a.left e).val),flip]

structure Packet where
  origin : ℕ
  free : List Edge
  first : Edge
  second : Edge
  bank : Phase → Bridge.Sheet free
  bill : ℕ

def Packet.side (p : Packet) (a : Shape) (u v : Color) (e : Edge) :=
  if a.used e then a.left e else if e = p.first then u else v

def Packet.shifted (p : Packet) (a : Shape) (u v : Color) (y : Phase) : Planes :=
  (p.bank y).profile.table.map (SpaceCensus.Packed.shift
    (code (GradientSyndrome.key (LowSigned.bits (fun e => y.val.testBit (p.side a u v e).val)))))

def Packet.options (p : Packet) (e : Edge) : List Color :=
  if e ∈ p.free then [0] else List.finRange 5

def Packet.choice (p : Packet) (e : Edge) (u : Color) : Color :=
  if e ∈ p.free then 0 else u

private theorem offered (p : Packet) (e : Edge) (u : Color) :
    p.choice e u ∈ p.options e := by
  by_cases h : e ∈ p.free <;> simp [Packet.choice,Packet.options,h]

def Packet.check (p : Packet) (a : Shape) :=
  ((List.finRange 15).all fun e =>
    a.used e || decide (e ∈ p.free) || e == p.first || e == p.second) &&
  ((List.finRange 16).all fun y => (p.bank y).profile.cut == (p.origin ^^^ a.delta y)) &&
  (p.options p.first).all fun u => (p.options p.second).all fun v =>
    passes (balanced 4 (List.ofFn (p.shifted a u v))) p.bill

private theorem entry (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (p : Packet) (a : Shape) (u v : Color) (y : Phase) (o : Edge → Bool)
    (X : Observations n)
    (eq : cutBits (p.bank y).profile.cut = active i j (physicalWord n X))
    (agree : ∀ e ∉ p.free, (p.bank y).profile.cut.testBit e.val = true →
      (physicalWord n X (i (numbered e)) ^^ o e) = y.val.testBit (p.side a u v e).val) :
    paired i j f X ≤ 2 * (SpaceCensus.Packed.value (p.shifted a u v y)
        (code (GradientSyndrome.key (LowSigned.bits o))) : ℤ) := by
  let c := (p.bank y).profile.cut
  let z := GradientSyndrome.key (LowSigned.bits o)
  let raw (e : Edge) := physicalWord n X (i (numbered e))
  let signs (e : Edge) := y.val.testBit (p.side a u v e).val
  let tweak (e : Edge) := if e ∈ p.free then raw e ^^ o e else signs e
  have good (e : Edge) (hit : c.testBit e.val = true) : tweak e = (raw e ^^ o e) := by
    by_cases free : e ∈ p.free
    · simp [tweak,free]
    rw [show tweak e = signs e by simp [tweak,free]]
    exact (agree e free hit).symm
  have options : LowSigned.bits tweak ∈ Bridge.options p.free (LowSigned.bits signs) :=
    option_mem _ _ _ (fun e h => by simp [tweak,h])
  have same : distanceRange c (LowSigned.bits raw) =
      distanceRange c (orientation z.val ^^^ LowSigned.bits tweak) := by
    obtain ⟨t,d,phaseOK⟩ := GradientSyndrome.key_equivalent c (LowSigned.bits o)
    apply GradientColumn.same_syndrome _ _ _ t d
    intro w hit
    obtain ⟨e,rfl⟩ := numbered.surjective w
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
    exact (by decide : ∀ a b c d : Bit, c = a + (c + (a + (b + d))) + (b + d)) _ _ _ _
  refine le_trans (range_pair i j f X c eq) ?_
  apply mul_le_mul_of_nonneg_left _ (by decide)
  rw [same,Packet.shifted,value_shift]
  exact covers (p.bank y).profile _ (p.bank y).stable _ _ options z

private theorem packet_upper {L : Fin n → Color} (aligned : Aligned a i j L)
    (p : Packet) (ok : p.check a = true) (X : Observations n)
    (eq : cutBits p.origin = active i j (physicalWord n X)) :
    block i j f (move L) X ≤ 2 * (p.bill : ℤ) := by
  let S (e : Edge) := i (numbered e)
  let T (e : Edge) := j (numbered e)
  let u := p.choice p.first (L (S p.first))
  let v := p.choice p.second (L (S p.second))
  let rev (e : Edge) := a.used e && decide (L (S e) ≠ a.left e)
  let endpt (e : Edge) := if rev e then T e else S e
  let o (e : Edge) := physicalWord n X (endpt e) ^^ rev e
  let z := GradientSyndrome.key (LowSigned.bits o)
  obtain ⟨head,prices⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨allEdges,allCuts⟩ := Bool.and_eq_true_iff.mp head
  have side (e : Edge) (h : e ∉ p.free) : L (endpt e) = p.side a u v e := by
    cases use : a.used e with
    | false =>
      have which := List.all_eq_true.mp allEdges e (List.mem_finRange _)
      simp only [use,decide_eq_false h,Bool.false_or,Bool.or_eq_true,beq_iff_eq] at which
      simp only [endpt,rev,use,Bool.false_and,Bool.false_eq_true,if_false,Packet.side]
      by_cases q : e = p.first
      · subst e
        simp [u,Packet.choice,h]
      have r : e = p.second := which.resolve_left q
      subst e
      simp [q,v,Packet.choice,h]
    | true =>
      have order : (L (S e) = a.left e ∧ L (T e) = a.right e) ∨
          (L (T e) = a.left e ∧ L (S e) = a.right e) := (aligned e).1 use
      simp only [endpt,rev,use,Bool.true_and,decide_eq_true_eq,Packet.side,if_true]
      split <;> grind
  have each (y : Phase) : paired i j f (X + move L y) ≤
      2 * (SpaceCensus.Packed.value (p.shifted a u v y) (code z) : ℤ) := by
    have cut : cutBits (p.bank y).profile.cut = active i j (physicalWord n (X + move L y)) := by
      rw [beq_iff_eq.mp (List.all_eq_true.mp allCuts y (List.mem_finRange _))]
      exact changed aligned X y _ eq
    apply entry i j f p a u v y o _ cut
    intro e keep hit
    have bit : (physicalWord n (X + move L y) (S e) != physicalWord n (X + move L y) (T e)) = true := by
      simpa only [cutBits,active,numbered.symm_apply_apply,S,T,hit] using (congrFun cut (numbered e)).symm
    have first : (physicalWord n (X + move L y) (S e) ^^ rev e) =
        physicalWord n (X + move L y) (endpt e) := by
      unfold endpt
      rw [apply_ite (physicalWord n _)]
      exact (by decide : ∀ b c r : Bool, (b != c) = true →
        (b ^^ r) = (if r then c else b)) _ _ _ bit
    have second := reads L y X (endpt e)
    rw [side e keep] at second
    change (physicalWord n (X + move L y) (S e) ^^ (physicalWord n X (endpt e) ^^ rev e)) = _
    rw [Bool.xor_comm (physicalWord n X (endpt e)),←Bool.xor_assoc,first,second]
    exact (by decide : ∀ b c : Bool, ((b ^^ c) ^^ b) = c) _ _
  have bill := passes_at _ _ (List.all_eq_true.mp
      (List.all_eq_true.mp prices u (offered p p.first _)) v (offered p p.second _)) z
  rw [balanced_value,List.map_ofFn,List.sum_ofFn] at bill
  have costs := Finset.sum_le_sum (s:=univ) fun y _ => each y
  rw [←Finset.mul_sum,←Nat.cast_sum] at costs
  exact costs.trans (mul_le_mul_of_nonneg_left (Int.ofNat_le.mpr bill) (by decide))

structure Ticket (a : Shape) where
  packet : Packet
  good : packet.check a = true

def checked (k m : ℕ) (which : Cells r → Ticket a) (offset : Cells r → Phase) :=
  ((List.finRange (2^(r+4))).all fun x =>
    !m.testBit x.val || ((which x).packet.origin ^^^ a.delta (offset x)) == cachedField k x) &&
  decide ((List.ofFn fun x : Cells r => if m.testBit x.val then (which x).packet.bill else 0).sum ≤
    96 * CoreCut.count r m)

private theorem budget {which : Cells r → Ticket a} {offset : Cells r → Phase}
    (check : checked k m which offset = true) :
    (∑ x : Members r m, ((which x.val).packet.bill : ℤ)) ≤ 96 * (Fintype.card (Members r m) : ℤ) := by
  have size : (CoreCut.count r m : ℤ) = Fintype.card (Members r m) := by
    have h := total_members (r:=r) m (fun _ => (1:ℤ))
    simp only [PhysicalCutMasks.total,one_mul,sum_const,card_univ,nsmul_eq_mul,mul_one] at h
    rw [←h,CoreCut.count,List.sum_ofFn,Nat.cast_sum]
    apply sum_congr rfl
    intro x _
    simp [switch]
  rw [←size,←total_members (r:=r) m (fun x => ((which x).packet.bill : ℤ))]
  have bill := of_decide_eq_true (Bool.and_eq_true_iff.mp check).2
  rw [List.sum_ofFn] at bill
  have casted := Int.ofNat_le.mpr bill
  rw [Nat.cast_mul,Nat.cast_sum] at casted
  apply le_trans _ (by simpa only [Nat.cast_ofNat] using casted)
  apply sum_le_sum
  intro x _
  cases h : m.testBit x.val <;> simp [switch,h]

theorem safe {which : Cells r → Ticket a} {offset : Cells r → Phase}
    {ix : Fin 4 → Cells r} (fit : fits a r k m ix = true)
    (ok : a.check = true) (check : checked k m which offset = true) :
    Spaces.Safe r k (Fixed.gate m) := by
  intro n i j _ _ chart rank _ b rep picked f high
  have eq : b = m := beq_iff_eq.mp picked
  subst b
  obtain ⟨L,aligned⟩ := labels rep chart rank fit ok
  obtain ⟨T,cuts,large⟩ := high_translates (move L) rep chart rank high
  have each (x : Members r m) :
      block i j f (move L) (T x.val) ≤ 2 * ((which x.val).packet.bill : ℤ) := by
    let p := (which x.val).packet
    let y := offset x.val
    have h := List.all_eq_true.mp (Bool.and_eq_true_iff.mp check).1 x.val (List.mem_finRange _)
    have read : (p.origin ^^^ a.delta y) = cachedField k x.val := by
      simpa only [x.property,Bool.not_true,Bool.false_or,beq_iff_eq] using h
    have activeX : cutBits (p.origin ^^^ a.delta y) = active i j (physicalWord n (T x.val)) := by
      rw [read,←bits_cutMap,←cuts x.val x.property]
      funext v
      simp only [QuotientBridge.bits,signBits]
      exact (by decide : ∀ q : Bool, q = decide ((if q then (1:Bit) else 0) ≠ 0)) _
    have shifted := changed (a:=a) (L:=L) aligned (T x.val) y _ activeX
    rw [Nat.xor_assoc,Nat.xor_self,Nat.xor_zero] at shifted
    rw [recenter L _ y]
    exact packet_upper (a:=a) (L:=L) aligned p (which x.val).good _ shifted
  have total := Finset.sum_le_sum (s:=univ) (fun x _ => each x)
  rw [←Finset.mul_sum] at total
  have bill := budget check
  exact (not_lt_of_ge (total.trans ((mul_le_mul_of_nonneg_left bill (by decide : (0:ℤ) ≤ 2)).trans_eq
    (by ring)))) large |>.elim

end Levine.FixedSpaces.FiberCut
