import Levine.RecoveredPhysicalVerifiedParts.Rank6AfterD20261224_1900
import Levine.ChartWalshData.SignedPivot6_440

namespace Levine.RecoveredPhysicalVerified.Rank6AfterD20261226_0600
open MiddleRankIndex (Verified)
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
set_option profiler true
set_option exponentiation.threshold 2048

private def oldMask : Nat := 0x108001401204200a0080101010000000000e0400400c01010d0e00822100400910000020000004008000008121001000010638030400c2001040230000000010000004000000004080800c0c040000100
private def deltaMask : Nat := 0x100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
private def newMask : Nat := 0x108001401204200a0080101010000000000e0400400c01010d1e00822100400910000020000004008000008121001000010638030400c2001040230000000010000004000000004080800c0c040000100

private theorem eqOfQR {a b m : Nat} (hq : a / m = b / m)
    (hr : a % m = b % m) : a = b := by
  calc
    a = m * (a / m) + a % m := (Nat.div_add_mod a m).symm
    _ = m * (b / m) + b % m := by rw [hq, hr]
    _ = b := Nat.div_add_mod b m

private theorem midUnion : (0x108001401204200a0080101010000000000e0400400c01010d0 : Nat) ||| 0x1 = 0x108001401204200a0080101010000000000e0400400c01010d1 := by
  apply eqOfQR (m := 2 ^ 1)
  · rw [Nat.or_div_two_pow]
    rw [show (0x108001401204200a0080101010000000000e0400400c01010d0 : Nat) / 2 ^ 1 = 0x84000a00902100500400808080000000007020020060080868 by decide +kernel,
        show (0x1 : Nat) / 2 ^ 1 = 0 by decide +kernel,
        show (0x108001401204200a0080101010000000000e0400400c01010d1 : Nat) / 2 ^ 1 = 0x84000a00902100500400808080000000007020020060080868 by decide +kernel] <;> simp only [Nat.or_zero]
  · rw [Nat.or_mod_two_pow]
    rw [show (0x108001401204200a0080101010000000000e0400400c01010d0 : Nat) % 2 ^ 1 = 0x0 by decide +kernel,
        show (0x1 : Nat) % 2 ^ 1 = 0x1 by decide +kernel,
        show (0x108001401204200a0080101010000000000e0400400c01010d1 : Nat) % 2 ^ 1 = 0x1 by decide +kernel]
    decide +kernel

private theorem exactUnion : oldMask ||| deltaMask = newMask := by
  apply eqOfQR (m := 2 ^ 440)
  · rw [Nat.or_div_two_pow]
    rw [show oldMask / 2 ^ 440 = 0x108001401204200a0080101010000000000e0400400c01010d0 by decide +kernel,
        show deltaMask / 2 ^ 440 = 0x1 by decide +kernel,
        show newMask / 2 ^ 440 = 0x108001401204200a0080101010000000000e0400400c01010d1 by decide +kernel]
    exact midUnion
  · rw [Nat.or_mod_two_pow]
    rw [show oldMask % 2 ^ 440 = 0xe00822100400910000020000004008000008121001000010638030400c2001040230000000010000004000000004080800c0c040000100 by decide +kernel,
        show deltaMask % 2 ^ 440 = 0 by decide +kernel,
        show newMask % 2 ^ 440 = 0xe00822100400910000020000004008000008121001000010638030400c2001040230000000010000004000000004080800c0c040000100 by decide +kernel] <;> simp only [Nat.or_zero]

private theorem deltaLiteral : ((2 ^ 440 ||| 0) : Nat) = deltaMask := by
  simp only [Nat.or_zero] <;> decide +kernel

private def delta : Verified 6 := Verified.ofList [
  Verified.single (r := 6) (k := 440) ChartWalshPrice.SignedPivot6_440.checked]

private theorem deltaBits : delta.bits = deltaMask := by
  change ((2 ^ 440 ||| 0) : Nat) = deltaMask
  exact deltaLiteral

private def computedRank6 : Verified 6 := Verified.union Levine.RecoveredPhysicalVerified.Rank6AfterD20261224_1900.rank6 delta

private theorem bitsRank6 : computedRank6.bits = 0x108001401204200a0080101010000000000e0400400c01010d1e00822100400910000020000004008000008121001000010638030400c2001040230000000010000004000000004080800c0c040000100 := by
  change oldMask ||| delta.bits = newMask
  calc
    oldMask ||| delta.bits = oldMask ||| deltaMask :=
      congrArg (fun x : Nat => oldMask ||| x) deltaBits
    _ = newMask := exactUnion

def rank6 : Verified 6 := ⟨0x108001401204200a0080101010000000000e0400400c01010d1e00822100400910000020000004008000008121001000010638030400c2001040230000000010000004000000004080800c0c040000100, by
  intro k h
  apply computedRank6.sound
  rw [bitsRank6]
  exact h⟩

private def oldRows : List ℕ := ([8, 30, 38, 39, 46, 47, 59, 67, 74, 110, 136, 172, 173, 177, 186, 192, 205, 210, 211, 222, 228, 229, 239, 240, 241, 245, 246, 252, 272, 284, 289, 292, 299, 323, 334, 361, 384, 388, 391, 402, 412, 417, 421, 427, 437, 438, 439, 444, 446, 447, 452, 460, 470, 471, 482, 494, 501, 502, 503, 544, 552, 560, 571, 581, 583, 593, 598, 605, 608, 618, 620, 635, 640] : List ℕ)
private def deltaRows : List ℕ := ([440] : List ℕ)
private def newRows : List ℕ := ([8, 30, 38, 39, 46, 47, 59, 67, 74, 110, 136, 172, 173, 177, 186, 192, 205, 210, 211, 222, 228, 229, 239, 240, 241, 245, 246, 252, 272, 284, 289, 292, 299, 323, 334, 361, 384, 388, 391, 402, 412, 417, 421, 427, 437, 438, 439, 440, 444, 446, 447, 452, 460, 470, 471, 482, 494, 501, 502, 503, 544, 552, 560, 571, 581, 583, 593, 598, 605, 608, 618, 620, 635, 640] : List ℕ)

private def oldChunk0 : List ℕ := ([8, 30, 38, 39, 46, 47, 59, 67, 74, 110, 136, 172, 173, 177, 186, 192, 205, 210, 211, 222, 228, 229, 239, 240, 241, 245, 246, 252, 272, 284, 289, 292, 299, 323, 334, 361, 384, 388, 391, 402, 412, 417, 421, 427, 437, 438, 439] : List ℕ)
private def oldChunk1 : List ℕ := ([444, 446, 447, 452, 460, 470, 471, 482, 494, 501, 502, 503, 544, 552, 560, 571, 581, 583, 593, 598, 605, 608, 618, 620, 635, 640] : List ℕ)

private theorem rowsCover {k : ℕ} (hk : k ∈ newRows) :
    k ∈ oldRows ∨ k ∈ deltaRows := by
  have hnew : newRows = (oldChunk0 ++ (([440] : List ℕ) ++ oldChunk1)) := rfl
  have hold : oldRows = (oldChunk0 ++ oldChunk1) := rfl
  have hdelta : deltaRows = ([440] : List ℕ) := rfl
  rw [hnew] at hk
  rw [hold, hdelta]
  rcases List.mem_append.mp hk with h | hk
  · exact Or.inl (List.mem_append.mpr (Or.inl h))
  rcases List.mem_append.mp hk with h | hk
  · exact Or.inr (h)
  exact Or.inl (List.mem_append.mpr (Or.inr (hk)))

private theorem acceptedDelta : deltaRows.all delta.bits.testBit = true := by
  change ([440] : List ℕ).all (fun k => ((2 ^ 440 ||| 0) : Nat).testBit k) = true
  simp only [List.all_cons, List.all_nil, Nat.testBit_or, Nat.testBit_two_pow,
    Nat.zero_testBit] <;> decide +kernel

theorem acceptedRank6 : ([8, 30, 38, 39, 46, 47, 59, 67, 74, 110, 136, 172, 173, 177, 186, 192, 205, 210, 211, 222, 228, 229, 239, 240, 241, 245, 246, 252, 272, 284, 289, 292, 299, 323, 334, 361, 384, 388, 391, 402, 412, 417, 421, 427, 437, 438, 439, 440, 444, 446, 447, 452, 460, 470, 471, 482, 494, 501, 502, 503, 544, 552, 560, 571, 581, 583, 593, 598, 605, 608, 618, 620, 635, 640] : List ℕ).all rank6.bits.testBit = true := by
  change newRows.all rank6.bits.testBit = true
  apply List.all_eq_true.mpr
  intro k hk
  have hm : k ∈ oldRows ∨ k ∈ deltaRows := rowsCover hk
  have hold : oldRows.all Levine.RecoveredPhysicalVerified.Rank6AfterD20261224_1900.rank6.bits.testBit = true :=
    Levine.RecoveredPhysicalVerified.Rank6AfterD20261224_1900.acceptedRank6
  change (0x108001401204200a0080101010000000000e0400400c01010d1e00822100400910000020000004008000008121001000010638030400c2001040230000000010000004000000004080800c0c040000100 : Nat).testBit k = true
  rw [← bitsRank6]
  change (Levine.RecoveredPhysicalVerified.Rank6AfterD20261224_1900.rank6.bits ||| delta.bits).testBit k = true
  rw [Nat.testBit_or, Bool.or_eq_true]
  rcases hm with ho | hd
  · exact Or.inl ((List.all_eq_true.mp hold) k ho)
  · exact Or.inr ((List.all_eq_true.mp acceptedDelta) k hd)

end Levine.RecoveredPhysicalVerified.Rank6AfterD20261226_0600
