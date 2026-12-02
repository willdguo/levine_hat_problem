import Levine.BookPairMatrix

/-! The five comparisons construct one candidate maximum per input word.
A separate guarded subtraction verifies it against every frequency.
Adding the two halves of the word list repeatedly sums its upper bounds. -/
namespace Levine.BookPair.Block
open CutSpace FiniteGame SevenProduct Finset
open Books.EdgeSearch (PrefixEdge)
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 1500000
set_option exponentiation.threshold 2048

def upperStep (hi v step : ℕ) : ℕ :=
  let b := v >>> (32*step)
  let mask := (((v+hi-b) &&& hi) >>> 31)*4294967295
  (v &&& mask) ||| (b ^^^ (b &&& mask))

def candidate (hi v : ℕ) : ℕ :=
  upperStep hi (upperStep hi (upperStep hi (upperStep hi (upperStep hi v 1) 2) 4) 8) 16

def foldResult : ℕ → ℕ → ℕ
  | 0,x => x
  | m+1,x =>
    let k := 1024*2^m
    foldResult m ((x &&& ((1 <<< k)-1))+(x >>> k))

private theorem fold_mod (m x : ℕ) : Nat.ModEq (radix-1) (foldResult m x) x := by
  induction m generalizing x with
  | zero => exact Nat.ModEq.rfl
  | succ m ih =>
    rw [foldResult]
    apply (ih _).trans
    let k := 1024*2^m
    have powmod : Nat.ModEq (radix-1) (2^k) 1 := by
      have eq : 2^k=radix^(2^m) := by rw [show radix=2^1024 by decide,pow_mul]
      rw [eq]
      simpa only [one_pow] using (by decide +kernel : Nat.ModEq (radix-1) radix 1).pow (2^m)
    change Nat.ModEq (radix-1) ((x &&& ((1 <<< k)-1))+(x >>> k)) x
    rw [Nat.shiftLeft_eq,one_mul,Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow]
    have eq := (Nat.ModEq.refl (n:=radix-1) (x%2^k)).add
      (powmod.symm.mul (Nat.ModEq.refl (n:=radix-1) (x/2^k)))
    simpa only [one_mul,Nat.mod_add_div] using eq

private theorem residue_le (m x : ℕ) : x%(radix-1)≤foldResult m x := by
  have eq := fold_mod m x
  change foldResult m x%(radix-1)=x%(radix-1) at eq
  rw [←eq]
  exact Nat.mod_le _ _

def test (m : ℕ) (p : ℕ) (ceiling raw : ℤ) : Bool :=
  let count : ℕ := 2^m
  let u := unitCube m
  let high := Packed.marker*(u*Packed.ones 32)
  let x := candidate high raw.toNat
  let peak := x &&& (limit*u)
  let d := (peak:ℤ)*(Packed.ones 32:ℤ)-raw
  decide (0≤d) && ((d.toNat &&& high)==0) &&
    decide (PriceSearch.unit*(5*((foldResult m peak:ℤ)-(offset:ℤ)*count)-1344*(p:ℤ)*count)≤ceiling*count)

def passes (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (ceiling : ℤ) : Bool :=
  let m := PriceSearch.width D ts
  decide (2≤p ∧ p≤128 ∧ ts.length≤8 ∧ m≤16) && test m p ceiling (data D ts p)

theorem passes_sound (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (ceiling : ℤ)
    (yes : passes D ts p ceiling=true) : PriceSearch.Supported D ts p ceiling := by
  let m := PriceSearch.width D ts
  let raw := data D ts p
  let x := candidate (Packed.marker*(unitCube m*Packed.ones 32)) raw.toNat
  let peak := chosen (2^m) x
  obtain ⟨small,real⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨pos,price,num,dim⟩ := of_decide_eq_true small
  change test m p ceiling raw=true at real
  rw [test] at real
  obtain ⟨guard,cost⟩ := Bool.and_eq_true_iff.mp real
  have pass : accepted (2^m) raw x=true := by
    unfold accepted chosen
    rw [←unitCube_eq]
    exact guard
  have cap := bound (fun w i => (offset:ℤ)+PriceSearch.localScore D ts p (binaryWord m w) i)
    raw (matrix_data D ts p) (fun w i => score_small D ts p price num _ i)
    (Nat.pow_le_pow_right (by decide : 0<2) (show m≤16 from dim)) x pass
  have budget := of_decide_eq_true cost
  change PriceSearch.unit*(5*((foldResult m (x &&& (limit*unitCube m)):ℤ)-(offset:ℤ)*((2^m:ℕ):ℤ))-
    1344*(p:ℤ)*((2^m:ℕ):ℤ))≤ceiling*((2^m:ℕ):ℤ) at budget
  rw [unitCube_eq] at budget
  change PriceSearch.unit*(5*((foldResult m peak:ℤ)-(offset:ℤ)*((2^m:ℕ):ℤ))-
    1344*(p:ℤ)*((2^m:ℕ):ℤ))≤ceiling*((2^m:ℕ):ℤ) at budget
  have eq (w : Fin (2^m)) :
      (offset:ℤ)+PriceSearch.localSupport D ts p (binaryWord m w) ≤
      univ.sup' univ_nonempty (fun i => (offset:ℤ)+PriceSearch.localScore D ts p (binaryWord m w) i) := by
    obtain ⟨i,hi,eq⟩ := Finset.exists_mem_eq_sup' univ_nonempty (PriceSearch.localScore D ts p (binaryWord m w))
    unfold PriceSearch.localSupport
    rw [eq]
    apply Finset.le_sup' _ hi
  have integrate := Finset.sum_le_sum (s:=univ) (fun w _ => eq w)
  rw [Finset.sum_add_distrib] at integrate
  have transition : (∑ w : Fin (2^m),PriceSearch.localSupport D ts p (binaryWord m w))=
      ∑ w,PriceSearch.localSupport D ts p w := (uniformWords m).sum_comp _
  rw [transition] at integrate
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at integrate
  have total : ((peak%(radix-1):ℕ):ℤ)≤(foldResult m peak:ℤ) := by exact_mod_cast residue_le m peak
  refine ⟨pos,?_⟩
  change PriceSearch.unit*(5*(∑ w,PriceSearch.localSupport D ts p w)-1344*(p:ℤ)*((2^m:ℕ):ℤ)) ≤ ceiling*((2^m:ℕ):ℤ)
  change _≤((peak%(radix-1):ℕ):ℤ) at cap
  unfold PriceSearch.unit at budget ⊢
  nlinarith [cap.trans total]

end Levine.BookPair.Block
