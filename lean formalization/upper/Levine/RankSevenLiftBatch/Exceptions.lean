import Levine.RankSevenLiftBatch.Sound

/-! Permit a packed Walsh search to leave individual lifts for a second
test. Each exception must pass that test on the very same path. The
exception indices need not be sorted or distinct. -/
namespace Levine.RankSeven.LiftBatch
open ChartWalsh
open Fifteen (meter)
open private repeated flag_bit join_cons from Levine.RankSevenLiftBatch.Join
open private total_lt paid_of_good from Levine.RankSevenLiftBatch.Sound

namespace Exceptions

def mask : List ℕ → ℕ
  | [] => 0
  | i :: is => (1 <<< (256*i+31)) ||| mask is

private theorem marked (is : List ℕ) (i : ℕ) (yes : (mask is).testBit (256*i+31) = true) :
    i ∈ is := by
  induction is with
  | nil => simp [mask] at yes
  | cons a as ih =>
    rw [mask, Nat.testBit_or, Bool.or_eq_true, Nat.shiftLeft_eq, one_mul, Nat.testBit_two_pow] at yes
    rcases yes with yes | yes
    · exact List.mem_cons.mpr (.inl (by simp at yes; omega))
    · exact List.mem_cons_of_mem _ (ih yes)

/-- Decode an index in a concatenation of blocks of width `w`. -/
def pick (w : ℕ) : List ℕ → ℕ → ℕ × ℕ
  | [], _ => (0,0)
  | a::as, i => if i < w then (a,i) else pick w as (i-w)

def follow (cs : List ℕ) : ℕ → ℕ → List ℕ → List ℕ
  | 0, _, path => path
  | n+1, i, path =>
    let step := pick (cs.length^n) cs i
    follow cs n step.2 (step.1::path)

private theorem slot (w : ℕ) (cs : List ℕ) (f : ℕ → ℕ)
    (lt : ∀ a ∈ cs, f a < 2^(256*w)) (a : ℕ) (ha : a ∈ cs) (i : ℕ) (hi : i < w) :
    ∃ k < w*cs.length, pick w cs k = (a,i) ∧
      ∀ j : Fin 7, (join w f cs).testBit (256*k+31+32*j.val) =
        (f a).testBit (256*i+31+32*j.val) := by
  induction cs with
  | nil => simp at ha
  | cons b bs ih =>
    have head := lt b (by simp)
    rw [List.length_cons, Nat.mul_succ, join_cons]
    rcases List.mem_cons.mp ha with rfl | hb
    · refine ⟨i,by omega,by simp [pick, hi],?_⟩
      intro j
      rw [Nat.testBit_two_pow_mul_add _ head, if_pos (by omega)]
    · obtain ⟨k,hk,eq,bits⟩ := ih (fun c hc => lt c (List.mem_cons_of_mem _ hc)) hb
      refine ⟨k+w,by omega,?_,?_⟩
      · simp [pick, eq]
      · intro j
        rw [Nat.testBit_two_pow_mul_add _ head, if_neg (by omega),
          show 256*(k+w)+31+32*j.val-256*w = 256*k+31+32*j.val by omega]
        exact bits j

def test (p : FourSubspaces.Index) (n x : ℕ) (is : List ℕ) : Bool :=
  let required := repeatWord (choices p) meter n
  ((flags x ||| mask is) &&& required) == required

def accept (bank : PriceBank) (p : FourSubspaces.Index) (other : List ℕ → Bool) (path : List ℕ) :=
  paid bank p path || other path

private theorem descend (bank : PriceBank) (p : FourSubspaces.Index)
    (other : List ℕ → Bool) (n : ℕ) (path : List ℕ)
    (ok : ∀ i < (choices p).length^n,
      (∃ j : Fin 7, (total bank p n path).testBit (256*i+31+32*j.val) = true) ∨
      other (follow (choices p) n i path) = true) :
    visit p (accept bank p other) n path = true := by
  induction n generalizing path with
  | zero =>
    rw [visit, accept, Bool.or_eq_true]
    rcases ok 0 (by simp) with hit | extra
    · left
      apply paid_of_good
      intro i hi
      rwa [show i = 0 by omega]
    · exact .inr extra
  | succ n ih =>
    rw [visit, Bool.or_eq_true]
    refine .inr (List.all_eq_true.mpr fun a ha => ih _ ?_)
    intro i hi
    obtain ⟨k, hk, atIndex, bits⟩ := slot ((choices p).length^n) (choices p)
      (fun b => total bank p n (b::path)) (fun _ _ => total_lt ..) a ha i hi
    rw [← pow_succ] at hk
    rcases ok k hk with ⟨j,hit⟩ | extra
    · rw [total_succ, bits j] at hit
      exact .inl ⟨j,hit⟩
    · rw [follow, atIndex] at extra
      exact .inr extra

theorem visit_of_test (bank : PriceBank) (p : FourSubspaces.Index)
    (other : List ℕ → Bool) (n : ℕ) (path is : List ℕ)
    (checked : test p n (total bank p n path) is = true)
    (rest : is.all (fun i => other (follow (choices p) n i path)) = true) :
    visit p (accept bank p other) n path = true := by
  apply descend
  intro i hi
  have eq := congrArg (fun x : ℕ => x.testBit (256*i+31)) (beq_iff_eq.mp checked)
  dsimp only at eq
  simp only [Nat.testBit_and, Nat.testBit_or, (repeated _ n).2 i hi, Bool.and_true,
    Bool.or_eq_true] at eq
  rcases eq with hit | extra
  · exact .inl (flag_bit _ _ hit)
  · exact .inr (List.all_eq_true.mp rest i (marked is i extra))

end Exceptions
end Levine.RankSeven.LiftBatch
