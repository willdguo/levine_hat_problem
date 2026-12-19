import Levine.LocalDoublePolarSection
import Levine.ChartWalshColumns

/-! The linear-section argument also works with a nonnegative integer
price on each exterior. For a prescribed parity conflict charge a loss
only when every near-maximal character contains its entire target and
every target edge has sufficient weight. -/
namespace Levine.LocalDoubleCut.Polar.Price

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open RankSeven.Ambient SpaceCensus PhysicalCutMasks PhysicalCutMasks.Exterior
open GradientMixture WeightedCuts ChartWalshPrice.Adaptive
open private weighted weighted_high from Levine.WeightedCuts
open private edges from Levine.PhysicalExteriorCertificates
open private characters hits_bits from Levine.LocalDoublePolarScore
open private sum_eq from Levine.PhysicalCutMaskPrice
open scoped BigOperators

variable {n r k m : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

def weight (p : Certificate) := physicalWeights p.weight

private theorem weight_eq (p : Certificate) (v : Point) :
    edgeWeight (weight p) v = p.edge (numbered.symm v) := by
  simp only [weight,edges,edge_eq,numbered.apply_symm_apply]

private theorem wpos (p : Certificate) (v : Point) : 0 ≤ edgeWeight (weight p) v := by
  rw [weight_eq,Certificate.edge]
  exact Int.natCast_nonneg _

def price (p : Certificate) (h : ℕ) : ℤ :=
  (List.ofFn (fun e : Fin 15 => p.edge e * indicator (h.testBit e.val))).sum

private theorem price_eq (p : Certificate) (c : ℕ) (a : Fin 16) :
    price p (c &&& Quotient.simplexMask a.val) = Exterior.score p.weight a c := by
  simp only [price,List.sum_ofFn,Nat.testBit_and,edges,Exterior.score]

private theorem price_hits (p : Certificate) (c : ℕ) (t : Four) :
    price p (c &&& Quotient.simplexMask (fourCode t).val) =
      ∑ v, edgeWeight (weight p) v * indicator (bits (signBits c) v && member t v) := by
  rw [← Equiv.sum_comp numbered (fun v =>
    edgeWeight (weight p) v * indicator (bits (signBits c) v && member t v))]
  simp only [price,List.sum_ofFn,weight_eq,←hits_bits,cutBits,numbered.symm_apply_apply]

def forces (p : Certificate) (top : ℤ) (c D L : ℕ) :=
  (List.finRange 15).all (fun v => !(D.testBit v.val) || decide ((L : ℤ) ≤ 2*p.edge v)) &&
  (List.finRange 16).all fun t =>
    let h := c &&& Quotient.simplexMask t.val
    (parity (D &&& Quotient.simplexMask t.val) == 0) &&
    (decide (price p h + L ≤ top) || ((D &&& h) == D))

def pair (p : Certificate) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (X : Observations n) : ℤ :=
  weighted (weight p) i j f (physicalWord n X) + weighted (weight p) i j f (flip (physicalWord n X))

set_option maxHeartbeats 1300000 in
theorem signed_loss (p : Certificate) {top : ℤ} {c D L : ℕ}
    (bound : ∀ a : Fin 16, price p (c &&& Quotient.simplexMask a.val) ≤ top)
    (X : Observations n) (cut : signBits c = cutMap i j X)
    (ok : L = 0 ∨ (forces p top c D L = true ∧ pairing D (X ∘ i) ≠ 0)) :
    pair p i j f X + 2*(L : ℤ) ≤ 2*top := by
  let x := physicalWord n X
  obtain ⟨t, ht⟩ := represent (f x + f (flip x))
  let h := c &&& Quotient.simplexMask (fourCode t).val
  let W := edgeWeight (weight p)
  have cap : price p h ≤ top := bound _
  have hitsEq : price p h = ∑ v, W v * indicator (active i j x v && member t v) := by
    rw [price_hits,cut,bits_cutMap]
  let slack (v : Point) := 2 * (W v * indicator (active i j x v && member t v)) -
    (W v * value i j f x v + W v * value i j f (flip x) v)
  have nonneg (v : Point) : 0 ≤ slack v := by
    have hb : ∀ p q : Bool, ∀ a b : Bit,
        0 ≤ 2 * indicator ((p != q) && decide (a+b ≠ 0)) -
          ((indicator p - indicator q) * hatCharacter a +
            (indicator (!p) - indicator (!q)) * hatCharacter b) := by decide
    have good : 0 ≤ 2 * indicator (active i j x v && member t v) -
        (value i j f x v + value i j f (flip x) v) := by
      simpa only [value,active,member,ht,LinearMap.add_apply,FiniteGame.flip] using
        hb (x (i v)) (x (j v)) (f x v.1) (f (flip x) v.1)
    have wp : 0 ≤ W v := wpos p v
    dsimp only [slack]
    linarith only [mul_nonneg wp good]
  have total : (∑ v, slack v) = 2 * price p h - pair p i j f X := by
    rw [hitsEq]
    simp only [slack,sum_sub_distrib,sum_add_distrib,pair,weighted,x,W,Finset.mul_sum]
  have good := Finset.sum_nonneg (s := univ) (fun v _ => nonneg v)
  rcases ok with zero | ⟨forced,bad⟩
  · omega
  simp only [forces,Bool.and_eq_true] at forced
  have checks (s : Four) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp forced.2 (fourCode s)
    (List.mem_finRange _))
  have ctest := (checks t).2
  change (decide (price p h + L ≤ top) || ((D &&& h) == D)) = true at ctest
  simp only [Bool.or_eq_true,decide_eq_true_eq,beq_iff_eq] at ctest
  rcases ctest with loose | all_in
  · omega
  obtain ⟨a,ha⟩ := represent (f x)
  have orth : pairing D (fun v => f x v.val) = 0 := by
    have ch := beq_iff_eq.mp (checks a).1
    rw [←pairing_read,characters] at ch
    simpa only [ha] using ch
  have mismatch : ∃ v, cutBits D v = true ∧ X (i v) ≠ f x v.val := by
    by_contra! matched
    apply bad
    rw [←orth]
    apply sum_congr rfl
    intro v _
    by_cases yes : cutBits D v = true
    · rw [Function.comp_apply,matched v yes]
    · simp [signBits,yes]
  obtain ⟨v,inside,wrong⟩ := mismatch
  have hit : (active i j x v && member t v) = true := by
    have mem : cutBits (D &&& h) v = true := by rw [all_in,inside]
    have and : cutBits (D &&& h) v = (cutBits D v && cutBits h v) := Nat.testBit_and _ _ _
    rw [and,inside,Bool.true_and,hits_bits,cut,bits_cutMap] at mem
    exact mem
  have loss : 4 ≤ 2 * indicator (active i j x v && member t v) -
      (value i j f x v + value i j f (flip x) v) := by
    have hb : ∀ p q a b : Bit,
        ((bitToHat p != bitToHat q) && decide (a+b ≠ 0)) = true → p ≠ a →
        4 ≤ 2 * indicator true -
          ((indicator (bitToHat p) - indicator (bitToHat q)) * hatCharacter a +
          (indicator (!(bitToHat p)) - indicator (!(bitToHat q))) * hatCharacter b) := by decide
    rw [hit]
    simp only [active,member,ht,LinearMap.add_apply] at hit
    exact hb (X (i v)) (X (j v)) (f x v.val) (f (flip x) v.val) hit wrong
  have enough : (L : ℤ) ≤ 2*W v := by
    have e := List.all_eq_true.mp forced.1 (numbered.symm v) (List.mem_finRange _)
    simp only [cutBits] at inside
    dsimp only [W]
    rw [weight_eq]
    simpa only [inside,Bool.not_true,Bool.false_or,decide_eq_true_eq] using e
  have lower : 2*(L : ℤ) ≤ slack v := by
    have wp : 0 ≤ W v := wpos p v
    dsimp only [slack]
    linarith only [enough,mul_le_mul_of_nonneg_left loss wp]
  have cost := lower.trans (single_le_sum (f := slack) (fun v _ => nonneg v) (mem_univ v))
  omega

theorem weighted_pairs (p : Certificate) (pos : 0 < p.mass) (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (high : GraphRelabel.High i j f) :
    ∃ B : SectionMap n,
      (∀ x : Cells r, m.testBit x.val = true →
        signBits (cachedField k x) = cutMap i j (B (signBits (cachedField k x)))) ∧
      32*(Fintype.card (Members r m) : ℤ)*p.mass <
        5*∑ x : Members r m, pair p i j f (B (signBits (cachedField k x.val))) := by
  classical
  let F := cutMap i j
  have nil (X : Observations n) (h : F X = 0) : pair p i j f X = 0 := by
    have agree (v : Point) : physicalWord n X (i v) = physicalWord n X (j v) := by
      have bit : X (i v) + X (j v) = 0 := congrFun h v
      exact congrArg bitToHat ((by decide : ∀ x y : Bit, x+y=0 → x=y) _ _ bit)
    simp only [pair,weighted,value,FiniteGame.flip,agree,sub_self,zero_mul,mul_zero,sum_const_zero,add_zero]
  obtain ⟨B,hB,comp⟩ := section_average F (pair p i j f) nil
  refine ⟨B,?_,?_⟩
  · intro x hx
    rw [cachedField_eq,field_read]
    obtain ⟨Y,hy⟩ := (cuts rep chart rank ⟨x,hx⟩).property
    change F Y = packed r k (GraphicMinor.Codes.vector x) at hy
    rw [←hy]
    exact (hB Y).symm
  let g := fun c => pair p i j f (B c)
  have law := uniform_image_sum F g
  change (∑ X, pair p i j f X) ≤ ∑ X, g (F X) at comp
  rw [law] at comp
  let score := weighted (weight p) i j f
  have count : (∑ X, pair p i j f X) = (∑ x, score x) + (∑ x, score x) := by
    change (∑ X, (score (physicalWord n X) + score (flip (physicalWord n X)))) = _
    rw [sum_add_distrib, Equiv.sum_comp (physicalWord n) score,
      Equiv.sum_comp (physicalWord n) (fun x => score (flip x)), sum_flip score]
  rw [count] at comp
  have positive : ∃ t, 0 < weight p t := by
    by_contra! no
    have z (j : Fin 15) : p.weight j = 0 := by
      have weak := no (numbered j)
      simpa only [weight,physicalWeights,numbered.symm_apply_apply,Nat.le_zero] using weak
    simp [Certificate.mass,z] at pos
  have mass : (∑ v, (weight p v : ℤ)) = (p.mass : ℤ) := by
    rw [←Equiv.sum_comp numbered (fun v => (weight p v : ℤ))]
    simp only [weight,physicalWeights,numbered.symm_apply_apply,
      Certificate.mass,List.sum_ofFn,Nat.cast_sum]
  have large := weighted_high (weight p) positive i j f high
  rw [mass] at large
  change 16*(wordCount n : ℤ)*p.mass < 5*∑ x, score x at large
  have sizes := uniform_image_sum F (fun _ => (1 : ℤ))
  simp only [QuotientBridge.rangeSum,sum_const,card_univ,nsmul_eq_mul,mul_one,
    ←Nat.card_eq_fintype_card] at sizes
  have card : (wordCount n : ℤ) = (Nat.card (LinearMap.ker F) : ℤ)*Nat.card (LinearMap.range F) := by
    simpa only [Nat.card_eq_fintype_card,observation_count] using sizes
  have hk : (0 : ℤ) < Nat.card (LinearMap.ker F) := by
    rw [Nat.card_eq_fintype_card]
    exact_mod_cast Fintype.card_pos (α:=LinearMap.ker F)
  have screen : 32*(Nat.card (LinearMap.range F) : ℤ)*p.mass < 5*QuotientBridge.rangeSum F g := by
    rw [card] at large
    apply (mul_lt_mul_iff_right₀ hk).mp
    linarith only [large,comp]
  unfold F at screen
  rw [←sum_eq rep chart rank,←Nat.card_congr (cuts rep chart rank),Nat.card_eq_fintype_card] at screen
  simp only [cachedField_eq,field_read]
  exact screen

end Levine.LocalDoubleCut.Polar.Price
