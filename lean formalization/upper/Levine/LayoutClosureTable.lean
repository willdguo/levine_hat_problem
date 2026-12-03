import Levine.LayoutClosure
import Mathlib.Data.Nat.Bitwise

/-! A bit at position `c` represents the set of closed edges `c`.
The disjointness sets are built by doubling a binary table. Intersecting
the fifteen necessary edge conditions certifies all prefixes at once. -/
namespace Levine.LayoutClosure

def disjointCases : ℕ → ℕ → ℕ
  | 0,_ => 1
  | n+1,w => let a := disjointCases n w
             2^(2^n) * (if w.testBit n then 0 else a) + a

private theorem lengthStep (n : ℕ) : 2^(2^(n+1)) = 2^(2^n)*2^(2^n) := by
  rw [show 2^(n+1)=2^n+2^n by rw [pow_succ]; omega, pow_add]

private theorem bound (n w : ℕ) : disjointCases n w < 2^(2^n) := by
  induction n with
  | zero => change 1 < 2; decide
  | succ n ih =>
    let a := disjointCases n w
    let b := 2^(2^n)
    let u := if w.testBit n then 0 else a
    have hu : u < b := by dsimp only [u]; split; exact Nat.two_pow_pos _; exact ih
    rw [lengthStep]
    change b*u+a<b*b
    calc b*u+a < b*u+b := Nat.add_lt_add_left ih _
         _ = b*(u+1) := by rw [Nat.mul_succ]
         _ ≤ b*b := Nat.mul_le_mul_left _ hu

private theorem or_zero (a b : ℕ) : a ||| b = 0 ↔ a = 0 ∧ b = 0 := by
  constructor
  · intro h
    have bits (t : ℕ) : a.testBit t=false ∧ b.testBit t=false := by
      have e := congrArg (fun n : ℕ => n.testBit t) h
      simpa only [Nat.testBit_or,Nat.zero_testBit,Bool.or_eq_false_iff] using e
    exact ⟨Nat.eq_of_testBit_eq (fun t => by simpa only [Nat.zero_testBit] using (bits t).1),
      Nat.eq_of_testBit_eq (fun t => by simpa only [Nat.zero_testBit] using (bits t).2)⟩
  · rintro ⟨rfl,rfl⟩
    rfl

private theorem high_disjoint (w t n : ℕ) (small : t < 2^n) :
    w &&& (2^n+t)=0 ↔ w.testBit n=false ∧ w &&& t=0 := by
  have write : 2^n+t=2^n ||| t := by simpa only [Nat.mul_one] using Nat.two_pow_add_eq_or_of_lt small 1
  rw [write,Nat.and_or_distrib_left,or_zero,Nat.and_two_pow]
  cases h : w.testBit n <;> simp

theorem disjoint_bit (n w c : ℕ) (small : c < 2^n) :
    (disjointCases n w).testBit c = true ↔ w &&& c = 0 := by
  induction n generalizing c with
  | zero =>
    have hc : c=0 := by simpa using small
    subst c
    simp [disjointCases]
  | succ n ih =>
    rw [disjointCases, Nat.testBit_two_pow_mul_add _ (bound n w)]
    by_cases lo : c < 2^n
    · rw [if_pos lo]
      exact ih c lo
    · rw [if_neg lo]
      let t := c-2^n
      have st : t < 2^n := by dsimp [t]; rw [pow_succ] at small; omega
      have cr : c=2^n+t := by dsimp [t];omega
      rw [show w &&& c = w &&& (2^n+t) from congrArg (fun u => w &&& u) cr,high_disjoint w t n st]
      change (if w.testBit n then 0 else disjointCases n w).testBit t = true ↔ _
      cases w.testBit n <;> simp [ih t st]

def edgeCases (words : List ℕ) (e : Fin 15) :=
  ((2^32768-1) ^^^ disjointCases 15 (2^e.val)) |||
    ((words.filter (fun w => w.testBit e.val)).map (disjointCases 15)).foldr (· ||| ·) 0

def necessary (words : List ℕ) :=
  ((List.finRange 15).map (edgeCases words)).foldr (· &&& ·) (2^32768-1)

def check (words : List ℕ) (table : ℕ) := (necessary words &&& table) == necessary words

private theorem union_at {l : List ℕ} {w c : ℕ} (mem : w∈l) (hit : w.testBit c=true) :
    (l.foldr (· ||| ·) 0).testBit c=true := by
  induction l with
  | nil => contradiction
  | cons a l ih =>
    rw [List.foldr_cons,Nat.testBit_or,Bool.or_eq_true]
    rcases List.mem_cons.mp mem with eq | inside
    · exact Or.inl (eq ▸ hit)
    · exact Or.inr (ih inside)

private theorem inter_at (l : List ℕ) {c : ℕ} (hc : c<32768) (ok : ∀ w∈l,w.testBit c=true) :
    (l.foldr (· &&& ·) (2^32768-1)).testBit c=true := by
  induction l with
  | nil => simp [Nat.testBit_two_pow_sub_one,hc]
  | cons a l ih =>
    rw [List.foldr_cons,Nat.testBit_and,ok a List.mem_cons_self,Bool.true_and]
    exact ih (fun v hv => ok v (List.mem_cons_of_mem a hv))

theorem of_check (words : List ℕ) (table : ℕ) (verified : check words table = true) :
    Sound words table := by
  intro c hc support
  have need : (necessary words).testBit c=true := by
    apply inter_at _ hc
    intro a ha
    obtain ⟨e,_,rfl⟩ := List.mem_map.mp ha
    rw [edgeCases,Nat.testBit_or,Bool.or_eq_true]
    cases flag : c.testBit e.val with
    | false =>
      obtain ⟨w,hw,disjoint,hit⟩ := support e flag
      exact Or.inr (union_at (List.mem_map_of_mem (List.mem_filter.mpr ⟨hw,hit⟩))
        ((disjoint_bit 15 w c hc).mpr disjoint))
    | true =>
      left
      have no : (disjointCases 15 (2^e.val)).testBit c=false := by
        apply Bool.eq_false_iff.mpr
        intro h
        have zero := (disjoint_bit 15 (2^e.val) c hc).mp h
        simp only [Nat.two_pow_and,flag,Bool.toNat_true,Nat.mul_one] at zero
        exact (Nat.two_pow_pos e.val).ne' zero
      simp only [Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true hc,no,Bool.xor_false]
  have h := congrArg (fun w : ℕ => w.testBit c) (beq_iff_eq.mp verified)
  change (necessary words &&& table).testBit c = (necessary words).testBit c at h
  simpa only [Nat.testBit_and,need,Bool.true_and] using h

end Levine.LayoutClosure
