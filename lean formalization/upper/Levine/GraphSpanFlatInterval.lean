import Levine.GraphSpanFlat

/-! Binary subspaces represented by masks. For a search node with current
span U and all possible further stars in U + ⟨a,b⟩, the complete span is
one of at most five subspaces. These lemmas cover up to eight address
bits, including the rank-three and rank-four physical charts. -/
namespace Levine.GraphCutSpan.Kernel.Interval

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private def part (x : Nat) : Nat → Nat
  | 0 => 0
  | j+1 => if x.testBit j then (2^j) ^^^ part x j else part x j

private theorem parts : ∀ x : Fin 256, part x.val 11 = x.val := by decide +kernel
private theorem active : ∀ (x : Fin 256) (j : Fin 11), x.val.testBit j.val = true → j.val < 8 :=
  by decide +kernel

private theorem switch : ∀ (j : Fin 8) (i : Fin 256),
    let k := j.val
    let d := 2^k
    let a := (highMask k).testBit i.val
    let b := (lowMask k).testBit i.val
    (a = true ∧ b = false ∧ d ≤ i.val ∧ i.val - d = (i.val ^^^ d)) ∨
    (a = false ∧ b = true ∧ d + i.val = (i.val ^^^ d)) := by decide +kernel

private theorem swap_read (j i m : Nat) (hj : j < 8) (hi : i < 256) :
    (swap j m).testBit i = m.testBit (i ^^^ (2^j)) := by
  rw [swap, Nat.testBit_or, Nat.testBit_and, Nat.testBit_and, Nat.testBit_shiftLeft,
    Nat.testBit_shiftRight]
  rcases switch ⟨j,hj⟩ ⟨i,hi⟩ with ⟨a,b,d,e⟩ | ⟨a,b,e⟩
  · dsimp only at a b d e
    simp [a,b,d,e]
  · dsimp only at a b e
    simp [a,b,e]

private theorem force (n : Nat) (f : Nat → Nat) : withNat n f = f n := by cases n <;> rfl

private theorem shift_read (x : Fin 256) (m k : Nat) (hk : k ≤ 11) (i : Nat) (hi : i < 256) :
    (shift x.val m k).testBit i = m.testBit (i ^^^ part x.val k) := by
  induction k generalizing i with
  | zero => simp [shift,part]
  | succ k ih =>
    rw [shift,part]
    by_cases yes : x.val.testBit k = true
    · have small : k < 8 := active x ⟨k,hk⟩ yes
      have d : 2^k < 2^8 := Nat.pow_lt_pow_right (by decide) small
      rw [if_pos yes, if_pos yes, force, swap_read k i _ small hi,
        ih (by omega) _ (Nat.xor_lt_two_pow hi d), Nat.xor_assoc]
    · rw [if_neg yes, if_neg yes, ih (by omega) _ hi]


private theorem top_block : ∀ (d : Fin 9) (j : Fin 8), j.val < d.val →
    (highMask j.val &&& (2^(2^d.val + 2^j.val)-1)) < 2^(2^d.val) := by decide +kernel

private theorem swap_bound {d j m : Nat} (hd : d ≤ 8) (hj : j < d) (hm : m < 2^(2^d)) :
    swap j m < 2^(2^d) := by
  apply Nat.or_lt_two_pow
  · have sm : m <<< (2^j) < 2^(2^d + 2^j) := by
      rw [Nat.shiftLeft_eq, Nat.pow_add]
      exact Nat.mul_lt_mul_of_pos_right hm (Nat.two_pow_pos _)
    calc
      _ = (m <<< (2^j)) &&& (highMask j &&& (2^(2^d + 2^j)-1)) := by
        rw [Nat.and_comm (highMask j), ← Nat.and_assoc, Nat.and_two_pow_sub_one_of_lt_two_pow sm]
      _ ≤ _ := Nat.and_le_right
      _ < _ := top_block ⟨d, by omega⟩ ⟨j, by omega⟩ hj
  · exact Nat.lt_of_le_of_lt Nat.and_le_left (Nat.lt_of_le_of_lt (Nat.shiftRight_le _ _) hm)

private theorem shift_bound {d x m : Nat} (hd : d ≤ 8) (hx : x < 2^d) (hm : m < 2^(2^d)) (k : Nat) :
    shift x m k < 2^(2^d) := by
  induction k with
  | zero => exact hm
  | succ k ih =>
    rw [shift]
    split
    · rename_i use
      have h : k < d := by
        by_cases low : k < d
        · exact low
        have off := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx
          (Nat.pow_le_pow_right (by decide) (Nat.le_of_not_lt low)))
        simp [off] at use
      rw [force]
      exact swap_bound hd h ih
    · exact ih

def grow (m x : Nat) := m ||| shift x m 11

def Subset (a b : Nat) := ∀ i, a.testBit i = true → b.testBit i = true

structure Space (d m : Nat) : Prop where
  small : m < 2^(2^d)
  add : ∀ x y, m.testBit x = true → m.testBit y = true → m.testBit (x ^^^ y) = true

theorem Subset.trans {a b c : Nat} (h : Subset a b) (k : Subset b c) : Subset a c :=
  fun i hi => k i (h i hi)

theorem Subset.antisymm {a b : Nat} (h : Subset a b) (k : Subset b a) : a = b := by
  apply Nat.eq_of_testBit_eq
  intro i
  cases ha : a.testBit i with
  | true => exact (h i ha).symm
  | false =>
    cases hb : b.testBit i with
    | false => rfl
    | true => rw [k i hb] at ha; contradiction

theorem Space.index {d m i : Nat} (h : Space d m) (hit : m.testBit i = true) : i < 2^d := by
  by_cases low : i < 2^d
  · exact low
  have off := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le h.small
    (Nat.pow_le_pow_right (by decide) (Nat.le_of_not_lt low)))
  simp [off] at hit

theorem initial (d : Nat) : Space d 1 := by
  have nz := Nat.two_pow_pos d
  refine ⟨Nat.one_lt_two_pow (by omega),?_⟩
  intro x y a b
  have zero (i : Nat) : (1:Nat).testBit i = decide (i=0) := by
    change (2^0:Nat).testBit i = _
    rw [Nat.testBit_two_pow]
    simp [eq_comm]
  simp [zero] at a b
  simp [a,b,zero]

theorem includes (m x : Nat) : Subset m (grow m x) := by
  intro i h
  simp [grow, Nat.testBit_or, h]

private theorem large {d i : Nat} (hd : d ≤ 8) (h : i < 2^d) : i < 256 :=
  Nat.lt_of_lt_of_le h (Nat.pow_le_pow_right (by decide : (2:Nat)>0) hd)

theorem read {d x i : Nat} (m : Nat) (hd : d ≤ 8) (hx : x < 2^d) (hi : i < 2^d) :
    (grow m x).testBit i = true ↔ m.testBit i = true ∨ m.testBit (i ^^^ x) = true := by
  let u : Fin 256 := ⟨x,large hd hx⟩
  rw [grow, Nat.testBit_or, Bool.or_eq_true]
  have eq := shift_read u m 11 (by decide) i (large hd hi)
  rw [parts] at eq
  rw [eq]

theorem space_grow {d m x : Nat} (hd : d ≤ 8) (h : Space d m) (hx : x < 2^d) :
    Space d (grow m x) := by
  have size : grow m x < 2^(2^d) := Nat.or_lt_two_pow h.small (shift_bound hd hx h.small 11)
  refine ⟨size,?_⟩
  intro i j hi hj
  have small (k) (hk : (grow m x).testBit k = true) : k < 2^d := by
    by_cases low : k < 2^d
    · exact low
    have off := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le size
      (Nat.pow_le_pow_right (by decide) (Nat.le_of_not_lt low)))
    simp [off] at hk
  have si := small i hi
  have sj := small j hj
  rw [read m hd hx si] at hi
  rw [read m hd hx sj] at hj
  rw [read m hd hx (Nat.xor_lt_two_pow si sj)]
  rcases hi with a | a <;> rcases hj with b | b
  · exact Or.inl (h.add _ _ a b)
  · exact Or.inr (by rw [Nat.xor_assoc]; exact h.add _ _ a b)
  · exact Or.inr (by rw [Nat.xor_comm i j, Nat.xor_assoc]; exact h.add _ _ b a)
  · left
    have eq : i ^^^ x ^^^ (j ^^^ x) = i ^^^ j := by
      rw [Nat.xor_comm j x, Nat.xor_assoc, ← Nat.xor_assoc x, Nat.xor_self, Nat.zero_xor]
    exact eq ▸ h.add _ _ a b

theorem diff {d w i a : Nat} (h : Space d w) (hi : w.testBit i = true)
    (hs : w.testBit (i ^^^ a) = true) : w.testBit a = true := by
  have eq := h.add _ _ hi hs
  rwa [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor] at eq

theorem lift {d m w a : Nat} (hd : d ≤ 8) (sm : Space d m) (sw : Space d w)
    (lo : Subset m w) (ha : w.testBit a = true) : Subset (grow m a) w := by
  intro i hi
  have sa := sw.index ha
  rcases (read m hd sa ((space_grow hd sm sa).index hi)).mp hi with old | next
  · exact lo _ old
  · have plus := sw.add _ _ (lo _ next) ha
    rwa [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero] at plus

theorem dichotomy {d m w a : Nat} (hd : d ≤ 8) (sm : Space d m) (sw : Space d w)
    (sa : a < 2^d) (lo : Subset m w) (hi : Subset w (grow m a)) :
    w = m ∨ w = grow m a := by
  by_cases ha : w.testBit a = true
  · exact Or.inr (hi.antisymm (lift hd sm sw lo ha))
  · left
    refine Subset.antisymm ?_ lo
    intro i hit
    rcases (read m hd sa (sw.index hit)).mp (hi _ hit) with old | next
    · exact old
    · exact (ha (diff sw hit (lo _ next))).elim

/-- The interval from U to U + ⟨a,b⟩ has at most five elements. This
includes the case where the two cosets are dependent modulo U. -/
theorem five {d m w a b : Nat} (hd : d ≤ 8) (sm : Space d m) (sw : Space d w)
    (sa : a < 2^d) (sb : b < 2^d) (lo : Subset m w) (hi : Subset w (grow (grow m a) b)) :
    w = m ∨ w = grow m a ∨ w = grow m b ∨ w = grow m (a ^^^ b) ∨ w = grow (grow m a) b := by
  have locate (i : Nat) (hit : w.testBit i = true) :
      m.testBit i = true ∨ m.testBit (i ^^^ a) = true ∨ m.testBit (i ^^^ b) = true ∨
        m.testBit (i ^^^ (a ^^^ b)) = true := by
    have si := sw.index hit
    have h := hi _ hit
    rw [read _ hd sb si, read m hd sa si,
      read m hd sa (Nat.xor_lt_two_pow si sb), Nat.xor_assoc, Nat.xor_comm b a] at h
    exact or_assoc.mp h
  by_cases ha : w.testBit a = true
  · have low := lift hd sm sw lo ha
    rcases dichotomy hd (space_grow hd sm sa) sw sb low hi with e | e
    · exact Or.inr (Or.inl e)
    · exact Or.inr (Or.inr (Or.inr (Or.inr e)))
  by_cases hb : w.testBit b = true
  · refine Or.inr (Or.inr (Or.inl (Subset.antisymm ?_ (lift hd sm sw lo hb))))
    intro i hit
    apply (read m hd sb (sw.index hit)).mpr
    rcases locate i hit with e | e | e | e
    · exact Or.inl e
    · exact (ha (diff sw hit (lo _ e))).elim
    · exact Or.inr e
    · have both := diff sw hit (lo _ e)
      rw [Nat.xor_comm] at both
      exact (ha (diff sw hb both)).elim
  have sc := Nat.xor_lt_two_pow sa sb
  have low : Subset w (grow m (a ^^^ b)) := by
    intro i hit
    apply (read m hd sc (sw.index hit)).mpr
    rcases locate i hit with e | e | e | e
    · exact Or.inl e
    · exact (ha (diff sw hit (lo _ e))).elim
    · exact (hb (diff sw hit (lo _ e))).elim
    · exact Or.inr e
  rcases dichotomy hd sm sw sc lo low with e | e
  · exact Or.inl e
  · exact Or.inr (Or.inr (Or.inr (Or.inl e)))

end Levine.GraphCutSpan.Kernel.Interval
