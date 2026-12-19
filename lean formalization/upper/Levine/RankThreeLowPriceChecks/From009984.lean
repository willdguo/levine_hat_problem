import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile9984 : Holds test 9984 9988 :=
  @tile test 9984 4 (by kernel_check_true)

private theorem tile9988 : Holds test 9988 9992 :=
  @tile test 9988 4 (by kernel_check_true)

private theorem tile9992 : Holds test 9992 9996 :=
  @tile test 9992 4 (by kernel_check_true)

private theorem tile9996 : Holds test 9996 10000 :=
  @tile test 9996 4 (by kernel_check_true)

private theorem tile10000 : Holds test 10000 10004 :=
  @tile test 10000 4 (by kernel_check_true)

private theorem tile10004 : Holds test 10004 10008 :=
  @tile test 10004 4 (by kernel_check_true)

private theorem tile10008 : Holds test 10008 10012 :=
  @tile test 10008 4 (by kernel_check_true)

private theorem tile10012 : Holds test 10012 10016 :=
  @tile test 10012 4 (by kernel_check_true)

private theorem tile10016 : Holds test 10016 10020 :=
  @tile test 10016 4 (by kernel_check_true)

private theorem tile10020 : Holds test 10020 10024 :=
  @tile test 10020 4 (by kernel_check_true)

private theorem tile10024 : Holds test 10024 10028 :=
  @tile test 10024 4 (by kernel_check_true)

private theorem tile10028 : Holds test 10028 10032 :=
  @tile test 10028 4 (by kernel_check_true)

private theorem tile10032 : Holds test 10032 10036 :=
  @tile test 10032 4 (by kernel_check_true)

private theorem tile10036 : Holds test 10036 10040 :=
  @tile test 10036 4 (by kernel_check_true)

private theorem tile10040 : Holds test 10040 10044 :=
  @tile test 10040 4 (by kernel_check_true)

private theorem tile10044 : Holds test 10044 10048 :=
  @tile test 10044 4 (by kernel_check_true)

private theorem tile10048 : Holds test 10048 10052 :=
  @tile test 10048 4 (by kernel_check_true)

private theorem tile10052 : Holds test 10052 10056 :=
  @tile test 10052 4 (by kernel_check_true)

private theorem tile10056 : Holds test 10056 10060 :=
  @tile test 10056 4 (by kernel_check_true)

private theorem tile10060 : Holds test 10060 10064 :=
  @tile test 10060 4 (by kernel_check_true)

private theorem tile10064 : Holds test 10064 10068 :=
  @tile test 10064 4 (by kernel_check_true)

private theorem tile10068 : Holds test 10068 10072 :=
  @tile test 10068 4 (by kernel_check_true)

private theorem tile10072 : Holds test 10072 10076 :=
  @tile test 10072 4 (by kernel_check_true)

private theorem tile10076 : Holds test 10076 10080 :=
  @tile test 10076 4 (by kernel_check_true)

private theorem tile10080 : Holds test 10080 10084 :=
  @tile test 10080 4 (by kernel_check_true)

private theorem tile10084 : Holds test 10084 10088 :=
  @tile test 10084 4 (by kernel_check_true)

private theorem tile10088 : Holds test 10088 10092 :=
  @tile test 10088 4 (by kernel_check_true)

private theorem tile10092 : Holds test 10092 10096 :=
  @tile test 10092 4 (by kernel_check_true)

private theorem tile10096 : Holds test 10096 10100 :=
  @tile test 10096 4 (by kernel_check_true)

private theorem tile10100 : Holds test 10100 10104 :=
  @tile test 10100 4 (by kernel_check_true)

private theorem tile10104 : Holds test 10104 10108 :=
  @tile test 10104 4 (by kernel_check_true)

private theorem tile10108 : Holds test 10108 10112 :=
  @tile test 10108 4 (by kernel_check_true)

private theorem tile10112 : Holds test 10112 10116 :=
  @tile test 10112 4 (by kernel_check_true)

private theorem tile10116 : Holds test 10116 10120 :=
  @tile test 10116 4 (by kernel_check_true)

private theorem tile10120 : Holds test 10120 10124 :=
  @tile test 10120 4 (by kernel_check_true)

private theorem tile10124 : Holds test 10124 10128 :=
  @tile test 10124 4 (by kernel_check_true)

private theorem tile10128 : Holds test 10128 10132 :=
  @tile test 10128 4 (by kernel_check_true)

private theorem tile10132 : Holds test 10132 10136 :=
  @tile test 10132 4 (by kernel_check_true)

private theorem tile10136 : Holds test 10136 10140 :=
  @tile test 10136 4 (by kernel_check_true)

private theorem tile10140 : Holds test 10140 10144 :=
  @tile test 10140 4 (by kernel_check_true)

private theorem tile10144 : Holds test 10144 10148 :=
  @tile test 10144 4 (by kernel_check_true)

private theorem tile10148 : Holds test 10148 10152 :=
  @tile test 10148 4 (by kernel_check_true)

private theorem tile10152 : Holds test 10152 10156 :=
  @tile test 10152 4 (by kernel_check_true)

private theorem tile10156 : Holds test 10156 10160 :=
  @tile test 10156 4 (by kernel_check_true)

private theorem tile10160 : Holds test 10160 10164 :=
  @tile test 10160 4 (by kernel_check_true)

private theorem tile10164 : Holds test 10164 10165 :=
  @tile test 10164 1 (by kernel_check_true)

private theorem tile10165 : Holds test 10165 10166 :=
  @tile test 10165 1 (by kernel_check_true)

private theorem tile10166 : Holds test 10166 10167 :=
  @tile test 10166 1 (by kernel_check_true)

private theorem tile10167 : Holds test 10167 10168 :=
  @tile test 10167 1 (by kernel_check_true)

private theorem tile10168 : Holds test 10168 10172 :=
  @tile test 10168 4 (by kernel_check_true)

private theorem tile10172 : Holds test 10172 10176 :=
  @tile test 10172 4 (by kernel_check_true)

private theorem tile10176 : Holds test 10176 10180 :=
  @tile test 10176 4 (by kernel_check_true)

private theorem tile10180 : Holds test 10180 10184 :=
  @tile test 10180 4 (by kernel_check_true)

private theorem tile10184 : Holds test 10184 10188 :=
  @tile test 10184 4 (by kernel_check_true)

private theorem tile10188 : Holds test 10188 10192 :=
  @tile test 10188 4 (by kernel_check_true)

private theorem tile10192 : Holds test 10192 10196 :=
  @tile test 10192 4 (by kernel_check_true)

private theorem tile10196 : Holds test 10196 10200 :=
  @tile test 10196 4 (by kernel_check_true)

private theorem tile10200 : Holds test 10200 10204 :=
  @tile test 10200 4 (by kernel_check_true)

private theorem tile10204 : Holds test 10204 10208 :=
  @tile test 10204 4 (by kernel_check_true)

private theorem tile10208 : Holds test 10208 10212 :=
  @tile test 10208 4 (by kernel_check_true)

private theorem tile10212 : Holds test 10212 10216 :=
  @tile test 10212 4 (by kernel_check_true)

private theorem tile10216 : Holds test 10216 10220 :=
  @tile test 10216 4 (by kernel_check_true)

private theorem tile10220 : Holds test 10220 10224 :=
  @tile test 10220 4 (by kernel_check_true)

private theorem tile10224 : Holds test 10224 10228 :=
  @tile test 10224 4 (by kernel_check_true)

private theorem tile10228 : Holds test 10228 10232 :=
  @tile test 10228 4 (by kernel_check_true)

private theorem tile10232 : Holds test 10232 10236 :=
  @tile test 10232 4 (by kernel_check_true)

private theorem tile10236 : Holds test 10236 10240 :=
  @tile test 10236 4 (by kernel_check_true)

theorem rows9984 : Holds test 9984 10240 :=
  (join (join (join (join (join (join tile9984 tile9988) (join tile9992 tile9996)) (join (join tile10000 tile10004) (join tile10008 tile10012))) (join (join (join tile10016 tile10020) (join tile10024 tile10028)) (join (join tile10032 tile10036) (join tile10040 tile10044)))) (join (join (join (join tile10048 tile10052) (join tile10056 tile10060)) (join (join tile10064 tile10068) (join tile10072 tile10076))) (join (join (join tile10080 tile10084) (join tile10088 tile10092)) (join (join tile10096 tile10100) (join tile10104 (join tile10108 tile10112)))))) (join (join (join (join (join tile10116 tile10120) (join tile10124 tile10128)) (join (join tile10132 tile10136) (join tile10140 tile10144))) (join (join (join tile10148 tile10152) (join tile10156 tile10160)) (join (join tile10164 tile10165) (join tile10166 (join tile10167 tile10168))))) (join (join (join (join tile10172 tile10176) (join tile10180 tile10184)) (join (join tile10188 tile10192) (join tile10196 tile10200))) (join (join (join tile10204 tile10208) (join tile10212 tile10216)) (join (join tile10220 tile10224) (join tile10228 (join tile10232 tile10236)))))))

end Levine.RankThreeLowModel
