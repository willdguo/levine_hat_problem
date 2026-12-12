import Levine.RankSevenLiftBatch.Bank
import Levine.ChartWalshVerified
import Levine.SevenLaneSum

/-! Read the winning field of a packed price calculation on the actual
cut space, even when the table repeats a price in several fields. -/
namespace Levine.RankSeven.LiftBatch
open ChartWalsh Quotient QuotientBridge SevenProduct Anchor
open Fifteen (bias members address)
open scoped Classical BigOperators

def Reads (bank : PriceBank) (lower : Fin 7 → ℕ → ℤ) : Prop :=
  ∀ i j, Packed.digit (bank.word i) (j : Fin 7).val ≤ 524288 ∧
    (Packed.digit (bank.word i) j.val : ℤ) - bias = lower j i

theorem exists_paid (bank : PriceBank) (lower : Fin 7 → ℕ → ℤ)
    (read : Reads bank lower) (p : FourSubspaces.Index) (path : List ℕ)
    (h : paid bank p path = true) :
    ∃ j : Fin 7, 0 ≤ ∑ s ∈ Spectrum.syndromes p, cachedFloor 7 (lower j) path s := by
  let xs := (members p).map (lookup bank path)
  have len : xs.length ≤ 16 := by
    rw [show xs.length = (members p).length from List.length_map _]
    exact (List.length_filter_le ..).trans_eq List.length_finRange
  have bounded : ∀ x ∈ xs, x < 2^(32*7) := by
    intro x hx
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp hx
    exact bank.fits _
  have small : ∀ x ∈ xs, ∀ j : Fin 7, Packed.digit x j.val ≤ 524288 := by
    intro x hx j
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp hx
    exact (read (address path s) j).1
  obtain ⟨j, hj⟩ := SevenLaneSum.exists_nonnegative xs len bounded small h
  refine ⟨j,?_⟩
  have list_to_set : (members p).toFinset = Spectrum.syndromes p := by
    ext s
    simp [members,Spectrum.syndromes]
  have nd : (members p).Nodup := (List.nodup_finRange _).filter _
  have value (s : Fin 16) : (Packed.digit (lookup bank path s) j.val : ℤ) - 262144 =
      cachedFloor 7 (lower j) path s := by
    refine (read (address path s) j).2.trans ?_
    by_cases z : s = 0 <;> simp only [address, cachedFloor, z, if_true, if_false] <;> rfl
  simpa only [xs, List.map_map, Function.comp_def, value, ←List.sum_toFinset _ nd, list_to_set] using hj

theorem gain_on (bank : PriceBank) (gain lower : Fin 7 → ℕ → ℤ)
    (read : Reads bank lower) (cache : ∀ a, cacheOK 7 (gain a) (lower a) = true)
    (T : Submodule Bit (Cube (7+4))) (cover : T ⊔ LinearMap.range (Ambient.formal 7) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p) (ok : covered bank p = true) :
    ∃ a, 0 ≤ ∑ x : T, gain a (encode x.val) :=
  nonnegative_of_visit T cover p image gain lower cache (paid bank p)
    (exists_paid bank lower read p) ok

end Levine.RankSeven.LiftBatch
