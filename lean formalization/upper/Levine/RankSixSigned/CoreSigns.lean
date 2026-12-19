import Levine.RankSixSigned.HubSigns
import Levine.SignedStarBridge

/-! On the eleven page edges there are only 64 sign patterns modulo
affine characters. The four remaining edge signs are unrestricted. -/

namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus GradientMask
open GradientOrientation GradientMixture GradientDistance CensusOrientation

set_option maxHeartbeats 1500000
set_option maxRecDepth 65536

def key64 (u : Fin 64) : Fin 1024 :=
  ⟨u.val % 32 + 64 * (u.val / 32), by omega⟩

private def reflectKey (z : Fin 1024) := z.val.testBit 8

private def shortKey (z : Fin 1024) : Fin 64 :=
  let y := if reflectKey z then z.val ^^^ 1008 else z.val
  ⟨y % 32 + 32 * ((y / 64) % 2), by omega⟩

private def correction (z : Fin 1024) : Four := if reflectKey z then pointOfNat 8 else 0

private def reverseSign (z : Fin 1024) : Bit := if reflectKey z then 1 else 0

open GradientPackedTable (xorIndex)
open private position_add from Levine.GradientPackedTable

private def delta (b : Bool) (n : Fin 8) : Fin 1024 :=
  ⟨((if b then 1008 else 0) ^^^ ((n.val % 2) * 32 +
    ((n.val / 2) % 2) * 128 + (n.val / 4) * 512)) % 1024,Nat.mod_lt _ (by decide)⟩

private def remKey (z : Fin 1024) : Fin 8 :=
  let y := if reflectKey z then z.val ^^^ 1008 else z.val
  ⟨((y / 32) % 2 + (y / 128) % 2 * 2 + (y / 512) % 2 * 4) % 8,
    Nat.mod_lt _ (by decide)⟩

set_option maxHeartbeats 0 in
private theorem split_key : ∀ z : Fin 1024,
    key64 (shortKey z) = xorIndex z (delta (reflectKey z) (remKey z)) := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem delta_read : ∀ b : Bool, ∀ n : Fin 8, ∀ u : Fin 15, u ∉ free →
    bitRepresentative (delta b n) (numbered u) =
    phase (if b then pointOfNat 8 else 0) (if b then 1 else 0) (numbered u) := by
  decide +kernel

private theorem shorten (z : Fin 1024) (u : Fin 15) (hu : u ∉ free) :
    bitRepresentative (key64 (shortKey z)) (numbered u) =
    bitRepresentative z (numbered u) + phase (correction z) (reverseSign z) (numbered u) := by
  rw [split_key,position_add,delta_read _ _ u hu]
  rfl

theorem core_cover (o : Point → Bit) :
    ∃ (u : Fin 64) (t : Four) (d : Bit), ∀ v : Fin 15, v ∉ free →
      bitRepresentative (key64 u) (numbered v) = o (numbered v) + phase t d (numbered v) := by
  obtain ⟨z,t,d,h⟩ := bits_cover o
  refine ⟨shortKey z,t+correction z,d+reverseSign z,fun v hv => ?_⟩
  rw [shorten z v hv, h, phase, phase, dot_add]
  abel

end Levine.RankSixSigned
