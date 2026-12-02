import Levine.RawPhysical.Rows0000
import Levine.RawPhysical.Rows0096
import Levine.RawPhysical.Rows0192
import Levine.RawPhysical.Rows0288
import Levine.RawPhysical.Rows0384
import Levine.RawPhysical.Rows0480
import Levine.RawPhysical.Rows0576
import Levine.RawPhysical.Rows0672
import Levine.RawPhysical.Rows0768
import Levine.RawPhysical.Rows0864
import Levine.RawPhysical.Rows0960
import Levine.RawPhysical.Rows1056
import Levine.RawPhysical.Rows1152
import Levine.RawPhysical.Rows1248
import Levine.RawPhysical.Rows1344
import Levine.RawPhysical.Rows1440
import Levine.RawPhysical.Rows1536
import Levine.RawPhysical.Rows1632
import Levine.RawPhysical.Rows1728
import Levine.RawPhysical.Rows1824
import Levine.RawPhysical.Rows1920
import Levine.RawPhysical.Rows2016
import Levine.RawPhysical.Rows2112
import Levine.RawPhysical.Rows2208
import Levine.RawPhysical.Rows2304
import Levine.RawPhysical.Rows2400
import Levine.RawPhysical.Rows2496
import Levine.RawPhysical.Rows2592
import Levine.RawPhysical.Rows2688
import Levine.RawPhysical.Rows2784
import Levine.RawPhysical.Rows2880

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

theorem published (i : Fin 2973) : ∃ t∈Terminal.Catalogue.published,Nonempty (CensusStars.Reindex (source i.val) t) :=
  published_of_entry ((show Holds entry 0 2973 from (join (join (join (join check0 (join check96 check192)) (join (join check288 check384) (join check480 check576))) (join (join (join check672 check768) (join check864 check960)) (join (join check1056 check1152) (join check1248 check1344)))) (join (join (join (join check1440 check1536) (join check1632 check1728)) (join (join check1824 check1920) (join check2016 check2112))) (join (join (join check2208 check2304) (join check2400 check2496)) (join (join check2592 check2688) (join check2784 check2880)))))) _ (Nat.zero_le _) i.isLt)

theorem checked (i : Fin 2973) : CensusStars.leafChecked (source i.val) := Or.inl (published i)

end Levine.RawPhysical
