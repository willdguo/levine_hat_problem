import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile59392 : Holds moveTest 59392 59424 :=
  @tile moveTest 59392 32 (by kernel_check_true)

private theorem tile59424 : Holds moveTest 59424 59456 :=
  @tile moveTest 59424 32 (by kernel_check_true)

private theorem tile59456 : Holds moveTest 59456 59488 :=
  @tile moveTest 59456 32 (by kernel_check_true)

private theorem tile59488 : Holds moveTest 59488 59520 :=
  @tile moveTest 59488 32 (by kernel_check_true)

private theorem tile59520 : Holds moveTest 59520 59552 :=
  @tile moveTest 59520 32 (by kernel_check_true)

private theorem tile59552 : Holds moveTest 59552 59584 :=
  @tile moveTest 59552 32 (by kernel_check_true)

private theorem tile59584 : Holds moveTest 59584 59616 :=
  @tile moveTest 59584 32 (by kernel_check_true)

private theorem tile59616 : Holds moveTest 59616 59648 :=
  @tile moveTest 59616 32 (by kernel_check_true)

private theorem tile59648 : Holds moveTest 59648 59680 :=
  @tile moveTest 59648 32 (by kernel_check_true)

private theorem tile59680 : Holds moveTest 59680 59712 :=
  @tile moveTest 59680 32 (by kernel_check_true)

private theorem tile59712 : Holds moveTest 59712 59744 :=
  @tile moveTest 59712 32 (by kernel_check_true)

private theorem tile59744 : Holds moveTest 59744 59776 :=
  @tile moveTest 59744 32 (by kernel_check_true)

private theorem tile59776 : Holds moveTest 59776 59808 :=
  @tile moveTest 59776 32 (by kernel_check_true)

private theorem tile59808 : Holds moveTest 59808 59840 :=
  @tile moveTest 59808 32 (by kernel_check_true)

private theorem tile59840 : Holds moveTest 59840 59872 :=
  @tile moveTest 59840 32 (by kernel_check_true)

private theorem tile59872 : Holds moveTest 59872 59904 :=
  @tile moveTest 59872 32 (by kernel_check_true)

private theorem tile59904 : Holds moveTest 59904 59936 :=
  @tile moveTest 59904 32 (by kernel_check_true)

private theorem tile59936 : Holds moveTest 59936 59968 :=
  @tile moveTest 59936 32 (by kernel_check_true)

private theorem tile59968 : Holds moveTest 59968 60000 :=
  @tile moveTest 59968 32 (by kernel_check_true)

private theorem tile60000 : Holds moveTest 60000 60032 :=
  @tile moveTest 60000 32 (by kernel_check_true)

private theorem tile60032 : Holds moveTest 60032 60064 :=
  @tile moveTest 60032 32 (by kernel_check_true)

private theorem tile60064 : Holds moveTest 60064 60096 :=
  @tile moveTest 60064 32 (by kernel_check_true)

private theorem tile60096 : Holds moveTest 60096 60128 :=
  @tile moveTest 60096 32 (by kernel_check_true)

private theorem tile60128 : Holds moveTest 60128 60160 :=
  @tile moveTest 60128 32 (by kernel_check_true)

private theorem tile60160 : Holds moveTest 60160 60192 :=
  @tile moveTest 60160 32 (by kernel_check_true)

private theorem tile60192 : Holds moveTest 60192 60224 :=
  @tile moveTest 60192 32 (by kernel_check_true)

private theorem tile60224 : Holds moveTest 60224 60256 :=
  @tile moveTest 60224 32 (by kernel_check_true)

private theorem tile60256 : Holds moveTest 60256 60288 :=
  @tile moveTest 60256 32 (by kernel_check_true)

private theorem tile60288 : Holds moveTest 60288 60320 :=
  @tile moveTest 60288 32 (by kernel_check_true)

private theorem tile60320 : Holds moveTest 60320 60352 :=
  @tile moveTest 60320 32 (by kernel_check_true)

private theorem tile60352 : Holds moveTest 60352 60384 :=
  @tile moveTest 60352 32 (by kernel_check_true)

private theorem tile60384 : Holds moveTest 60384 60416 :=
  @tile moveTest 60384 32 (by kernel_check_true)

private theorem tile60416 : Holds moveTest 60416 60448 :=
  @tile moveTest 60416 32 (by kernel_check_true)

private theorem tile60448 : Holds moveTest 60448 60480 :=
  @tile moveTest 60448 32 (by kernel_check_true)

private theorem tile60480 : Holds moveTest 60480 60512 :=
  @tile moveTest 60480 32 (by kernel_check_true)

private theorem tile60512 : Holds moveTest 60512 60544 :=
  @tile moveTest 60512 32 (by kernel_check_true)

private theorem tile60544 : Holds moveTest 60544 60576 :=
  @tile moveTest 60544 32 (by kernel_check_true)

private theorem tile60576 : Holds moveTest 60576 60608 :=
  @tile moveTest 60576 32 (by kernel_check_true)

private theorem tile60608 : Holds moveTest 60608 60640 :=
  @tile moveTest 60608 32 (by kernel_check_true)

private theorem tile60640 : Holds moveTest 60640 60672 :=
  @tile moveTest 60640 32 (by kernel_check_true)

private theorem tile60672 : Holds moveTest 60672 60704 :=
  @tile moveTest 60672 32 (by kernel_check_true)

private theorem tile60704 : Holds moveTest 60704 60736 :=
  @tile moveTest 60704 32 (by kernel_check_true)

private theorem tile60736 : Holds moveTest 60736 60768 :=
  @tile moveTest 60736 32 (by kernel_check_true)

private theorem tile60768 : Holds moveTest 60768 60800 :=
  @tile moveTest 60768 32 (by kernel_check_true)

private theorem tile60800 : Holds moveTest 60800 60832 :=
  @tile moveTest 60800 32 (by kernel_check_true)

private theorem tile60832 : Holds moveTest 60832 60864 :=
  @tile moveTest 60832 32 (by kernel_check_true)

private theorem tile60864 : Holds moveTest 60864 60896 :=
  @tile moveTest 60864 32 (by kernel_check_true)

private theorem tile60896 : Holds moveTest 60896 60928 :=
  @tile moveTest 60896 32 (by kernel_check_true)

private theorem tile60928 : Holds moveTest 60928 60960 :=
  @tile moveTest 60928 32 (by kernel_check_true)

private theorem tile60960 : Holds moveTest 60960 60992 :=
  @tile moveTest 60960 32 (by kernel_check_true)

private theorem tile60992 : Holds moveTest 60992 61024 :=
  @tile moveTest 60992 32 (by kernel_check_true)

private theorem tile61024 : Holds moveTest 61024 61056 :=
  @tile moveTest 61024 32 (by kernel_check_true)

private theorem tile61056 : Holds moveTest 61056 61088 :=
  @tile moveTest 61056 32 (by kernel_check_true)

private theorem tile61088 : Holds moveTest 61088 61120 :=
  @tile moveTest 61088 32 (by kernel_check_true)

private theorem tile61120 : Holds moveTest 61120 61152 :=
  @tile moveTest 61120 32 (by kernel_check_true)

private theorem tile61152 : Holds moveTest 61152 61184 :=
  @tile moveTest 61152 32 (by kernel_check_true)

private theorem tile61184 : Holds moveTest 61184 61216 :=
  @tile moveTest 61184 32 (by kernel_check_true)

private theorem tile61216 : Holds moveTest 61216 61248 :=
  @tile moveTest 61216 32 (by kernel_check_true)

private theorem tile61248 : Holds moveTest 61248 61280 :=
  @tile moveTest 61248 32 (by kernel_check_true)

private theorem tile61280 : Holds moveTest 61280 61312 :=
  @tile moveTest 61280 32 (by kernel_check_true)

private theorem tile61312 : Holds moveTest 61312 61344 :=
  @tile moveTest 61312 32 (by kernel_check_true)

private theorem tile61344 : Holds moveTest 61344 61376 :=
  @tile moveTest 61344 32 (by kernel_check_true)

private theorem tile61376 : Holds moveTest 61376 61408 :=
  @tile moveTest 61376 32 (by kernel_check_true)

private theorem tile61408 : Holds moveTest 61408 61440 :=
  @tile moveTest 61408 32 (by kernel_check_true)

theorem rows59392 : Holds moveTest 59392 61440 :=
  (join (join (join (join (join (join tile59392 tile59424) (join tile59456 tile59488)) (join (join tile59520 tile59552) (join tile59584 tile59616))) (join (join (join tile59648 tile59680) (join tile59712 tile59744)) (join (join tile59776 tile59808) (join tile59840 tile59872)))) (join (join (join (join tile59904 tile59936) (join tile59968 tile60000)) (join (join tile60032 tile60064) (join tile60096 tile60128))) (join (join (join tile60160 tile60192) (join tile60224 tile60256)) (join (join tile60288 tile60320) (join tile60352 tile60384))))) (join (join (join (join (join tile60416 tile60448) (join tile60480 tile60512)) (join (join tile60544 tile60576) (join tile60608 tile60640))) (join (join (join tile60672 tile60704) (join tile60736 tile60768)) (join (join tile60800 tile60832) (join tile60864 tile60896)))) (join (join (join (join tile60928 tile60960) (join tile60992 tile61024)) (join (join tile61056 tile61088) (join tile61120 tile61152))) (join (join (join tile61184 tile61216) (join tile61248 tile61280)) (join (join tile61312 tile61344) (join tile61376 tile61408))))))

end Levine.RankThreeLowData
