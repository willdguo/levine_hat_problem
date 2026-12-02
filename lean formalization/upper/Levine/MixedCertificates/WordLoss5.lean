import Levine.MixedCertificates.WordLoss5Left0000
import Levine.MixedCertificates.WordLoss5Right0000
import Levine.MixedCertificates.WordLoss5Right0512
import Levine.MixedCertificates.WordLoss5Right1024
import Levine.MixedCertificates.WordLoss5Right1536
import Levine.MixedCertificates.WordLoss5Right2048
import Levine.MixedCertificates.WordLoss5Right2560
import Levine.MixedCertificates.WordLoss5Right3072
import Levine.MixedCertificates.WordLoss5Right3584
import Levine.MixedCertificates.WordLoss5Right4096
import Levine.MixedCertificates.WordLoss5Right4608
import Levine.MixedCertificates.WordLoss5Right5120
import Levine.MixedCertificates.WordLoss5Right5632
import Levine.MixedCertificates.WordLoss5Right6144
import Levine.MixedCertificates.WordLoss5Right6656

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

theorem left_ok (i : ℕ) : (left i).test CorePrices.Tables.core0=true := by
  rw [←left_mod i]
  exact (show Holds (fun i => (left i).test CorePrices.Tables.core0) 0 70 from left0) (i%70) (Nat.zero_le _) (Nat.mod_lt _ (by decide))

theorem right_ok (i : ℕ) : (right i).test CorePrices.Tables.core5=true := by
  rw [←right_mod i]
  exact (show Holds (fun i => (right i).test CorePrices.Tables.core5) 0 6979 from (join (join (join right0 (join right512 right1024)) (join (join right1536 right2048) (join right2560 right3072))) (join (join right3584 (join right4096 right4608)) (join (join right5120 right5632) (join right6144 right6656))))) (i%6979) (Nat.zero_le _) (Nat.mod_lt _ (by decide))

end Levine.Mixed.WordLoss5
