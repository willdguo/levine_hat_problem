import Levine.BookPairProjectedModel

/-! A sparse coefficient at the start of an input word bounds all
sixteen sign classes. Its sum therefore bounds the original thirty-two
joint frequencies, provided each is dominated in its own class. -/
namespace Levine.BookPair.Projected
open SevenProduct Finset
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 1800000
set_option exponentiation.threshold 2048

private theorem fold_mod (m x : ℕ) : Nat.ModEq (Rectangular.radix 16-1) (fold m x) x := by
  induction m generalizing x with
  | zero => exact Nat.ModEq.rfl
  | succ k ih =>
    rw [fold]
    apply (ih _).trans
    let p := 512*2^k
    have R : Nat.ModEq (Rectangular.radix 16-1) (2^p) 1 := by
      have eq : 2^p=(Rectangular.radix 16)^(2^k) := by
        rw [show Rectangular.radix 16=2^512 by decide,pow_mul]
      rw [eq]
      simpa only [one_pow] using
        (by decide +kernel : Nat.ModEq (Rectangular.radix 16-1) (Rectangular.radix 16) 1).pow (2^k)
    change Nat.ModEq _ ((x &&& ((1 <<< p)-1))+(x >>> p)) x
    rw [Nat.shiftLeft_eq,one_mul,Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow]
    simpa only [one_mul,Nat.mod_add_div] using
      (Nat.ModEq.refl (n:=Rectangular.radix 16-1) (x%2^p)).add
        (R.symm.mul (Nat.ModEq.refl (n:=Rectangular.radix 16-1) (x/2^p)))

private theorem wordSum {m : ℕ} (hm : m≤16) (x : ℕ) :
    (∑ w : Fin (2^m),Rectangular.peak 16 1048575 x w) ≤
      fold m (Rectangular.choose 16 (2^m) 1048575 x) := by
  let f := Rectangular.peak (n:=2^m) 16 1048575 x
  have mass : (∑ w,f w)<Rectangular.radix 16-1 := calc
    _ ≤ ∑ _ : Fin (2^m),1048575 := Finset.sum_le_sum fun w _ => Rectangular.peak_le _ (by decide) w
    _ = (2^m)*1048575 := by simp
    _ ≤ (2^16)*1048575 := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hm)
    _ < _ := by decide +kernel
  rw [Rectangular.choose_repr 1048575 x (by decide)]
  have mod := Rectangular.sparse_residue f mass (by decide +kernel)
  have h := fold_mod m (Rectangular.sparse 16 f)
  change fold m (Rectangular.sparse 16 f)%(Rectangular.radix 16-1)=_ at h
  change (∑ w,f w)≤fold m (Rectangular.sparse 16 f)
  rw [←mod,←h]
  exact Nat.mod_le _ _

theorem result {m : ℕ} (hm : m≤16) (p : ℕ) (ceiling raw : ℤ)
    (original : Fin (2^m) → State → ℤ) (f : Fin (2^m) → Fin 16 → ℤ)
    (code : Rectangular.matrix (fun w c => (262144:ℤ)+f w c)=raw)
    (low : ∀ w c,|(262144:ℤ)+f w c|≤100000000)
    (classes : ∀ w i,∃ c,original w i≤f w c) (yes : fits m p ceiling raw=true) :
    (1048576:ℤ)*(5*(∑ w,univ.sup' univ_nonempty (original w))-1344*(p:ℤ)*((2^m:ℕ):ℤ)) ≤
      ceiling*((2^m:ℕ):ℤ) := by
  let x := maximum m raw.toNat
  let peak := Rectangular.choose 16 (2^m) 1048575 x
  let cap := Rectangular.peak (n:=2^m) 16 1048575 x
  have eq : maximum m raw.toNat &&& (1048575*sparseUnit 16 m)=peak := by
    rw [Rectangular.sparseUnit_eq]
    rfl
  obtain ⟨guard,cost⟩ := Bool.and_eq_true_iff.mp yes
  change dominates m ((fill16 (maximum m raw.toNat &&& (1048575*sparseUnit 16 m)):ℤ)-raw)=true at guard
  rw [eq] at guard
  have all (w : Fin (2^m)) (c : Fin 16) : (262144:ℤ)+f w c≤cap w := by
    apply Rectangular.dominates (fun w (_ : Fin 16) => (cap w:ℤ)) (fun w c => (262144:ℤ)+f w c) _ _ w c
    · intro v j
      have a := abs_le.mp (low v j)
      have b := Rectangular.peak_le (n:=2^m) (k:=16) (l:=1048575) x (by decide) v
      dsimp only
      change -(2147483648:ℤ)<(Rectangular.peak 16 1048575 x v:ℤ)-(262144+f v j) ∧ (Rectangular.peak 16 1048575 x v:ℤ)-(262144+f v j)<2147483648
      omega
    · rw [Rectangular.broadcast,code,←Rectangular.choose_repr 1048575 x (by decide),Packed.accepted,
        Rectangular.guard_eq,←flat_eq]
      simpa only [dominates,hi,fill16_eq,Nat.cast_mul,Packed.marker,peak] using guard
  have best (w : Fin (2^m)) :
      (262144:ℤ)+univ.sup' univ_nonempty (original w)≤cap w := by
    obtain ⟨i,_,e⟩ := Finset.exists_mem_eq_sup' univ_nonempty (original w)
    obtain ⟨c,hc⟩ := classes w i
    rw [e]
    exact (add_le_add_left hc _).trans (all w c)
  have total := Finset.sum_le_sum (s:=univ) (fun w _ => best w)
  rw [Finset.sum_add_distrib] at total
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at total
  have summed : (∑ w,(cap w:ℤ))≤(fold m peak:ℤ) := by exact_mod_cast wordSum hm x
  have pay := of_decide_eq_true cost
  change (1048576:ℤ)*(5*((fold m (maximum m raw.toNat &&& (1048575*sparseUnit 16 m)):ℤ)-262144*((2^m:ℕ):ℤ))-
    1344*(p:ℤ)*((2^m:ℕ):ℤ))≤ceiling*((2^m:ℕ):ℤ) at pay
  rw [eq] at pay
  linear_combination pay+5242880*(total.trans summed)

end Levine.BookPair.Projected
