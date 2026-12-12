import Levine.ChartWalshTree
import Levine.PhysicalFourierBounds

/-! A tail coordinate on the annihilator is a linear function of the four
simplex bits: modulo the physical cut space its unit vector is a simplex
vector. A branch chooses this linear function on the current syndrome image. -/
namespace Levine.ChartWalsh
open Anchor Quotient QuotientBridge RankSeven RankSeven.Ambient RankEight.Fourier
open scoped BigOperators Classical

theorem syndrome_code {r : ℕ} (z : Cube (r+4)) : encode z % 16 = (syndrome (r:=r) z).val := by
  let s : Fin 16 := ⟨encode z % 16, Nat.mod_lt _ (by decide)⟩
  have b (j : Fin 4) : s.val.testBit j.val = decide (z (lowIndex r j) ≠ 0) := by
    change ((encode z) % 2^4).testBit j.val = _
    rw [Nat.testBit_mod_two_pow, decide_eq_true j.isLt, Bool.true_and]
    exact encode_testBit z (lowIndex r j)
  have val (a : Bit) : (if decide (a≠0) then (1:Bit) else 0) = a :=
    (by decide : ∀ t : Bit, (if decide (t≠0) then (1:Bit) else 0) = t) a
  have e : pointOfNat s.val = low z := Prod.ext
    (funext fun j => (congrArg (fun t : Bool => if t then (1:Bit) else 0) (b j.castSucc)).trans (val _))
    ((congrArg (fun t : Bool => if t then (1:Bit) else 0) (b 3)).trans (val _))
  exact congrArg Fin.val ((code_point s).symm.trans (congrArg fourCode e))

def Matches {r : ℕ} (T : Submodule Bit (Cube (r+4))) (path : List ℕ) : Prop :=
  ∀ z : orthogonal T, encode z.val % 2^(4+path.length)  = prefixCode (syndrome (r:=r) z.val) path

theorem empty_matches {r : ℕ} (T : Submodule Bit (Cube (r+4))) : Matches T [] :=
  fun z => syndrome_code z.val

private theorem dir_read : ∀ a s : Fin 16,
    (direction a).testBit s.val = decide (FourSubspaces.functional s (pointOfNat a.val) ≠ 0) := by
  decide +kernel

private theorem next_mod (w k : ℕ) : w % 2^(k+1) =
    w % 2^k + (if w.testBit k then 2^k else 0) := by
  rw [Nat.mod_pow_succ, Nat.testBit_eq_decide_div_mod_eq]
  by_cases h : w / 2^k % 2 = 1
  · simp [h]
  · have z : w / 2^k % 2 = 0 := by omega
    simp [z]

theorem extend {r : ℕ} (T : Submodule Bit (Cube (r+4)))
    (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p)
    (path : List ℕ) (h : Matches T path) (short : path.length < r) :
    ∃ a ∈ choices p, Matches T (a::path) := by
  classical
  let j : Fin (r+4) := ⟨4 + path.length, by omega⟩
  have hx : GraphicMinor.coordinate j ∈ T ⊔ LinearMap.range (formal r) := by simp [cover]
  obtain ⟨x, hx, _, ⟨v, rfl⟩, decomp⟩ := Submodule.mem_sup.mp hx
  let a := fourCode v
  refine ⟨_, choice_mem p a, fun z => ?_⟩
  let s := syndrome (r:=r) z.val
  have atCoord := congrArg (pairing z.val) decomp
  rw [map_add, (mem_orthogonal T z.val).mp z.property x hx, zero_add, pairing_coordinate] at atCoord
  have read : FourSubspaces.functional s v = z.val j := by
    rw [← syndrome_restriction (r:=r) z.val]
    exact atCoord
  have member : s ∈ Spectrum.syndromes p := image ▸ Finset.mem_image.mpr ⟨z, Finset.mem_univ _, rfl⟩
  have yes : FourSubspaces.has p s = true := (Finset.mem_filter.mp member).2
  have bit : (direction a &&& (FourSubspaces.masks[p.val]?.getD 0)).testBit s.val =
      (encode z.val).testBit j.val := by
    rw [Nat.testBit_and, show (FourSubspaces.masks[p.val]?.getD 0).testBit s.val = true from yes,
      Bool.and_true, dir_read, point_code, read, encode_testBit]
  change encode z.val % 2^((4+path.length)+1) =
    prefixCode s path + (if (direction a &&& (FourSubspaces.masks[p.val]?.getD 0)).testBit s.val
                     then 2^(4+path.length) else 0)
  rw [next_mod, h z, bit]

/-- For any leaf reached by the actual lift, the coefficient sum at its
sixteen prefix bounds is a lower bound on the physical sum after normalization. -/
theorem nonnegative_at {r : ℕ} (T : Submodule Bit (Cube (r+4)))
    (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p)
    (path : List ℕ) (hpath : Matches T path) (g : ℕ → ℤ)
    (paid : 0 ≤ ∑ s ∈ Spectrum.syndromes p, floorAt r (spectrum r g) path s) :
    0 ≤ ∑ x : T, g (encode x.val) := by
  refine PhysicalFourierBounds.nonnegative_on T cover p image (fun x => g (encode x))
    (floorAt r (spectrum r g) path) (fun z => ?_) paid
  by_cases hz : syndrome (r:=r) z.val = 0
  · have trivial : z = 0 := Ambient.syndrome_injective T cover
      (hz.trans (show syndrome (r:=r) (0 : Cube (r+4)) = 0 from rfl).symm)
    subst z
    exact floor_zero _ _
  · exact floorAt_le _ _ _ hz _ _ (hpath z)

end Levine.ChartWalsh
