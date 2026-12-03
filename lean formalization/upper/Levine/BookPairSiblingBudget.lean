import Levine.BookPairSiblingFields

namespace Levine.BookPair.Sibling
open SevenProduct Finset
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 1800000
set_option exponentiation.threshold 2048

private theorem fold_mod (m x : ℕ) : Nat.ModEq (Rectangular.radix 2-1) (fold m x) x := by
  induction m generalizing x with
  | zero => exact Nat.ModEq.rfl
  | succ k ih =>
    rw [fold]
    apply (ih _).trans
    let p := 64*2^k
    have R : Nat.ModEq (Rectangular.radix 2-1) (2^p) 1 := by
      have eq : 2^p=(Rectangular.radix 2)^(2^k) := by
        rw [show Rectangular.radix 2=2^64 by decide,pow_mul]
      rw [eq]
      simpa only [one_pow] using
        (by decide +kernel : Nat.ModEq (Rectangular.radix 2-1) (Rectangular.radix 2) 1).pow (2^k)
    change Nat.ModEq _ ((x &&& ((1 <<< p)-1))+(x >>> p)) x
    rw [Nat.shiftLeft_eq,one_mul,Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow]
    simpa only [one_mul,Nat.mod_add_div] using
      (Nat.ModEq.refl (n:=Rectangular.radix 2-1) (x%2^p)).add
        (R.symm.mul (Nat.ModEq.refl (n:=Rectangular.radix 2-1) (x/2^p)))

private theorem wordSum {m : ℕ} (hm : m≤16) (x : ℕ) :
    (∑ w : Fin (2^m),Rectangular.peak 2 1048575 x w) ≤
      fold m (Rectangular.choose 2 (2^m) 1048575 x) := by
  let f := Rectangular.peak (n:=2^m) 2 1048575 x
  have mass : (∑ w,f w)<Rectangular.radix 2-1 := calc
    _ ≤ ∑ _ : Fin (2^m),1048575 := Finset.sum_le_sum fun w _ => Rectangular.peak_le _ (by decide) w
    _ = (2^m)*1048575 := by simp
    _ ≤ (2^16)*1048575 := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hm)
    _ < _ := by decide +kernel
  rw [Rectangular.choose_repr 1048575 x (by decide)]
  have mod := Rectangular.sparse_residue f mass (by decide +kernel)
  have h := fold_mod m (Rectangular.sparse 2 f)
  change fold m (Rectangular.sparse 2 f)%(Rectangular.radix 2-1)=_ at h
  change (∑ w,f w)≤fold m (Rectangular.sparse 2 f)
  rw [←mod,←h]
  exact Nat.mod_le _ _

theorem result {m : ℕ} (hm : m≤16) (p : ℕ) (ceiling raw : ℤ)
    (original : Fin (2^m) → State → ℤ) (f : Fin (2^m) → Fin 2 → ℤ)
    (code : Rectangular.matrix f=raw) (low : ∀ w c,|f w c|≤100000000)
    (classes : ∀ w i,∃ c,262144+original w i≤f w c) (yes : fits m p ceiling raw=true) :
    (1048576:ℤ)*(5*(∑ w,univ.sup' univ_nonempty (original w))-1344*(p:ℤ)*((2^m:ℕ):ℤ)) ≤
      ceiling*((2^m:ℕ):ℤ) := by
  let u := Projected.sparseUnit 2 m
  let high := 2147483648*Projected.fill 1 u
  let x := Projected.mix high raw.toNat (raw.toNat >>> 32)
  let pe := Rectangular.choose 2 (2^m) 1048575 x
  let top := Rectangular.peak (n:=2^m) 2 1048575 x
  have eq : x &&& (1048575*u)=pe := by dsimp [u,pe,Rectangular.choose];rw [Rectangular.sparseUnit_eq]
  obtain ⟨guard,cost⟩ := Bool.and_eq_true_iff.mp yes
  change (decide (0≤(Projected.fill 1 (x &&& (1048575*u)):ℤ)-raw) &&
    ((((Projected.fill 1 (x &&& (1048575*u)):ℤ)-raw).toNat &&& high)==0))=true at guard
  rw [eq] at guard
  have all (w : Fin (2^m)) (c : Fin 2) : f w c≤top w := by
    apply Rectangular.dominates (fun w (_ : Fin 2) => (top w:ℤ)) f _ _ w c
    · intro v j
      have a := abs_le.mp (low v j)
      have h := Rectangular.peak_le (n:=2^m) (k:=2) (l:=1048575) x (by decide) v
      change -(2147483648:ℤ)<(Rectangular.peak 2 1048575 x v:ℤ)-f v j ∧
        (Rectangular.peak 2 1048575 x v:ℤ)-f v j<2147483648
      omega
    · rw [Rectangular.broadcast,code,←Rectangular.choose_repr 1048575 x (by decide),
        Packed.accepted,Rectangular.guard_eq,←two_flat]
      simpa only [two_ones,Nat.cast_mul,Packed.marker,pe,high,u] using guard
  have best (w : Fin (2^m)) : (262144:ℤ)+univ.sup' univ_nonempty (original w)≤top w := by
    obtain ⟨i,_,e⟩ := Finset.exists_mem_eq_sup' univ_nonempty (original w)
    obtain ⟨c,hc⟩ := classes w i
    exact e ▸ hc.trans (all w c)
  have total := Finset.sum_le_sum (s:=univ) (fun w _ => best w)
  rw [Finset.sum_add_distrib] at total
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at total
  have summed : (∑ w,(top w:ℤ))≤(fold m pe:ℤ) := by exact_mod_cast wordSum hm x
  have pay := of_decide_eq_true cost
  change (1048576:ℤ)*(5*((fold m (x &&& (1048575*u)):ℤ)-262144*2^m)-1344*(p:ℤ)*2^m)≤ceiling*2^m at pay
  rw [eq] at pay
  push_cast
  push_cast at total summed
  linear_combination pay+5242880*(total.trans summed)

end Levine.BookPair.Sibling
