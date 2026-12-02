import Levine.MixedCertificates.WordLoss9Left0000
import Levine.MixedCertificates.WordLoss9Right0000
import Levine.MixedCertificates.WordLoss9Right0512
import Levine.MixedCertificates.WordLoss9Right1024
import Levine.MixedCertificates.WordLoss9Right1536
import Levine.MixedCertificates.WordLoss9Right2048
import Levine.MixedCertificates.WordLoss9Right2560
import Levine.MixedCertificates.WordLoss9Right3072
import Levine.MixedCertificates.WordLoss9Right3584
import Levine.MixedCertificates.WordLoss9Right4096
import Levine.MixedCertificates.WordLoss9Right4608
import Levine.MixedCertificates.WordLoss9Right5120
import Levine.MixedCertificates.WordLoss9Right5632
import Levine.MixedCertificates.WordLoss9Right6144

namespace Levine.Mixed.WordLoss9

open SpaceCensus.CensusTable

theorem left_ok (i : ℕ) : (left i).test CorePrices.Tables.core0=true := by
  rw [←left_mod i]
  exact (show Holds (fun i => (left i).test CorePrices.Tables.core0) 0 68 from left0) (i%68) (Nat.zero_le _) (Nat.mod_lt _ (by decide))

theorem right_ok (i : ℕ) : (right i).test CorePrices.Tables.core9=true := by
  rw [←right_mod i]
  exact (show Holds (fun i => (right i).test CorePrices.Tables.core9) 0 6284 from (join (join (join right0 (join right512 right1024)) (join right1536 (join right2048 right2560))) (join (join right3072 (join right3584 right4096)) (join (join right4608 right5120) (join right5632 right6144))))) (i%6284) (Nat.zero_le _) (Nat.mod_lt _ (by decide))

end Levine.Mixed.WordLoss9
