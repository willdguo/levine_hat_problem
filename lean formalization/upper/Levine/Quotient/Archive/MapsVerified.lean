import Levine.Quotient.Archive.Checks.maps_0
import Levine.Quotient.Archive.Checks.maps_4096
import Levine.Quotient.Archive.Checks.maps_8192
import Levine.Quotient.Archive.Checks.maps_12288
import Levine.Quotient.Archive.Checks.maps_16384

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

private theorem map_checks : Holds (wideChecked groupMap groupEdge) 0 20160 :=
  (join (join (join (join maps_0 maps_1024) (join maps_2048 (join maps_3072 maps_4096))) (join (join maps_5120 maps_6144) (join maps_7168 (join maps_8192 maps_9216)))) (join (join (join maps_10240 maps_11264) (join maps_12288 (join maps_13312 maps_14336))) (join (join maps_15360 maps_16384) (join maps_17408 (join maps_18432 maps_19456)))))

theorem group_checked (i : ℕ) (hi : i < 20160) : ∃ s, Carries (groupMap i) s :=
  atlas_sound groupMap groupEdge 20160 (by rfl) (fun n hn => wide_sound (map_checks n (Nat.zero_le _) hn)) i hi

end Levine.SpaceCensus.Archive
