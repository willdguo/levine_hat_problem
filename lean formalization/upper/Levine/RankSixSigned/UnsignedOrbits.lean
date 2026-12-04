import Levine.RawPhysical.Tables
import Levine.PhysicalWideMoves

/-! Forget the orientation of each of the 1,288 signed records from rank six.
The archived vertex and coordinate changes identify its entire unsigned layout
with that of a published record in positions 443 through 476. -/
namespace Levine.RankSixSigned

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def orbitTest (q : ℕ) :=
  let r := 1685 + q
  let m := RawPhysical.move r
  decide (443 ≤ RawPhysical.targetIndex r ∧ RawPhysical.targetIndex r < 477) &&
    decide (RawPhysical.source r).stars.Nodup &&
    PhysicalWideMoves.test m.turns 4 m.hats (RawPhysical.source r).stars (RawPhysical.target (RawPhysical.targetIndex r)).stars

private theorem moves0 : SpaceCensus.CensusTable.Holds orbitTest 0 64 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves64 : SpaceCensus.CensusTable.Holds orbitTest 64 128 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves128 : SpaceCensus.CensusTable.Holds orbitTest 128 192 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves192 : SpaceCensus.CensusTable.Holds orbitTest 192 256 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves256 : SpaceCensus.CensusTable.Holds orbitTest 256 320 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves320 : SpaceCensus.CensusTable.Holds orbitTest 320 384 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves384 : SpaceCensus.CensusTable.Holds orbitTest 384 448 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves448 : SpaceCensus.CensusTable.Holds orbitTest 448 512 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves512 : SpaceCensus.CensusTable.Holds orbitTest 512 576 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves576 : SpaceCensus.CensusTable.Holds orbitTest 576 640 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves640 : SpaceCensus.CensusTable.Holds orbitTest 640 704 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves704 : SpaceCensus.CensusTable.Holds orbitTest 704 768 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves768 : SpaceCensus.CensusTable.Holds orbitTest 768 832 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves832 : SpaceCensus.CensusTable.Holds orbitTest 832 896 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves896 : SpaceCensus.CensusTable.Holds orbitTest 896 960 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves960 : SpaceCensus.CensusTable.Holds orbitTest 960 1024 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves1024 : SpaceCensus.CensusTable.Holds orbitTest 1024 1088 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves1088 : SpaceCensus.CensusTable.Holds orbitTest 1088 1152 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves1152 : SpaceCensus.CensusTable.Holds orbitTest 1152 1216 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves1216 : SpaceCensus.CensusTable.Holds orbitTest 1216 1280 := by
  apply SpaceCensus.CensusTable.tile (n := 64)
  kernel_check_true

private theorem moves1280 : SpaceCensus.CensusTable.Holds orbitTest 1280 1288 := by
  apply SpaceCensus.CensusTable.tile (n := 8)
  kernel_check_true

private theorem all_moves : SpaceCensus.CensusTable.Holds orbitTest 0 1288 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join moves0 moves64) (SpaceCensus.CensusTable.join moves128 (SpaceCensus.CensusTable.join moves192 moves256))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join moves320 moves384) (SpaceCensus.CensusTable.join moves448 (SpaceCensus.CensusTable.join moves512 moves576)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join moves640 moves704) (SpaceCensus.CensusTable.join moves768 (SpaceCensus.CensusTable.join moves832 moves896))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join moves960 (SpaceCensus.CensusTable.join moves1024 moves1088)) (SpaceCensus.CensusTable.join moves1152 (SpaceCensus.CensusTable.join moves1216 moves1280)))))

theorem unsigned_orbit (q : Fin 1288) :
    let r := 1685 + q.val
    let k := RawPhysical.targetIndex r
    (443 ≤ k ∧ k < 477) ∧ (RawPhysical.source r).stars.Nodup ∧
      Nonempty (GraphRankOne.Transport (RawPhysical.source r).stars (RawPhysical.target k).stars) := by
  dsimp only
  have h := all_moves q.val (Nat.zero_le _) q.isLt
  obtain ⟨early, move⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨range, distinct⟩ := Bool.and_eq_true_iff.mp early
  exact ⟨of_decide_eq_true range, of_decide_eq_true distinct, ⟨PhysicalWideMoves.transport move⟩⟩

end Levine.RankSixSigned
