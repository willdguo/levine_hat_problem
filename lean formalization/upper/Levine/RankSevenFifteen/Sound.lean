import Levine.RankSevenFifteen.Values
import Levine.SevenLaneSum
import Levine.RankSevenSpectrum

namespace Levine.RankSeven.Fifteen

open ChartWalsh SevenProduct Finset
open scoped BigOperators Classical
set_option maxRecDepth 32768
set_option maxHeartbeats 20000000

private theorem small_data : ∀ i : Fin 4096, ∀ j : Fin 7,
    Packed.digit (atWord i) j.val ≤ 524288 := by decide +kernel

private theorem lookup_small (path : List ℕ) (s : Fin 16) (j : Fin 7) :
    Packed.digit (lookup path s) j.val ≤ 524288 := small_data _ _

private theorem lookup_size (path : List ℕ) (s : Fin 16) : lookup path s < 2^(32*7) :=
  Nat.mod_lt _ (by decide)

theorem exists_paid (p : FourSubspaces.Index) (path : List ℕ) (h : paid p path = true) :
    ∃ j : Fin 7, 0 ≤ ∑ s ∈ Spectrum.syndromes p, cachedFloor 7 (lower j) path s := by
  let xs := (members p).map (lookup path)
  have len : xs.length ≤ 16 := by
    rw [show xs.length=(members p).length from List.length_map]
    exact (List.length_filter_le ..).trans_eq (List.length_finRange _)
  have bounded : ∀ x ∈ xs, x < 2^(32*7) := by
    intro x hx
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp hx
    exact lookup_size path s
  have small : ∀ x ∈ xs, ∀ j : Fin 7, Packed.digit x j.val ≤ 524288 := by
    intro x hx
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp hx
    exact lookup_small path s
  obtain ⟨j, hj⟩ := SevenLaneSum.exists_nonnegative xs len bounded small h
  refine ⟨j,?_⟩
  have list_to_set : (members p).toFinset = Spectrum.syndromes p := by
    ext s
    simp [members,Spectrum.syndromes]
  have nd : (members p).Nodup := (List.nodup_finRange _).filter _
  have value (s : Fin 16) : (Packed.digit (lookup path s) j.val:ℤ)-262144 =
      cachedFloor 7 (lower j) path s := by
    by_cases z:s=0 <;> simp only [lookup,address,cachedFloor,lower,bias,z,if_true,if_false] <;> rfl
  simpa only [xs,List.map_map,Function.comp_def,value,←List.sum_toFinset _ nd,list_to_set] using hj

end Levine.RankSeven.Fifteen
