import Levine.BookJoint.Axis0Left148From096

namespace Levine.BookPair.Joint.VerifiedRoutes
open SpaceCensus.CensusTable

theorem additional {j : Fin 155} (lower : 96≤j.val) (upper : j.val<110) : run 0 148 j=true := by
  have got := (show Holds (fun z => quick 0 148 (Fin.ofNat 155 z)) 96 110 from
    checked148From96) j.val lower upper
  change quick 0 148 (Fin.ofNat 155 j.val)=true at got
  have eq : Fin.ofNat 155 j.val=j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  rw [eq] at got
  exact of_quick got

end Levine.BookPair.Joint.VerifiedRoutes
