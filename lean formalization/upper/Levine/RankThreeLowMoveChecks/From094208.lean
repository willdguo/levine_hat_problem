import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile94208 : Holds moveTest 94208 94240 :=
  @tile moveTest 94208 32 (by kernel_check_true)

private theorem tile94240 : Holds moveTest 94240 94272 :=
  @tile moveTest 94240 32 (by kernel_check_true)

private theorem tile94272 : Holds moveTest 94272 94304 :=
  @tile moveTest 94272 32 (by kernel_check_true)

private theorem tile94304 : Holds moveTest 94304 94336 :=
  @tile moveTest 94304 32 (by kernel_check_true)

private theorem tile94336 : Holds moveTest 94336 94368 :=
  @tile moveTest 94336 32 (by kernel_check_true)

private theorem tile94368 : Holds moveTest 94368 94400 :=
  @tile moveTest 94368 32 (by kernel_check_true)

private theorem tile94400 : Holds moveTest 94400 94432 :=
  @tile moveTest 94400 32 (by kernel_check_true)

private theorem tile94432 : Holds moveTest 94432 94464 :=
  @tile moveTest 94432 32 (by kernel_check_true)

private theorem tile94464 : Holds moveTest 94464 94496 :=
  @tile moveTest 94464 32 (by kernel_check_true)

private theorem tile94496 : Holds moveTest 94496 94528 :=
  @tile moveTest 94496 32 (by kernel_check_true)

private theorem tile94528 : Holds moveTest 94528 94560 :=
  @tile moveTest 94528 32 (by kernel_check_true)

private theorem tile94560 : Holds moveTest 94560 94592 :=
  @tile moveTest 94560 32 (by kernel_check_true)

private theorem tile94592 : Holds moveTest 94592 94624 :=
  @tile moveTest 94592 32 (by kernel_check_true)

private theorem tile94624 : Holds moveTest 94624 94656 :=
  @tile moveTest 94624 32 (by kernel_check_true)

private theorem tile94656 : Holds moveTest 94656 94688 :=
  @tile moveTest 94656 32 (by kernel_check_true)

private theorem tile94688 : Holds moveTest 94688 94720 :=
  @tile moveTest 94688 32 (by kernel_check_true)

private theorem tile94720 : Holds moveTest 94720 94752 :=
  @tile moveTest 94720 32 (by kernel_check_true)

private theorem tile94752 : Holds moveTest 94752 94784 :=
  @tile moveTest 94752 32 (by kernel_check_true)

private theorem tile94784 : Holds moveTest 94784 94816 :=
  @tile moveTest 94784 32 (by kernel_check_true)

private theorem tile94816 : Holds moveTest 94816 94848 :=
  @tile moveTest 94816 32 (by kernel_check_true)

private theorem tile94848 : Holds moveTest 94848 94880 :=
  @tile moveTest 94848 32 (by kernel_check_true)

private theorem tile94880 : Holds moveTest 94880 94912 :=
  @tile moveTest 94880 32 (by kernel_check_true)

private theorem tile94912 : Holds moveTest 94912 94944 :=
  @tile moveTest 94912 32 (by kernel_check_true)

private theorem tile94944 : Holds moveTest 94944 94976 :=
  @tile moveTest 94944 32 (by kernel_check_true)

private theorem tile94976 : Holds moveTest 94976 95008 :=
  @tile moveTest 94976 32 (by kernel_check_true)

private theorem tile95008 : Holds moveTest 95008 95040 :=
  @tile moveTest 95008 32 (by kernel_check_true)

private theorem tile95040 : Holds moveTest 95040 95072 :=
  @tile moveTest 95040 32 (by kernel_check_true)

private theorem tile95072 : Holds moveTest 95072 95104 :=
  @tile moveTest 95072 32 (by kernel_check_true)

private theorem tile95104 : Holds moveTest 95104 95136 :=
  @tile moveTest 95104 32 (by kernel_check_true)

private theorem tile95136 : Holds moveTest 95136 95168 :=
  @tile moveTest 95136 32 (by kernel_check_true)

private theorem tile95168 : Holds moveTest 95168 95200 :=
  @tile moveTest 95168 32 (by kernel_check_true)

private theorem tile95200 : Holds moveTest 95200 95232 :=
  @tile moveTest 95200 32 (by kernel_check_true)

private theorem tile95232 : Holds moveTest 95232 95264 :=
  @tile moveTest 95232 32 (by kernel_check_true)

private theorem tile95264 : Holds moveTest 95264 95296 :=
  @tile moveTest 95264 32 (by kernel_check_true)

private theorem tile95296 : Holds moveTest 95296 95328 :=
  @tile moveTest 95296 32 (by kernel_check_true)

private theorem tile95328 : Holds moveTest 95328 95360 :=
  @tile moveTest 95328 32 (by kernel_check_true)

private theorem tile95360 : Holds moveTest 95360 95392 :=
  @tile moveTest 95360 32 (by kernel_check_true)

private theorem tile95392 : Holds moveTest 95392 95424 :=
  @tile moveTest 95392 32 (by kernel_check_true)

private theorem tile95424 : Holds moveTest 95424 95456 :=
  @tile moveTest 95424 32 (by kernel_check_true)

private theorem tile95456 : Holds moveTest 95456 95488 :=
  @tile moveTest 95456 32 (by kernel_check_true)

private theorem tile95488 : Holds moveTest 95488 95520 :=
  @tile moveTest 95488 32 (by kernel_check_true)

private theorem tile95520 : Holds moveTest 95520 95552 :=
  @tile moveTest 95520 32 (by kernel_check_true)

private theorem tile95552 : Holds moveTest 95552 95584 :=
  @tile moveTest 95552 32 (by kernel_check_true)

private theorem tile95584 : Holds moveTest 95584 95616 :=
  @tile moveTest 95584 32 (by kernel_check_true)

private theorem tile95616 : Holds moveTest 95616 95648 :=
  @tile moveTest 95616 32 (by kernel_check_true)

private theorem tile95648 : Holds moveTest 95648 95680 :=
  @tile moveTest 95648 32 (by kernel_check_true)

private theorem tile95680 : Holds moveTest 95680 95712 :=
  @tile moveTest 95680 32 (by kernel_check_true)

private theorem tile95712 : Holds moveTest 95712 95744 :=
  @tile moveTest 95712 32 (by kernel_check_true)

private theorem tile95744 : Holds moveTest 95744 95776 :=
  @tile moveTest 95744 32 (by kernel_check_true)

private theorem tile95776 : Holds moveTest 95776 95808 :=
  @tile moveTest 95776 32 (by kernel_check_true)

private theorem tile95808 : Holds moveTest 95808 95840 :=
  @tile moveTest 95808 32 (by kernel_check_true)

private theorem tile95840 : Holds moveTest 95840 95872 :=
  @tile moveTest 95840 32 (by kernel_check_true)

private theorem tile95872 : Holds moveTest 95872 95904 :=
  @tile moveTest 95872 32 (by kernel_check_true)

private theorem tile95904 : Holds moveTest 95904 95936 :=
  @tile moveTest 95904 32 (by kernel_check_true)

private theorem tile95936 : Holds moveTest 95936 95968 :=
  @tile moveTest 95936 32 (by kernel_check_true)

private theorem tile95968 : Holds moveTest 95968 96000 :=
  @tile moveTest 95968 32 (by kernel_check_true)

private theorem tile96000 : Holds moveTest 96000 96032 :=
  @tile moveTest 96000 32 (by kernel_check_true)

private theorem tile96032 : Holds moveTest 96032 96064 :=
  @tile moveTest 96032 32 (by kernel_check_true)

private theorem tile96064 : Holds moveTest 96064 96096 :=
  @tile moveTest 96064 32 (by kernel_check_true)

private theorem tile96096 : Holds moveTest 96096 96128 :=
  @tile moveTest 96096 32 (by kernel_check_true)

private theorem tile96128 : Holds moveTest 96128 96160 :=
  @tile moveTest 96128 32 (by kernel_check_true)

private theorem tile96160 : Holds moveTest 96160 96192 :=
  @tile moveTest 96160 32 (by kernel_check_true)

private theorem tile96192 : Holds moveTest 96192 96224 :=
  @tile moveTest 96192 32 (by kernel_check_true)

private theorem tile96224 : Holds moveTest 96224 96256 :=
  @tile moveTest 96224 32 (by kernel_check_true)

theorem rows94208 : Holds moveTest 94208 96256 :=
  (join (join (join (join (join (join tile94208 tile94240) (join tile94272 tile94304)) (join (join tile94336 tile94368) (join tile94400 tile94432))) (join (join (join tile94464 tile94496) (join tile94528 tile94560)) (join (join tile94592 tile94624) (join tile94656 tile94688)))) (join (join (join (join tile94720 tile94752) (join tile94784 tile94816)) (join (join tile94848 tile94880) (join tile94912 tile94944))) (join (join (join tile94976 tile95008) (join tile95040 tile95072)) (join (join tile95104 tile95136) (join tile95168 tile95200))))) (join (join (join (join (join tile95232 tile95264) (join tile95296 tile95328)) (join (join tile95360 tile95392) (join tile95424 tile95456))) (join (join (join tile95488 tile95520) (join tile95552 tile95584)) (join (join tile95616 tile95648) (join tile95680 tile95712)))) (join (join (join (join tile95744 tile95776) (join tile95808 tile95840)) (join (join tile95872 tile95904) (join tile95936 tile95968))) (join (join (join tile96000 tile96032) (join tile96064 tile96096)) (join (join tile96128 tile96160) (join tile96192 tile96224))))))

end Levine.RankThreeLowData
