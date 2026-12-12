import Levine.RankSevenSixteen.Moves

/-! Check the label changes, systematic bases, and the individual cut
addresses for all the surviving masks. Thus the orientation argument
only needs to treat the ten displayed binary matrices. -/
namespace Levine.RankSeven.Sixteen
open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks
open PhysicalBasis

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def inputs (d w : ℕ) (i : Fin d) : Cells 7 :=
  ⟨(w >>> (11*i.val)) % 2048,Nat.mod_lt _ (by decide)⟩

private def test (s : ℕ × Fin 10 × Fin 48 × ℕ) :=
  let b := forms s.2.1
  readsForm 16 s.1 b.form (moves s.2.2.1) (inputs b.dim s.2.2.2)

private theorem size : left.length = records.length := by decide +kernel

private theorem next_group (k : ℕ)
    (a : (((left.zip records).drop k).take 15).all test = true)
    (b : ((left.zip records).drop (k+15)).all test = true) :
    ((left.zip records).drop k).all test = true := by
  rw [← List.drop_drop] at b
  have both := Bool.and_eq_true_iff.mpr ⟨a,b⟩
  rwa [← List.all_append, List.take_append_drop] at both

private theorem group0 : (((left.zip records).drop 0).take 15).all test = true := by
  kernel_check_true

private theorem group1 : (((left.zip records).drop 15).take 15).all test = true := by
  kernel_check_true

private theorem group2 : (((left.zip records).drop 30).take 15).all test = true := by
  kernel_check_true

private theorem group3 : (((left.zip records).drop 45).take 15).all test = true := by
  kernel_check_true

private theorem group4 : (((left.zip records).drop 60).take 15).all test = true := by
  kernel_check_true

private theorem group5 : (((left.zip records).drop 75).take 15).all test = true := by
  kernel_check_true

private theorem group6 : (((left.zip records).drop 90).take 15).all test = true := by
  kernel_check_true

private theorem group7 : (((left.zip records).drop 105).take 15).all test = true := by
  kernel_check_true

private theorem group8 : (((left.zip records).drop 120).take 15).all test = true := by
  kernel_check_true

private theorem group9 : (((left.zip records).drop 135).take 15).all test = true := by
  kernel_check_true

private theorem group10 : (((left.zip records).drop 150).take 15).all test = true := by
  kernel_check_true

private theorem group11 : (((left.zip records).drop 165).take 15).all test = true := by
  kernel_check_true

private theorem group12 : (((left.zip records).drop 180).take 15).all test = true := by
  kernel_check_true

private theorem tested : (left.zip records).all test = true := by
  change ((left.zip records).drop 0).all test = true
  apply next_group 0 group0
  apply next_group 15 group1
  apply next_group 30 group2
  apply next_group 45 group3
  apply next_group 60 group4
  apply next_group 75 group5
  apply next_group 90 group6
  apply next_group 105 group7
  apply next_group 120 group8
  apply next_group 135 group9
  apply next_group 150 group10
  apply next_group 165 group11
  apply next_group 180 group12
  kernel_check_true

theorem required_of_ten (safe : ∀ t, (forms t).form.Safe) : Required := by
  intro m hm n i j _ _ image rep f high
  obtain ⟨a, ha, rfl⟩ := List.mem_iff_getElem.mp hm
  have bound : a < records.length := size ▸ ha
  have entry : (left[a],records[a]) ∈ left.zip records := by
    have ok : a < (left.zip records).length := by simp [ha,bound]
    simpa only [List.getElem_zip] using List.getElem_mem (l:=left.zip records) ok
  let t := records[a].1
  let v := records[a].2.1
  have valid := List.all_eq_true.mp pivots t (List.mem_finRange _)
  have linear := linear_of_basic _ (List.all_eq_true.mp move_checks v (List.mem_finRange _))
  have ht := List.all_eq_true.mp tested _ entry
  have rank := Archive.dim_of_rank (Archive.dims7 16 (Nat.zero_le _) (by decide))
  exact (transport rep image rank (forms t).form valid (safe t) (moves v) linear
    (inputs (forms t).dim records[a].2.2) ht f high).elim

end Levine.RankSeven.Sixteen
