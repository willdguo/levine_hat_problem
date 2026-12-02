import Levine.SevenProductPrice

/-! The exceptional catalogue signature, its canonical scores, and the
physical realization of two charts on a common set of observed hats. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset GraphRelabel QuotientBridge
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

def signature : Terminal.Signature := ⟨0,[26214,22713,8385,266,20,5376,2560]⟩

structure Chart {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) where
  change : GraphRelabel.Change
  hats : Fin 7 ↪ Fin n
  placed : let i := OrderedChart.head hn g (extend T y)
           let j := OrderedChart.tail hn g (extend T y)
           SevenPhysical.Realizes hats (change.head i j) (change.head j i)

theorem chart_of_occurs {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (o : OccursOnChart hn g T y signature) : Nonempty (Chart hn g T y) := by
  obtain ⟨c,f,hinj,edge⟩ := o
  have small (i : Fin 7) : i.val ∈ {k | k < signature.stars.length} := i.isLt
  let e : Fin 7 ↪ Fin n := ⟨fun k => f k.val,
    fun i j h => Fin.ext (hinj (small i) (small j) h)⟩
  refine ⟨⟨c,e,fun v => ?_⟩⟩
  have h := edge v
  have literal : ∀ v : Fin 15, GraphRecord.ends signature.orientation signature.stars (v.val+1) =
      [(SevenHat.edge v).1.val,(SevenHat.edge v).2.val] := by decide
  rw [literal] at h
  simp only [List.map_cons,List.map_nil,List.cons.injEq,and_true] at h
  exact ⟨h.1.symm,h.2.symm⟩

/-- Binary encoding by evaluation on the four given basis vectors. -/
def encode (a : Product.Label) : Code :=
  Fin.ofNat 16 (∑ i : Fin 4, if a (pointOfNat (2^i.val))=0 then 0 else 2^i.val)

theorem encode_decode : ∀ r : Code, encode (Triangle.decode r)=r := by decide

theorem encode_eq (a : Product.Label) : encode a = SevenPhysical.label a := by
  calc encode a = encode (Triangle.decode (SevenPhysical.label a)) :=
        congrArg encode (Triangle.decode_label a).symm
       _ = SevenPhysical.label a := encode_decode _

structure Gauge where
  complement : Bool
  read : Code → Code

def Gauge.ofChange (c : GraphRelabel.Change) : Gauge where
  complement := c.reverseAll
  read r := encode ((Triangle.decode r).comp c.basis.toLinearMap + linear c.offset)

def Gauge.score {m : ℕ} (c : Gauge) (a : Fin 7 → Fin m) (w : Word m) (r : Code) : ℤ :=
  let u : Word 7 := fun j => if c.complement then !(w (a j)) else w (a j)
  SevenHat.score (SevenPhysical.visible u) (c.read r)

private theorem row_expect {n : ℕ} (e : Fin 7 ↪ Fin n) {i j : Point → Fin n}
    (he : SevenPhysical.Realizes e i j) (f : Word n → Product.Label) (t : Fin 15) :
    rowMean i j f (numbered t) = 𝔼 x : Word n,
      (SevenHat.exterior t (SevenPhysical.visible (restrict e x)) (SevenPhysical.label (f x)):ℝ) := by
  have inside : ∀ s v : Fin 15, SevenHat.inside s v=member (numbered s).val (numbered v) := by decide
  have cost (x : Word n) (v : Fin 15) : SevenHat.cost (SevenPhysical.visible (restrict e x))
      (SevenPhysical.label (f x)) v = value i j f x (numbered v) := SevenPhysical.physical_cost e he f x v
  rw [Fintype.expect_eq_sum_div_card,rowMean]
  congr 1
  simp only [rowSum,SevenHat.exterior,inside,cost,← Int.cast_sum]
  rw [← numbered.sum_comp (fun v => if member (numbered t).val v then ∑ x,value i j f x v else 0)]
  rw [Finset.sum_comm (f:=fun (x : Word n) (v : Fin 15) => _)]
  congr 1
  apply Finset.sum_congr rfl
  intro v _
  split <;> simp_all

/-- The signed, reordered seven-hat table bounds the actual physical exterior.
The output frequency is read on the original, jointly sampled physical input. -/
theorem Chart.score_bounds {m n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} (C : Chart hn g T y) (hT : Maximizes (halfRange hn g) T)
    (e : Fin m ↪ Fin n) (a : Fin 7 → Fin m) (place : ∀ k, e (a k)=C.hats k) :
    8*exterior (halfRange hn g) T y ≤ Product.mean (Word n) (fun x =>
      ((Gauge.ofChange C.change).score a (restrict e x)
        (SevenPhysical.label (selectedLabel (extend T y) (g x))) : ℝ)) := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f (x : Word n) := selectedLabel S (g x)
  let F := C.change.selector f
  let W (x : Word n) := SevenPhysical.visible (restrict C.hats x)
  let L (x : Word n) := SevenPhysical.label (F x)
  let B := exterior (halfRange hn g) T y
  have hh := bounds_change C.change i j f
    (physical_bounds hn g hT y i j f (OrderedChart.range_eq hn g S)).1
  have row (t : Fin 15) : B ≤ 𝔼 x : Word n, (SevenHat.exterior t (W x) (L x):ℝ) :=
    (hh (numbered t)).trans_eq (row_expect C.hats C.placed F t)
  have weighted := Finset.sum_le_sum (s:=(univ:Finset (Fin 15))) fun t _ =>
    mul_le_mul_of_nonneg_left (row t) (show 0 ≤ (SevenHat.normal t:ℝ) by exact_mod_cast SevenHat.normal_nonneg t)
  have mass : (∑ t, (SevenHat.normal t:ℝ))=8 := by exact_mod_cast SevenHat.normal_sum
  rw [← Finset.sum_mul,mass] at weighted
  simp only [Finset.mul_expect,← Finset.expect_sum_comm,← Int.cast_mul,← Int.cast_sum,
    SevenHat.score_eq] at weighted
  let raw (x : Word n) := (SevenHat.score (W x) (L x):ℝ)
  change 8*B ≤ 𝔼 x : Word n, raw x at weighted
  rw [← AnchorPrice.word_expect C.change raw] at weighted
  rw [mean_expect]
  apply weighted.trans_eq
  apply Finset.expect_congr rfl
  intro x _
  have invol : C.change.word (C.change.word x)=x := by
    cases h : C.change.reverseAll <;> simp [GraphRelabel.Change.word,h]
  have wordID : restrict C.hats (C.change.word x) =
      fun k => if C.change.reverseAll then !(restrict e x (a k)) else restrict e x (a k) := by
    funext k
    cases h : C.change.reverseAll <;> simp [restrict,GraphRelabel.Change.word,FiniteGame.flip,h,place]
  simp only [raw,W,L,F,wordID,GraphRelabel.Change.selector,invol,Gauge.score,Gauge.ofChange,
    Triangle.decode_label,encode_eq,f,S]

/-- Any competing pair failing the common-frequency support test has a low exterior. -/
theorem exclude_seven_pair {m n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (A : Chart hn g T y) (B : Chart hn g T z)
    (hT : Maximizes (halfRange hn g) T) (e : Fin m ↪ Fin n) (a b : Fin 7 → Fin m)
    (ha : ∀ k, e (a k)=A.hats k) (hb : ∀ k, e (b k)=B.hats k)
    (test : Incompatible 8 ((Gauge.ofChange A.change).score a) ((Gauge.ofChange B.change).score b)) :
    exterior (halfRange hn g) T y ≤ 16/5 ∨ exterior (halfRange hn g) T z ≤ 16/5 := by
  exact exclude e (by decide) test _ _ (fun x => Product.actual_compatible T y z (g x))
    (A.score_bounds hT e a ha) (B.score_bounds hT e b hb)

/-- A successful integer group-price test on the finite union of physical hats
constructs the actual atlas certificate for the realized diagrams. -/
noncomputable def seven_pair_certificate {m n : ℕ} {hn : 0<n} {g : Strategy n}
    {T : Three →ₗ[Bit] Observations n} {y z : Observations n}
    (A : Chart hn g T y) (B : Chart hn g T z) (hT : Maximizes (halfRange hn g) T)
    (e : Fin m ↪ Fin n) (a b : Fin 7 → Fin m)
    (ha : ∀ k, e (a k)=A.hats k) (hb : ∀ k, e (b k)=B.hats k)
    (v : Pricing m) (edges : v.PhysicalEdges e hn g T y z)
    (test : v.Passes 8 ((Gauge.ofChange A.change).score a) ((Gauge.ofChange B.change).score b)) :
    JointCertificate hn g T y z := by
  apply v.certificate e hn g T y z edges (by decide) _ _ _ _ test
  all_goals rw [mean_expect,Fintype.expect_eq_sum_div_card,← Finset.sum_div,div_right_comm,
    ← Fintype.expect_eq_sum_div_card,← mean_expect,le_div_iff₀ (by norm_num)]
  · simpa only [Nat.cast_ofNat,mul_comm] using A.score_bounds hT e a ha
  · simpa only [Nat.cast_ofNat,mul_comm] using B.score_bounds hT e b hb

end Levine.SevenProduct
