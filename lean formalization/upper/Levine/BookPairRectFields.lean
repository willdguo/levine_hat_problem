import Levine.BookPairRectangular
import Levine.BookPairMaximum

/-! Dense fields describe a proposed upper score for every word and
frequency class. Sparse fields keep one upper bound for each word. -/
namespace Levine.BookPair.Rectangular
open Levine.SevenProduct Finset
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 1800000

theorem all_lanes (n l : ℕ) : Block.lanes Block.base (fun _ : Fin n => l)=l*Packed.ones n := by
  have eq := Block.vector_lanes (fun _ : Fin n => l)
  rw [Packed.constant] at eq
  exact_mod_cast eq.symm

def trunc (n l x : ℕ) := x &&& (l*Packed.ones n)

theorem trunc_lt (n l x : ℕ) (hl : l<Block.base) : trunc n l x<Block.base^n := by
  unfold trunc
  rw [←all_lanes]
  exact Nat.and_le_right.trans_lt (Block.lanes_lt _ (fun _ => hl))

theorem trunc_digit {n l : ℕ} (hl : l<Block.base) (x : ℕ) (j : Fin n) :
    Packed.digit (trunc n l x) j.val≤l := by
  unfold trunc
  rw [Block.digit_and,←all_lanes,Block.digit_lanes _ (fun _ => hl)]
  exact Nat.and_le_right

def entry {n k : ℕ} (x : ℕ) (w : Fin n) (s : Fin k) :=
  Packed.digit x (s.val+k*w.val)

theorem recover {n k : ℕ} (x : ℕ) (bound : x<Block.base^(n*k)) :
    matrix (fun (w : Fin n) (s : Fin k) => (entry x w s:ℤ))=(x:ℤ) := by
  rw [←flat]
  convert Packed.decode_vector (n*k) x bound using 2
  funext i
  have eq : i.modNat.val+k*i.divNat.val=i.val := congrArg Fin.val (finProdFinEquiv.apply_symm_apply i)
  rw [entry,eq]

private theorem sparse_const (k n l : ℕ) : sparse k (fun _ : Fin n => l)=l*units k n := by
  simp only [sparse,units,Block.lanes,one_mul,Finset.mul_sum]

def choose (k n l x : ℕ) := x &&& (l*units k n)

def peak {n : ℕ} (k l x : ℕ) (w : Fin n) := Packed.digit (choose k n l x) (k*w.val)

private theorem sparse_mask {k : ℕ} [NeZero k] (n l : ℕ) (hl : l<Block.base) (i : Fin (n*k)) :
    Packed.digit (l*units k n) i.val=if i.modNat=0 then l else 0 := by
  rw [←sparse_const,sparse_flat,Block.digit_lanes]
  intro j
  split
  · exact hl
  · decide

theorem peak_le {n k l : ℕ} [NeZero k] (x : ℕ) (hl : l<Block.base) (w : Fin n) : peak k l x w≤l := by
  let i := finProdFinEquiv (w,(0:Fin k))
  have zero : i.modNat=0 := congrArg Prod.snd (finProdFinEquiv.symm_apply_apply (w,(0:Fin k)))
  have val : i.val=k*w.val := by change (0:Fin k).val+k*w.val=k*w.val;rw [Fin.val_zero,zero_add]
  rw [peak,choose,←val,Block.digit_and,sparse_mask _ _ hl i,if_pos zero]
  exact Nat.and_le_right

theorem choose_repr {n k : ℕ} [NeZero k] (l x : ℕ) (hl : l<Block.base) :
    choose k n l x=sparse k (peak (n:=n) k l x) := by
  have size : choose k n l x<Block.base^(n*k) := by
    unfold choose
    rw [←sparse_const,sparse_flat]
    apply Nat.and_le_right.trans_lt (Block.lanes_lt _ _)
    intro j
    split
    · exact hl
    · decide
  have read (i : Fin (n*k)) :
      Packed.digit (choose k n l x) i.val=if i.modNat=0 then peak k l x i.divNat else 0 := by
    obtain ⟨⟨w,s⟩,rfl⟩ := finProdFinEquiv.surjective i
    have eq := finProdFinEquiv.symm_apply_apply (w,s)
    rw [show (finProdFinEquiv (w,s)).divNat=w from congrArg Prod.fst eq,
      show (finProdFinEquiv (w,s)).modNat=s from congrArg Prod.snd eq]
    by_cases zero : s=0
    · subst s
      rw [if_pos rfl]
      change Packed.digit _ ((0:Fin k).val+k*w.val)=Packed.digit _ (k*w.val)
      rw [Fin.val_zero,zero_add]
    · rw [if_neg zero,choose,Block.digit_and,sparse_mask n l hl,
        show (finProdFinEquiv (w,s)).modNat=s from congrArg Prod.snd eq,if_neg zero,Nat.and_zero]
  have eq := Packed.decode_vector (n*k) _ size
  simp only [read] at eq
  rw [Block.vector_lanes,←sparse_flat] at eq
  exact_mod_cast eq.symm

theorem sparse_residue {n k : ℕ} (f : Fin n → ℕ) (size : (∑ i,f i)<radix k-1)
    (one : Nat.ModEq (radix k-1) (radix k) 1) : sparse k f%(radix k-1)=∑ i,f i := by
  have hsum (t : Finset (Fin n)) : Nat.ModEq (radix k-1) (∑ i∈t,f i*(radix k)^i.val) (∑ i∈t,f i) := by
    induction t using Finset.induction_on with
    | empty => simp only [Finset.sum_empty];exact Nat.ModEq.rfl
    | @insert i t mem ih =>
      rw [Finset.sum_insert mem,Finset.sum_insert mem]
      apply Nat.ModEq.add _ ih
      simpa only [one_pow,mul_one] using (Nat.ModEq.refl (n:=radix k-1) (f i)).mul (one.pow i.val)
  have h := hsum univ
  change sparse k f%(radix k-1)=(∑ i,f i)%(radix k-1) at h
  exact h.trans (Nat.mod_eq_of_lt size)

end Levine.BookPair.Rectangular
