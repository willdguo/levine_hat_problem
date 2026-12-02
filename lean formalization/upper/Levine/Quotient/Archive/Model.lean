import Levine.Quotient.CensusLayers
import Levine.Quotient.Archive.Atlas
import Levine.Quotient.Archive.Bases
import Levine.Quotient.Archive.Layer1
import Levine.Quotient.Archive.Layer2
import Levine.Quotient.Archive.Layer3
import Levine.Quotient.Archive.Layer4
import Levine.Quotient.Archive.Layer5
import Levine.Quotient.Archive.Layer6
import Levine.Quotient.Archive.Layer7

/-! The database is interpreted as bases of actual subspaces of the quotient.
Each row check uses the ordinary Hamming-distance threshold and the orbit witness
attached to each surviving extension. -/

namespace Levine.SpaceCensus.Archive

open Anchor Quotient SpaceCensus CensusLayers CensusTable PackedActions

def witnesses : ℕ → ℕ → RowWitnesses
  | 1 => Layer1.row
  | 2 => Layer2.row
  | 3 => Layer3.row
  | 4 => Layer4.row
  | 5 => Layer5.row
  | 6 => Layer6.row
  | 7 => Layer7.row
  | _ => fun _ => ⟨0,[]⟩

def rowTest (d i : ℕ) :=
  let r := witnesses d i
  rowOK groupMap 20160 (basis (d+1)) (count (d+1)) (basis d i) r.members r.entries

def rankTest (d i : ℕ) := pivotRank (pivots (basis d i))

theorem row_rank {d i : ℕ} (h : rowTest d i=true) : rankTest d i=true := by
  obtain ⟨s,_⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨s,_⟩ := Bool.and_eq_true_iff.mp s
  exact (Bool.and_eq_true_iff.mp s).1

theorem dim_of_rank {d i : ℕ} (h : rankTest d i=true) : Module.finrank Bit (decode (basis d i))=d :=
  by
  have hr := pivotRank_sound h
  rw [pivot_rows] at hr
  exact (rankCheck_sound hr).trans (unpack_length d _)

theorem descend (d : ℕ) (known : Covers d ((roster d).map decode))
    (maps : ∀ i < 20160, ∃ s, Carries (groupMap i) s)
    (currentLayer : Holds (rowTest d) 0 (count d)) (nextRanks : Holds (rankTest (d+1)) 0 (count (d+1))) :
    Covers (d+1) ((roster (d+1)).map decode) := by
  apply layer_sound known
  apply layer_step d groupMap 20160 maps (basis d) (basis (d+1)) (count d) (count (d+1))
    (fun i hi => dim_of_rank (row_rank (currentLayer i (Nat.zero_le _) hi)))
    (fun i hi => dim_of_rank (nextRanks i (Nat.zero_le _) hi))
    (fun i => (witnesses d i).members) (fun i => (witnesses d i).entries)
  exact fun i hi => currentLayer i (Nat.zero_le _) hi

end Levine.SpaceCensus.Archive
