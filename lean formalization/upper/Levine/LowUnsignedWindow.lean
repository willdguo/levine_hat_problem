/-! Adjacent checked intervals can be assembled without re-evaluating
any arithmetic in an interval that has already been checked. -/
namespace Levine.LowUnsigned

def window (check : Nat → Bool) (first size : Nat) :=
  (List.range size).all (fun d => check (first+d))

def Covers (check : Nat → Bool) (first size : Nat) : Prop :=
  ∀ i, first≤i → i<first+size → check i=true

theorem covers_checked {check : Nat → Bool} {first size : Nat}
    (h : window check first size=true) : Covers check first size := by
  intro i hi hj
  have mem : i-first∈List.range size := List.mem_range.mpr (by omega)
  have eq := List.all_eq_true.mp h _ mem
  simpa only [Nat.add_sub_of_le hi] using eq

theorem covers_join {check : Nat → Bool} {first left right : Nat}
    (a : Covers check first left) (b : Covers check (first+left) right) :
    Covers check first (left+right) := by
  intro i hi hj
  by_cases h : i<first+left
  · exact a i hi h
  · exact b i (by omega) (by omega)

end Levine.LowUnsigned
