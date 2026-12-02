import Levine.GraphRankOnePrice

/-! Pairing each input word with its complement gives an orientation-free
upper bound involving only its cut and a single formal hyperplane. -/

namespace Levine.GraphPrice

open Anchor CutSpace QuotientBridge FiniteGame Finset
open scoped BigOperators Classical

def binary {n : ℕ} (x : Word n) : ℕ := Quotient.encode (fun i ↦ if x i then 1 else 0)

theorem binary_bit {n : ℕ} (x : Word n) (i : Fin n) : (binary x).testBit i.val = x i := by
  rw [binary,encode_testBit]
  cases x i <;> decide

private theorem encoded_lt {d : ℕ} (q : Quotient.Cube d) : Quotient.encode q < 2^d := by
  induction d with
  | zero => simp [Quotient.encode]
  | succ d ih =>
    have h := Quotient.encode_cons (q 0) (Fin.tail q)
    rw [Fin.cons_self_tail] at h
    rw [h,pow_succ]
    specialize ih (Fin.tail q)
    split <;> omega

def visible (k : ℕ) : Word k ≃ Fin (2^k) where
  toFun x := ⟨binary x,encoded_lt _⟩
  invFun m i := m.val.testBit i.val
  left_inv x := funext (binary_bit x)
  right_inv m := by
    apply Fin.ext
    apply Nat.eq_of_testBit_eq
    intro j
    by_cases h : j < k
    · exact binary_bit (fun i ↦ m.val.testBit i.val) ⟨j,h⟩
    · have hp : 2^k ≤ 2^j := Nat.pow_le_pow_right (by decide) (by omega)
      change (binary (fun i : Fin k ↦ m.val.testBit i.val)).testBit j = m.val.testBit j
      have hb : binary (fun i : Fin k ↦ m.val.testBit i.val) < 2^j := (encoded_lt _).trans_le hp
      rw [Nat.testBit_lt_two_pow hb,Nat.testBit_lt_two_pow (m.isLt.trans_le hp)]

def Row.hits {k : ℕ} (R : Row k) (x : Word k) (t : Label) : ℕ :=
  ∑ v, R.weight v * (((x (R.edge v).1 != x (R.edge v).2) &&
    SevenHat.oddDot t.val (v.val+1)).toNat)

private theorem xor_label : ∀ r s : Label, ∃ t : Label, ∀ v : Slot,
    SevenHat.oddDot t.val (v.val+1) =
    (SevenHat.oddDot r.val (v.val+1) != SevenHat.oddDot s.val (v.val+1)) := by decide

private theorem pair_digits : ∀ a b o p q : Bool,
    amplitude a b o p + amplitude (!a) (!b) o q ≤
    2 * (1 + ((a != b) && (p != q)).toNat) := by decide

private theorem score_pair {k : ℕ} (R : Row k) (o : Slot → Bool) (x : Word k) (r s : Label) :
    ∃ t, R.score o x r + R.score o (FiniteGame.flip x) s ≤ 2*(R.weightSum+R.hits x t) := by
  obtain ⟨t,ht⟩ := xor_label r s
  refine ⟨t,?_⟩
  simp only [Row.score,Row.weightSum,Row.hits,FiniteGame.flip,← sum_add_distrib,Finset.mul_sum]
  apply sum_le_sum
  intro v _
  specialize ht v
  rw [ht,← Nat.mul_add]
  have hb := Nat.mul_le_mul_left (R.weight v) (pair_digits (x (R.edge v).1) (x (R.edge v).2) (o v)
    (SevenHat.oddDot r.val (v.val+1)) (SevenHat.oddDot s.val (v.val+1)))
  convert hb using 1
  ring

theorem not_high_of_unsigned {k n : ℕ} (R : Row k) (hp : 0 < R.normalSum) (hw : R.correct)
    (cap : Word k → ℕ) (hs : ∀ u t, R.hits u t ≤ cap u)
    (hc : 5*(∑ u, cap u) ≤ 16*R.normalSum*wordCount k)
    (e : Fin k ↪ Fin n) (i j : Point → Fin n) (o : Slot → Bool) (hr : R.realized e i j o)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  let best (x : Word k) := univ.sup' univ_nonempty (R.score o x)
  apply not_high_of_caps R hp hw o best (fun x r ↦ Finset.le_sup' _ (mem_univ r)) _ e i j hr f
  have hpair (x : Word k) : best x + best (FiniteGame.flip x) ≤ 2*(R.weightSum+cap x) := by
    obtain ⟨r,_,hr⟩ := exists_mem_eq_sup' univ_nonempty (R.score o x)
    obtain ⟨s,_,hs'⟩ := exists_mem_eq_sup' univ_nonempty (R.score o (FiniteGame.flip x))
    obtain ⟨t,ht⟩ := score_pair R o x r s
    calc
      _ = R.score o x r + R.score o (FiniteGame.flip x) s := congrArg₂ (·+·) hr hs'
      _ ≤ _ := ht.trans (by gcongr; exact hs x t)
  have hall := sum_le_sum (s := (univ : Finset (Word k))) fun x _ ↦ hpair x
  rw [sum_add_distrib,← mul_sum,sum_add_distrib,sum_const,card_univ,nsmul_eq_mul] at hall
  have hflip : (∑ x, best (FiniteGame.flip x)) = ∑ x, best x := (flipEquiv k).sum_comp best
  rw [hflip] at hall
  change _ ≤ 2 * (wordCount k * R.weightSum + _) at hall
  have hh : (∑ x, best x) ≤ wordCount k * R.weightSum + ∑ x, cap x := by omega
  have hh' := Nat.mul_le_mul_left 5 hh
  nlinarith only [hc,hh']

end Levine.GraphPrice
