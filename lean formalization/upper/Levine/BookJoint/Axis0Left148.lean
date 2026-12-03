import Levine.BookJoint.Axis0Left148From000
import Levine.BookJoint.Axis0Left148From043
import Levine.BookJoint.Axis0Left148From053
import Levine.BookJoint.Axis0Left148From069
import Levine.BookJoint.Axis0Left148From072
import Levine.BookJoint.Axis0Left148From076
import Levine.BookJoint.Axis0Left148From079
import Levine.BookJoint.Axis0Left148From084
import Levine.BookJoint.Axis0Left148From087
import Levine.BookJoint.Axis0Left148From091
import Levine.BookJoint.Axis0Left148From096
import Levine.BookJoint.Axis0Left148From110
import Levine.BookJoint.Axis0Left148From113
import Levine.BookJoint.Axis0Left148From117
import Levine.BookJoint.Axis0Left148From120
import Levine.BookJoint.Axis0Left148From125
import Levine.BookJoint.Axis0Left148From128
import Levine.BookJoint.Axis0Left148From133
import Levine.BookJoint.Axis0Left148From138
import Levine.BookJoint.Axis0Left148From148
import Levine.BookJoint.Axis0Left148From149
import Levine.BookJoint.Axis0Left148From150
import Levine.BookJoint.Axis0Left148From151

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem checked0_148 (j : Fin 155) : run 0 148 j=true := by
  have h := (show Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 0 155 from
    (join (join (join (join checked148From0 checked148From43) (join checked148From53 (join checked148From69 checked148From72))) (join (join checked148From76 (join checked148From79 checked148From84)) (join checked148From87 (join checked148From91 checked148From96)))) (join (join (join checked148From110 (join checked148From113 checked148From117)) (join checked148From120 (join checked148From125 checked148From128))) (join (join checked148From133 (join checked148From138 checked148From148)) (join checked148From149 (join checked148From150 checked148From151)))))) j.val (Nat.zero_le _) j.isLt
  change quick 0 148 (Fin.ofNat 155 j.val)=true at h
  have eq : Fin.ofNat 155 j.val=j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  rw [eq] at h
  exact of_quick h

end Levine.BookPair.Joint
