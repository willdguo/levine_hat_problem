import Levine.GraphSpanKernel

/-! Population counts for rank-three masks. Each stripe selects one bit
per byte. After adding eight stripes each byte counts the set bits in
that byte. Reduction modulo 255 sums those sixteen counts, and a total
of at most 128 makes this an exact count. -/
namespace Levine.GraphCutSpan.ByteSum

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private def lanes : Nat → Nat
  | 0 => 0
  | n+1 => 1 + 256 * lanes n

private def stripe (n x : Nat) := x &&& lanes n

private theorem stripe_succ (n x : Nat) :
    stripe (n+1) x = x % 2 + 256 * stripe n (x >>> 8) := by
  have hi : stripe (n+1) x / 2^8 = stripe n (x >>> 8) := by
    rw [stripe,lanes, Nat.and_div_two_pow, stripe, Nat.shiftRight_eq_div_pow]
    rw [show (1 + 256 * lanes n) / 2^8 = lanes n by omega]
  have lo : stripe (n+1) x % 2^8 = x%2 := by
    rw [stripe, lanes, Nat.and_mod_two_pow, show (1 + 256 * lanes n) % 2^8 = 1 by omega,
      Nat.and_one_is_mod]
    omega
  omega

private def byteWeight (x : Nat) :=
    bit x 0 +
    bit x 1 +
    bit x 2 +
    bit x 3 +
    bit x 4 +
    bit x 5 +
    bit x 6 +
    bit x 7

private theorem byte_ok (x : Nat) : byte x = byteWeight x ∧ byte x ≤ 8 := by
  have table : ∀ t : Fin 256, byte t.val = byteWeight t.val ∧ byte t.val ≤ 8 :=
    by decide +kernel
  have h := table ⟨x%256, Nat.mod_lt _ (by decide)⟩
  have eq : byte (x%256) = byte x := by simp [byte]
  have digit (i : Nat) (small : i < 8) : bit (x%256) i = bit x i := by
    change bit (x%2^8) i = _
    simp only [bit, Nat.testBit_mod_two_pow, decide_eq_true small, Bool.true_and]
  dsimp only at h
  rw [eq] at h
  unfold byteWeight at h ⊢
  simpa only [digit 0 (by decide), digit 1 (by decide), digit 2 (by decide), digit 3 (by decide), digit 4 (by decide), digit 5 (by decide), digit 6 (by decide), digit 7 (by decide)] using h

private def packed (n x : Nat) :=
    stripe n (x >>> 0) +
    stripe n (x >>> 1) +
    stripe n (x >>> 2) +
    stripe n (x >>> 3) +
    stripe n (x >>> 4) +
    stripe n (x >>> 5) +
    stripe n (x >>> 6) +
    stripe n (x >>> 7)

private theorem digit (x i : Nat) : (x >>> i)%2 = bit x i := by
  rw [Nat.shiftRight_eq_div_pow, bit, Nat.testBit_eq_decide_div_mod_eq]
  split
  · exact of_decide_eq_true (by assumption)
  · rename_i miss
    have ne : x / 2^i % 2 ≠ 1 := fun h => miss (decide_eq_true h)
    omega

private theorem packed_succ (n x : Nat) :
    packed (n+1) x = byte x + 256 * packed n (x >>> 8) := by
  rw [(byte_ok x).1]
  unfold packed byteWeight
  simp only [stripe_succ,digit,← Nat.shiftRight_add, Nat.add_comm]
  omega

private theorem count_mod (n x : Nat) : packed n x % 255 = pop n x % 255 := by
  induction n generalizing x with
  | zero => simp [packed, stripe, lanes, pop]
  | succ n ih =>
    rw [packed_succ, pop, Nat.add_mod, Nat.mul_mod, ih, show 256%255=1 by decide, Nat.one_mul,
      Nat.mod_mod, ← Nat.add_mod]

private theorem bound (n x : Nat) : pop n x ≤ 8*n := by
  induction n generalizing x with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    rw [pop]
    have := ih (x >>> 8)
    have b := (byte_ok x).2
    omega

def pop128 (x : Nat) := packed 16 x % 255

theorem pop128_eq (x : Nat) : pop128 x = pop 16 x := by
  have := bound 16 x
  rw [pop128, count_mod, Nat.mod_eq_of_lt (by omega)]

private def sumOver (p : Peaks) (m : Nat) :=
  pop128 (m &&& p.one) + 2 * pop128 (m &&& p.two) +
    4 * pop128 (m &&& p.four) + 8 * pop128 (m &&& p.eight)

def scored (c : Chart 3) (m : Nat) :=
  c.marks.any fun a =>
    decide (5 * (sumOver c.peaks m + pop128 (m &&& a.2)) ≤
      (if a.1.val = 0 then 30 else 32) * pop128 m)

theorem scored_eq (c : Chart 3) (m : Nat) : scored c m = c.scored m := by
  simp only [scored, sumOver, pop128_eq]
  rfl

end Levine.GraphCutSpan.ByteSum
