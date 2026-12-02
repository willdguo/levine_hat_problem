import Levine.AnchorPriceModel
import Levine.Competing
import Levine.GraphRelabel
import Levine.SevenPhysical

/-! Every nonlinear assignment of the original full frequency gives
a legitimate competing anchor in the physical observation group. -/

namespace Levine.AnchorPrice

open FiniteGame Anchor CutSpace QuotientBridge GraphRelabel Terminal Finset
open scoped BigOperators Classical

def threePoint (v : Fin 8) : Three := fun i => if v.val.testBit i.val then 1 else 0
def twoPoint (v : Fin 4) : Two := fun i => if v.val.testBit i.val then 1 else 0

private def encode {d : ℕ} (x : Fin d → Bit) := ∑ i, if x i=0 then 0 else 2^i.val

def threeEquiv : Fin 8 ≃ Three where
  toFun := threePoint
  invFun x := ⟨encode x,(by decide : ∀ x : Three, encode x<8) x⟩
  left_inv := by decide
  right_inv := by decide

def twoEquiv : Fin 4 ≃ Two where
  toFun := twoPoint
  invFun x := ⟨encode x,(by decide : ∀ x : Two, encode x<4) x⟩
  left_inv := by decide
  right_inv := by decide

private def newForm (b : Word 3) : Three →ₗ[Bit] Bit :=
  ∑ i, (if b i then (1:Bit) else 0) • LinearMap.proj i

private theorem sign_form (b : Word 3) (v : Fin 8) : maskSign b v=hatCharacter (newForm b (threePoint v)) := by
  have e : newForm b (threePoint v) = ∑ i,(if b i then (1:Bit) else 0)*(threePoint v i) := by
    simp only [newForm,LinearMap.sum_apply,LinearMap.smul_apply,LinearMap.proj_apply,smul_eq_mul]
  rw [e]
  exact (by decide : ∀ (b : Word 3) (v : Fin 8), maskSign b v=hatCharacter (∑ i,(if b i then (1:Bit) else 0)*(threePoint v i))) b v

noncomputable def canonicalLabel (c : GraphRelabel.Change) (f : Four →ₗ[Bit] Bit) :=
  SevenPhysical.label (f.comp c.basis.toLinearMap+linear c.offset)

noncomputable def Rival.form {m : ℕ} (A : Rival m) (c : GraphRelabel.Change) (f : Four →ₗ[Bit] Bit) :=
  newForm (fun i => (A.basis i).testBit (canonicalLabel c f).val)

theorem word_expect {n : ℕ} (c : GraphRelabel.Change) (f : Word n → ℝ) :
    (𝔼 x : Word n, f (c.word x))=𝔼 x : Word n,f x := by
  cases b : c.reverseAll
  · simp [GraphRelabel.Change.word,b]
  · exact Fintype.expect_equiv (flipEquiv n) _ _ (fun x => by simp [GraphRelabel.Change.word,b,flipEquiv])

theorem arrowScore_mean {n : ℕ} (g : Strategy n) (z : Observations n) (i j : Fin n) :
    arrowScore g z i j = 𝔼 x : Word n, (arrow (i,j) x (hatCharacter (z (g x))):ℝ) := by
  have hb : ∀ a b : Bool, signed a-signed b=2*(indicator a-indicator b) := by decide
  have cost : score g (physicalWord n z) i-score g (physicalWord n z) j =
      2*∑ x,arrow (i,j) x (hatCharacter (z (g x))) := by
    simp only [score,← Finset.sum_sub_distrib,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro x _
    change signed (x i)*hatCharacter (z (g x))-signed (x j)*hatCharacter (z (g x))=_
    rw [← sub_mul,hb,arrow,mul_assoc]
  rw [arrowScore,Fintype.expect_eq_sum_div_card,cost,Int.cast_mul,Int.cast_sum]
  push_cast
  field_simp [ne_of_gt (wordCount_pos n)]

def liftedPair {m n : ℕ} (c : GraphRelabel.Change) (e : Fin m ↪ Fin n) (p : Fin m × Fin m) : Fin n × Fin n :=
  if c.reverseAll then (e p.2,e p.1) else (e p.1,e p.2)

noncomputable def chartRead {n : ℕ} (c : GraphRelabel.Change) (S : Four →ₗ[Bit] Observations n)
    (g : Strategy n) (x : Word n) := SevenPhysical.label (c.selector (fun t => selectedLabel S (g t)) x)

theorem rival_arrow {m n : ℕ} (A : Rival m) (e : Fin m ↪ Fin n) (g : Strategy n)
    (S : Four →ₗ[Bit] Observations n) (c : GraphRelabel.Change) (v : Fin 8) :
    (𝔼 x : Word n, (arrow (A.pair v) (fun j => x (e j)) (A.phase (chartRead c S g x) v):ℝ)) =
      arrowScore g (competingAnchor S (A.form c) (threePoint v))
        (liftedPair c e (A.pair v)).1 (liftedPair c e (A.pair v)).2 := by
  let P := liftedPair c e (A.pair v)
  let z := competingAnchor S (A.form c) (threePoint v)
  let f (x : Word n) := (arrow P x (hatCharacter (z (g x))):ℝ)
  rw [arrowScore_mean]
  change _ = 𝔼 x : Word n, f x
  rw [← word_expect c f]
  apply Finset.expect_congr rfl
  intro x _
  have phase : A.phase (chartRead c S g x) v = hatCharacter (z (g (c.word x))) :=
    sign_form (fun i => (A.basis i).testBit (chartRead c S g x).val) _
  rw [phase]
  have difference : ∀ b d : Bool, indicator (!d)-indicator (!b)=indicator b-indicator d := by decide
  cases h : c.reverseAll
  · simp [f,P,liftedPair,arrow,GraphRelabel.Change.word,h]
  · apply congrArg (fun t : ℤ => (t:ℝ))
    simp only [P,liftedPair,arrow,GraphRelabel.Change.word,h,if_true,FiniteGame.flip,difference]

private def planeIncl : Two →ₗ[Bit] Three := LinearMap.pi ![LinearMap.proj 0,LinearMap.proj 1,0]

private theorem plane_slot (i : Fin 4) : threePoint (Fin.castAdd 4 i) = planeIncl (twoPoint i) := by
  exact (by decide : ∀ i : Fin 4, threePoint (Fin.castAdd 4 i)=planeIncl (twoPoint i)) i

/-- A full competing chart uses seven witness pairs. When only a plane
is fixed, a uniformly chosen third generator supplies the extra 8/5. -/
theorem rival_interior {m n : ℕ} (A : Rival m) (e : Fin m ↪ Fin n) (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    (c : GraphRelabel.Change) (high : 2/5<bestValue hn g)
    (unused : A.free=true → ∀ v : Fin 8,4≤v.val → (A.pair v).1=(A.pair v).2) :
    (𝔼 x : Word n, (A.amount (fun j => x (e j)) (chartRead c (extend T y) g x):ℝ)) +
        (if A.free then 8/5 else 0) ≤ interior (halfRange hn g) T := by
  let S := extend T y
  let Z := competingAnchor S (A.form c)
  let P (i : Fin 8) := liftedPair c e (A.pair i)
  let F (i : Fin 8) := arrowScore g (Z (threePoint i)) (P i).1 (P i).2
  have amt : (𝔼 x : Word n, (A.amount (fun j => x (e j)) (chartRead c S g x):ℝ)) = ∑ i, F i := by
    simp only [Rival.amount,Int.cast_sum,Finset.expect_sum_comm,rival_arrow,F,Z,P]
  change (𝔼 x : Word n, (A.amount _ (chartRead c S g x):ℝ)) + _ ≤ _
  rw [amt]
  cases h : A.free with
  | false =>
    simp only [Bool.false_eq_true,if_false,add_zero]
    have upper := Finset.sum_le_sum (s:=(univ : Finset (Fin 8))) (fun i _ =>
      arrowScore_le_halfRange hn g (Z (threePoint i)) (P i).1 (P i).2)
    change (∑ i,F i) ≤ _ at upper
    refine upper.trans (le_trans (le_of_eq ?_) (hT Z))
    exact threeEquiv.sum_comp (fun u => halfRange hn g (Z u))
  | true =>
    simp only [if_true]
    let Q := Z.comp planeIncl
    let s (v : Two) := P (Fin.castAdd 4 (twoEquiv.symm v))
    have H := random_completion_credit hn g hT Q high (fun v => (s v).1) (fun v => (s v).2)
    have four : (∑ v : Two, arrowScore g (Q v) (s v).1 (s v).2) = ∑ i : Fin 4,F (Fin.castAdd 4 i) := by
      rw [← twoEquiv.sum_comp (fun v => arrowScore g (Q v) (s v).1 (s v).2)]
      apply Finset.sum_congr rfl
      intro i _
      simp only [F,plane_slot,Q,LinearMap.comp_apply,s,Equiv.symm_apply_apply]
      rfl
    have extra (i : Fin 4) : F (Fin.natAdd 4 i)=0 := by
      let v := Fin.natAdd 4 i
      have eq := unused h v (by dsimp [v]; omega)
      have same : (P v).1=(P v).2 := by cases C : c.reverseAll <;> simp [P,liftedPair,C,eq]
      change arrowScore g _ (P v).1 (P v).2=0
      simp [arrowScore,same]
    rw [four] at H
    rw [Fin.sum_univ_add (a:=4) (b:=4) F]
    simp only [extra,Finset.sum_const_zero,add_zero]
    exact H

end Levine.AnchorPrice
