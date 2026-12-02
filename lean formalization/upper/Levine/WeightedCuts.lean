import Levine.GraphRelabel

/-! A signed cut can be priced before searching the decoder. For fixed
physical signs, let J(t) be the total weight of active edges on which
the label t gives a positive score. Pairing the word with its global
flip bounds their average by the range of J. The image of the linear
cut map is uniform, so only one bound per cut is needed. -/

namespace Levine.WeightedCuts

open Anchor CutSpace FiniteGame QuotientBridge Finset
open scoped BigOperators Classical

def edgeWeight (w : Point → ℕ) (v : Point) : ℤ :=
  ∑ t : Point, if member t.val v then (w t : ℤ) else 0

def positiveHit (p q a : Bool) : ℤ :=
  indicator ((p != q) && (p != a))

def hitsAt {n : ℕ} (w : Point → ℕ) (i j : Point → Fin n) (x : Word n) (t : Four) : ℤ :=
  ∑ v, edgeWeight w v * positiveHit (x (i v)) (x (j v)) (member t v)

private def weighted {n : ℕ} (w : Point → ℕ) (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (x : Word n) : ℤ :=
  ∑ v, edgeWeight w v * value i j f x v

private theorem weighted_high {n : ℕ} (w : Point → ℕ) (pos : ∃ t, 0<w t)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    16*(wordCount n : ℤ)*(∑ t, (w t : ℤ)) < 5*∑ x, weighted w i j f x := by
  let row (t : Point) := ∑ v, if member t.val v then ∑ x, value i j f x v else 0
  obtain ⟨t,ht⟩ := pos
  have h : (∑ a, (w a : ℤ)*(16*wordCount n)) < ∑ a, (w a : ℤ)*(5*row a) := by
    apply sum_lt_sum
    · exact fun a _ => mul_le_mul_of_nonneg_left (high a).le (by positivity)
    · exact ⟨t,mem_univ t,mul_lt_mul_of_pos_left (high t) (by exact_mod_cast ht)⟩
  have factor (a : Point) : (w a : ℤ)*(5*row a) = 5*((w a : ℤ)*row a) := by ring
  simp only [factor,← Finset.mul_sum,← Finset.sum_mul] at h
  rw [mul_comm (16*(wordCount n : ℤ))]
  convert h using 1
  congr 1
  rw [show (∑ a, (w a : ℤ)*row a) = ∑ v, edgeWeight w v * ∑ x, value i j f x v from
    Certificate.sum_exterior_weights (fun a => (w a : ℤ)) (fun a v => member a.val v) _]
  simp only [weighted,Finset.mul_sum]
  exact sum_comm

private theorem paired {n : ℕ} (w : Point → ℕ) (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (x : Word n) :
    ∃ a b : Four, weighted w i j f x + weighted w i j f (flip x) =
      2*(hitsAt w i j x a-hitsAt w i j x b) := by
  obtain ⟨a,ha⟩ := represent (f x)
  obtain ⟨b,hb⟩ := represent (f (flip x))
  have one : ∀ p q : Bool, ∀ u v : Bit,
    (indicator p-indicator q)*hatCharacter u +
    (indicator (!p)-indicator (!q))*hatCharacter v =
      2*(positiveHit p q (decide (u≠0))-positiveHit p q (decide (v≠0))) := by decide
  refine ⟨a,b,?_⟩
  simp only [weighted,hitsAt,← sum_add_distrib,← sum_sub_distrib,Finset.mul_sum]
  apply sum_congr rfl
  intro v _
  simp only [← mul_add,← mul_sub,member,ha,hb,value,FiniteGame.flip]
  rw [one]
  ring

/-- Each cut may use an upper bound for all its compatible signed
realizations. A high graph forces a strict inequality on their sum
over the cut space. -/
theorem cut_space_screen {n : ℕ} (w : Point → ℕ) (pos : ∃ t, 0<w t)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f)
    (cap : (Point → Bool) → ℤ)
    (upper : ∀ x a b, hitsAt w i j x a-hitsAt w i j x b ≤ cap (active i j x)) :
    16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ t, (w t : ℤ)) <
      5*rangeSum (cutMap i j) (fun c => cap (bits c)) := by
  have atWord (x : Word n) : weighted w i j f x+weighted w i j f (flip x) ≤ 2*cap (active i j x) := by
    obtain ⟨a,b,e⟩ := paired w i j f x
    rw [e]
    exact mul_le_mul_of_nonneg_left (upper x a b) (by decide)
  have pairSum := sum_le_sum (s:=univ) (fun x _ => atWord x)
  rw [sum_add_distrib,sum_flip (weighted w i j f),← Finset.mul_sum] at pairSum
  have h := weighted_high w pos i j f high
  have total : 16*(wordCount n : ℤ)*(∑ t, (w t : ℤ)) < 5*∑ x, cap (active i j x) := by linarith
  let F := cutMap i j
  have sizes := uniform_image_sum F (fun _ => (1 : ℤ))
  simp only [QuotientBridge.rangeSum,sum_const,card_univ,nsmul_eq_mul,mul_one,
    ←Nat.card_eq_fintype_card] at sizes
  have card : (wordCount n : ℤ) = (Nat.card (LinearMap.ker F) : ℤ)*Nat.card (LinearMap.range F) := by
    simpa only [Nat.card_eq_fintype_card,observation_count] using sizes
  have law := uniform_image_sum F (fun c => cap (bits c))
  change (∑ x, cap (bits (cutMap i j x)))=_ at law
  simp_rw [bits_cutMap] at law
  rw [Equiv.sum_comp (physicalWord n) (fun x => cap (active i j x))] at law
  rw [card,law] at total
  have hk : (0 : ℤ) < Nat.card (LinearMap.ker F) := by
    rw [Nat.card_eq_fintype_card]
    exact_mod_cast Fintype.card_pos (α:=LinearMap.ker F)
  apply (mul_lt_mul_iff_right₀ hk).mp
  linarith only [total]

/-- The unsigned screen maximizes the total active weight inside a
single formal exterior. It applies simultaneously to all orientations
with the given physical cut space. -/
def unsigned (w : Point → ℕ) (c : Point → Bool) : ℤ :=
  univ.sup' univ_nonempty (fun t : Four => ∑ v, edgeWeight w v * indicator (c v && member t v))

theorem unsigned_screen {n : ℕ} (w : Point → ℕ) (pos : ∃ t, 0<w t)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ t, (w t : ℤ)) <
      5*QuotientBridge.rangeSum (cutMap i j) (fun c => unsigned w (bits c)) := by
  apply cut_space_screen w pos i j f high
  intro x a b
  have hit : ∀ p q : Bool, ∀ s t : Bit,
    positiveHit p q (decide (s≠0))-positiveHit p q (decide (t≠0)) ≤
      indicator ((p != q) && decide (s+t≠0)) := by decide
  apply le_trans ?_ (le_sup' (fun t : Four =>
    ∑ v, edgeWeight w v * indicator (active i j x v && member t v)) (mem_univ (a+b)))
  simp only [hitsAt,←sum_sub_distrib,←mul_sub]
  apply sum_le_sum
  intro v _
  have nonneg : 0≤edgeWeight w v := sum_nonneg fun t _ => by split <;> positivity
  apply mul_le_mul_of_nonneg_left _ nonneg
  simpa only [member,QuotientBridge.dot_add,active] using
    hit (x (i v)) (x (j v)) (dot a v.val) (dot b v.val)

end Levine.WeightedCuts
