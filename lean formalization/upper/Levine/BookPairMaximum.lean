import Levine.BookPairBlock
import Mathlib.Data.Nat.ModEq

/-! A packed matrix is bounded by one coefficient for each input word.
The mask selects that coefficient. The final guarded subtraction checks
all thirty-two frequency inequalities simultaneously. -/
namespace Levine.BookPair.Block
open Levine.SevenProduct Finset
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000

def limit : ℕ := 1048575

def units (n : ℕ) := sparse (fun _ : Fin n => 1)

def chosen (n x : ℕ) := x &&& (limit*units n)

def value {n : ℕ} (x : ℕ) (w : Fin n) := Packed.digit (chosen n x) (32*w.val)

private theorem sparse_constant (n h : ℕ) : sparse (fun _ : Fin n => h)=h*units n := by
  simp only [sparse,units,lanes,one_mul,Finset.mul_sum]

private theorem read_mask (n : ℕ) (i : Fin (n*32)) :
    Packed.digit (limit*units n) i.val=if i.modNat=0 then limit else 0 := by
  rw [←sparse_constant,sparse_lanes,digit_lanes]
  intro t
  split <;> decide

private theorem small_mask (n : ℕ) : limit*units n<base^(n*32) := by
  rw [←sparse_constant,sparse_lanes]
  apply lanes_lt
  intro t
  split <;> decide

private theorem coords {n : ℕ} (w : Fin n) (s : Row) :
    (finProdFinEquiv (w,s)).divNat=w ∧ (finProdFinEquiv (w,s)).modNat=s :=
  ⟨congrArg Prod.fst (finProdFinEquiv.symm_apply_apply (w,s)),congrArg Prod.snd (finProdFinEquiv.symm_apply_apply (w,s))⟩

theorem value_le {n} (x : ℕ) (w : Fin n) : value x w≤limit := by
  let i := finProdFinEquiv (w,(0:Row))
  have ir : i.modNat=0 := (coords w 0).2
  have ii : i.val=32*w.val := by change 0+32*w.val=32*w.val;rw [zero_add]
  unfold value chosen
  rw [←ii,digit_and,read_mask _ i,if_pos ir]
  exact Nat.and_le_right

theorem chosen_repr {n : ℕ} (x : ℕ) : chosen n x=sparse (value (n:=n) x) := by
  have size : chosen n x<base^(n*32) := (Nat.and_le_right (n:=x)).trans_lt (small_mask n)
  have read (i : Fin (n*32)) : Packed.digit (chosen n x) i.val=if i.modNat=0 then value x i.divNat else 0 := by
    obtain ⟨⟨w,s⟩,rfl⟩ := finProdFinEquiv.surjective i
    rw [(coords w s).1,(coords w s).2]
    by_cases h : s=0
    · subst s
      rw [if_pos rfl]
      change Packed.digit _ (0+32*w.val)=Packed.digit _ (32*w.val)
      rw [zero_add]
    · rw [if_neg h]
      unfold chosen
      rw [digit_and,read_mask,(coords w s).2,if_neg h,Nat.and_zero]
  have eq := Packed.decode_vector (n*32) _ size
  simp only [read] at eq
  rw [vector_lanes,←sparse_lanes] at eq
  exact_mod_cast eq.symm

private theorem total_mod {n : ℕ} (h : Fin n → ℕ) (hn : n≤65536) (bounded : ∀ w,h w≤limit) :
    sparse h % (radix-1)=∑ w,h w := by
  have R : Nat.ModEq (radix-1) radix 1 := by decide +kernel
  have hsum (t : Finset (Fin n)) : Nat.ModEq (radix-1) (∑ i∈t,h i*radix^i.val) (∑ i∈t,h i) := by
    induction t using Finset.induction_on with
    | empty => simp only [Finset.sum_empty];exact Nat.ModEq.rfl
    | @insert i t mem ih =>
      rw [Finset.sum_insert mem,Finset.sum_insert mem]
      apply Nat.ModEq.add _ ih
      simpa only [one_pow,mul_one] using (Nat.ModEq.refl (n:=radix-1) (h i)).mul (R.pow i.val)
  have lim : (∑ w,h w)<radix-1 := calc
    _ ≤ ∑ _ : Fin n,limit := Finset.sum_le_sum fun i _ => bounded i
    _ = n*limit := by simp
    _ ≤ 65536*limit := Nat.mul_le_mul_right _ hn
    _ < _ := by decide +kernel
  have hh := hsum univ
  change sparse h%(radix-1)=(∑ i,h i)%(radix-1) at hh
  exact hh.trans (Nat.mod_eq_of_lt lim)

private theorem guard_ones (k : ℕ) : Packed.guard k=Packed.marker*Packed.ones k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [Packed.guard,Packed.ones,ih]
    change 4294967296*(2147483648*Packed.ones k)+2147483648=2147483648*(1+4294967296*Packed.ones k)
    ring

private theorem flat_units (n : ℕ) : Packed.ones (n*32)=units n*Packed.ones 32 := by
  have eq := flatten (n:=n) (fun _ _ => (1:ℤ))
  rw [Packed.constant,one_mul] at eq
  have b := broadcast (fun _ : Fin n => 1)
  change matrix (fun (_ : Fin n) (_ : Row) => (1:ℤ))=(units n:ℤ)*(Packed.ones 32:ℤ) at b
  exact_mod_cast eq.trans b

def accepted (n : ℕ) (raw : ℤ) (candidate : ℕ) : Bool :=
  let d := (chosen n candidate:ℤ)*(Packed.ones 32:ℤ)-raw
  decide (0≤d) && ((d.toNat &&& (Packed.marker*(units n*Packed.ones 32)))==0)

theorem bound {n : ℕ} (f : Fin n → Row → ℤ) (raw : ℤ) (eq : matrix f=raw)
    (small : ∀ w s,|f w s|≤100000000) (hn : n≤65536) (x : ℕ) (ok : accepted n raw x=true) :
    (∑ w,univ.sup' univ_nonempty (f w)) ≤ ((chosen n x%(radix-1):ℕ):ℤ) := by
  have fine := ok
  rw [accepted,←flat_units,←guard_ones,←eq,chosen_repr,(broadcast (value (n:=n) x)).symm,←flatten,←flatten] at fine
  have cap (w : Fin n) (s : Row) : f w s≤value x w := by
    let i := finProdFinEquiv (w,s)
    have cmp := Packed.vector_dominates (fun i : Fin (n*32) => (value x i.divNat:ℤ))
      (fun i => f i.divNat i.modNat) (fun j => by
        have b := value_le x j.divNat
        have a := abs_le.mp (small j.divNat j.modNat)
        change -(Packed.marker:ℤ)<(value x j.divNat:ℤ)-f j.divNat j.modNat ∧ _<_
        norm_num [Packed.marker,limit] at b ⊢
        omega) fine i
    simpa only [i,(coords w s).1,(coords w s).2] using cmp
  rw [chosen_repr,total_mod _ hn (value_le x),Nat.cast_sum]
  exact Finset.sum_le_sum fun w _ => Finset.sup'_le _ _ (fun s _ => cap w s)

end Levine.BookPair.Block
