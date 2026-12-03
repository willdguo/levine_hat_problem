import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Part018B00
import Levine.BookPairInteger.Part018B01
import Levine.BookPairInteger.Part018B02
import Levine.BookPairInteger.Part018B03
import Levine.BookPairInteger.Part019B00
import Levine.BookPairInteger.Part019B01
import Levine.BookPairInteger.Part020B00
import Levine.BookPairInteger.Part020B01
import Levine.BookPairInteger.Part021B00
import Levine.BookPairInteger.Part021B01
import Levine.BookPairInteger.Part021B02
import Levine.BookPairInteger.Part021B03
import Levine.BookPairInteger.Part022B00
import Levine.BookPairInteger.Part022B01
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0067 : (catalogue 67).count=10 ∧ (catalogue 67).axis=0 ∧
    Numbers.base0067=Block.rawMatrix (catalogue 67).count (catalogue 67) := by decide +kernel

private theorem windows0067_0000 (k : Fin 49) :
    Arithmetic.window (catalogue 67) PriceData.ledger0067 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 67) PriceData.ledger0067 10 0 Numbers.base0067
    (core0067).1 (core0067).2.1 (core0067).2.2 96 0 49 IntegerChecks.batch0067_0000 k

theorem numeric0067 (i : Fin PriceData.ledger0067.ticketCount) :
    Supported (catalogue 67) (PriceData.ledger0067.ticket i).terms
      (PriceData.ledger0067.ticket i).price (PriceData.ledger0067.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 49 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0067_0000 k

private theorem core0068 : (catalogue 68).count=9 ∧ (catalogue 68).axis=0 ∧
    Numbers.base0068=Block.rawMatrix (catalogue 68).count (catalogue 68) := by decide +kernel

private theorem windows0068_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 68) PriceData.ledger0068 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 68) PriceData.ledger0068 9 0 Numbers.base0068
    (core0068).1 (core0068).2.1 (core0068).2.2 96 0 10 IntegerChecks.batch0068_0000 k

theorem numeric0068 (i : Fin PriceData.ledger0068.ticketCount) :
    Supported (catalogue 68) (PriceData.ledger0068.ticket i).terms
      (PriceData.ledger0068.ticket i).price (PriceData.ledger0068.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0068_0000 k

private theorem core0069 : (catalogue 69).count=10 ∧ (catalogue 69).axis=0 ∧
    Numbers.base0069=Block.rawMatrix (catalogue 69).count (catalogue 69) := by decide +kernel

private theorem windows0069_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 69) PriceData.ledger0069 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 69) PriceData.ledger0069 10 0 Numbers.base0069
    (core0069).1 (core0069).2.1 (core0069).2.2 96 0 12 IntegerChecks.batch0069_0000 k

theorem numeric0069 (i : Fin PriceData.ledger0069.ticketCount) :
    Supported (catalogue 69) (PriceData.ledger0069.ticket i).terms
      (PriceData.ledger0069.ticket i).price (PriceData.ledger0069.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0069_0000 k

private theorem core0070 : (catalogue 70).count=11 ∧ (catalogue 70).axis=0 ∧
    Numbers.base0070=Block.rawMatrix (catalogue 70).count (catalogue 70) := by decide +kernel

private theorem windows0070_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 70) PriceData.ledger0070 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 70) PriceData.ledger0070 11 0 Numbers.base0070
    (core0070).1 (core0070).2.1 (core0070).2.2 96 0 16 IntegerChecks.batch0070_0000 k

theorem numeric0070 (i : Fin PriceData.ledger0070.ticketCount) :
    Supported (catalogue 70) (PriceData.ledger0070.ticket i).terms
      (PriceData.ledger0070.ticket i).price (PriceData.ledger0070.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0070_0000 k

private theorem core0071 : (catalogue 71).count=9 ∧ (catalogue 71).axis=0 ∧
    Numbers.base0071=Block.rawMatrix (catalogue 71).count (catalogue 71) := by decide +kernel

private theorem windows0071_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 71) PriceData.ledger0071 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 71) PriceData.ledger0071 9 0 Numbers.base0071
    (core0071).1 (core0071).2.1 (core0071).2.2 96 0 8 IntegerChecks.batch0071_0000 k

theorem numeric0071 (i : Fin PriceData.ledger0071.ticketCount) :
    Supported (catalogue 71) (PriceData.ledger0071.ticket i).terms
      (PriceData.ledger0071.ticket i).price (PriceData.ledger0071.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0071_0000 k

private theorem core0072 : (catalogue 72).count=10 ∧ (catalogue 72).axis=0 ∧
    Numbers.base0072=Block.rawMatrix (catalogue 72).count (catalogue 72) := by decide +kernel

private theorem windows0072_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 72) PriceData.ledger0072 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 72) PriceData.ledger0072 10 0 Numbers.base0072
    (core0072).1 (core0072).2.1 (core0072).2.2 96 0 10 IntegerChecks.batch0072_0000 k

theorem numeric0072 (i : Fin PriceData.ledger0072.ticketCount) :
    Supported (catalogue 72) (PriceData.ledger0072.ticket i).terms
      (PriceData.ledger0072.ticket i).price (PriceData.ledger0072.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0072_0000 k

private theorem core0074 : (catalogue 74).count=10 ∧ (catalogue 74).axis=0 ∧
    Numbers.base0074=Block.rawMatrix (catalogue 74).count (catalogue 74) := by decide +kernel

private theorem windows0074_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 74) PriceData.ledger0074 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 74) PriceData.ledger0074 10 0 Numbers.base0074
    (core0074).1 (core0074).2.1 (core0074).2.2 96 0 10 IntegerChecks.batch0074_0000 k

theorem numeric0074 (i : Fin PriceData.ledger0074.ticketCount) :
    Supported (catalogue 74) (PriceData.ledger0074.ticket i).terms
      (PriceData.ledger0074.ticket i).price (PriceData.ledger0074.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0074_0000 k

private theorem core0075 : (catalogue 75).count=10 ∧ (catalogue 75).axis=0 ∧
    Numbers.base0075=Block.rawMatrix (catalogue 75).count (catalogue 75) := by decide +kernel

private theorem windows0075_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 75) PriceData.ledger0075 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 75) PriceData.ledger0075 10 0 Numbers.base0075
    (core0075).1 (core0075).2.1 (core0075).2.2 96 0 10 IntegerChecks.batch0075_0000 k

theorem numeric0075 (i : Fin PriceData.ledger0075.ticketCount) :
    Supported (catalogue 75) (PriceData.ledger0075.ticket i).terms
      (PriceData.ledger0075.ticket i).price (PriceData.ledger0075.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0075_0000 k

private theorem core0076 : (catalogue 76).count=10 ∧ (catalogue 76).axis=0 ∧
    Numbers.base0076=Block.rawMatrix (catalogue 76).count (catalogue 76) := by decide +kernel

private theorem windows0076_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 76) PriceData.ledger0076 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 76) PriceData.ledger0076 10 0 Numbers.base0076
    (core0076).1 (core0076).2.1 (core0076).2.2 96 0 11 IntegerChecks.batch0076_0000 k

theorem numeric0076 (i : Fin PriceData.ledger0076.ticketCount) :
    Supported (catalogue 76) (PriceData.ledger0076.ticket i).terms
      (PriceData.ledger0076.ticket i).price (PriceData.ledger0076.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0076_0000 k

private theorem core0077 : (catalogue 77).count=11 ∧ (catalogue 77).axis=0 ∧
    Numbers.base0077=Block.rawMatrix (catalogue 77).count (catalogue 77) := by decide +kernel

private theorem windows0077_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 77) PriceData.ledger0077 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 77) PriceData.ledger0077 11 0 Numbers.base0077
    (core0077).1 (core0077).2.1 (core0077).2.2 96 0 12 IntegerChecks.batch0077_0000 k

theorem numeric0077 (i : Fin PriceData.ledger0077.ticketCount) :
    Supported (catalogue 77) (PriceData.ledger0077.ticket i).terms
      (PriceData.ledger0077.ticket i).price (PriceData.ledger0077.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0077_0000 k

private theorem core0079 : (catalogue 79).count=10 ∧ (catalogue 79).axis=0 ∧
    Numbers.base0079=Block.rawMatrix (catalogue 79).count (catalogue 79) := by decide +kernel

private theorem windows0079_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 79) PriceData.ledger0079 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 79) PriceData.ledger0079 10 0 Numbers.base0079
    (core0079).1 (core0079).2.1 (core0079).2.2 96 0 11 IntegerChecks.batch0079_0000 k

theorem numeric0079 (i : Fin PriceData.ledger0079.ticketCount) :
    Supported (catalogue 79) (PriceData.ledger0079.ticket i).terms
      (PriceData.ledger0079.ticket i).price (PriceData.ledger0079.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0079_0000 k

private theorem core0081 : (catalogue 81).count=10 ∧ (catalogue 81).axis=0 ∧
    Numbers.base0081=Block.rawMatrix (catalogue 81).count (catalogue 81) := by decide +kernel

private theorem windows0081_0000 (k : Fin 37) :
    Arithmetic.window (catalogue 81) PriceData.ledger0081 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 81) PriceData.ledger0081 10 0 Numbers.base0081
    (core0081).1 (core0081).2.1 (core0081).2.2 96 0 37 IntegerChecks.batch0081_0000 k

theorem numeric0081 (i : Fin PriceData.ledger0081.ticketCount) :
    Supported (catalogue 81) (PriceData.ledger0081.ticket i).terms
      (PriceData.ledger0081.ticket i).price (PriceData.ledger0081.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 37 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0081_0000 k

private theorem core0082 : (catalogue 82).count=11 ∧ (catalogue 82).axis=0 ∧
    Numbers.base0082=Block.rawMatrix (catalogue 82).count (catalogue 82) := by decide +kernel

private theorem windows0082_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 82) PriceData.ledger0082 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 82) PriceData.ledger0082 11 0 Numbers.base0082
    (core0082).1 (core0082).2.1 (core0082).2.2 96 0 12 IntegerChecks.batch0082_0000 k

theorem numeric0082 (i : Fin PriceData.ledger0082.ticketCount) :
    Supported (catalogue 82) (PriceData.ledger0082.ticket i).terms
      (PriceData.ledger0082.ticket i).price (PriceData.ledger0082.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0082_0000 k

private theorem core0083 : (catalogue 83).count=10 ∧ (catalogue 83).axis=0 ∧
    Numbers.base0083=Block.rawMatrix (catalogue 83).count (catalogue 83) := by decide +kernel

private theorem windows0083_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 83) PriceData.ledger0083 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 83) PriceData.ledger0083 10 0 Numbers.base0083
    (core0083).1 (core0083).2.1 (core0083).2.2 96 0 11 IntegerChecks.batch0083_0000 k

theorem numeric0083 (i : Fin PriceData.ledger0083.ticketCount) :
    Supported (catalogue 83) (PriceData.ledger0083.ticket i).terms
      (PriceData.ledger0083.ticket i).price (PriceData.ledger0083.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0083_0000 k

private theorem core0084 : (catalogue 84).count=11 ∧ (catalogue 84).axis=0 ∧
    Numbers.base0084=Block.rawMatrix (catalogue 84).count (catalogue 84) := by decide +kernel

private theorem windows0084_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 84) PriceData.ledger0084 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 84) PriceData.ledger0084 11 0 Numbers.base0084
    (core0084).1 (core0084).2.1 (core0084).2.2 96 0 12 IntegerChecks.batch0084_0000 k

theorem numeric0084 (i : Fin PriceData.ledger0084.ticketCount) :
    Supported (catalogue 84) (PriceData.ledger0084.ticket i).terms
      (PriceData.ledger0084.ticket i).price (PriceData.ledger0084.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0084_0000 k

private theorem core0086 : (catalogue 86).count=10 ∧ (catalogue 86).axis=0 ∧
    Numbers.base0086=Block.rawMatrix (catalogue 86).count (catalogue 86) := by decide +kernel

private theorem windows0086_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 86) PriceData.ledger0086 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 86) PriceData.ledger0086 10 0 Numbers.base0086
    (core0086).1 (core0086).2.1 (core0086).2.2 96 0 10 IntegerChecks.batch0086_0000 k

theorem numeric0086 (i : Fin PriceData.ledger0086.ticketCount) :
    Supported (catalogue 86) (PriceData.ledger0086.ticket i).terms
      (PriceData.ledger0086.ticket i).price (PriceData.ledger0086.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0086_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0087 : (catalogue 87).count=10 ∧ (catalogue 87).axis=0 ∧
    Numbers.base0087=Block.rawMatrix (catalogue 87).count (catalogue 87) := by decide +kernel

private theorem windows0087_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 87) PriceData.ledger0087 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 87) PriceData.ledger0087 10 0 Numbers.base0087
    (core0087).1 (core0087).2.1 (core0087).2.2 96 0 10 IntegerChecks.batch0087_0000 k

theorem numeric0087 (i : Fin PriceData.ledger0087.ticketCount) :
    Supported (catalogue 87) (PriceData.ledger0087.ticket i).terms
      (PriceData.ledger0087.ticket i).price (PriceData.ledger0087.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0087_0000 k

private theorem core0088 : (catalogue 88).count=11 ∧ (catalogue 88).axis=0 ∧
    Numbers.base0088=Block.rawMatrix (catalogue 88).count (catalogue 88) := by decide +kernel

private theorem windows0088_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 88) PriceData.ledger0088 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 88) PriceData.ledger0088 11 0 Numbers.base0088
    (core0088).1 (core0088).2.1 (core0088).2.2 96 0 12 IntegerChecks.batch0088_0000 k

theorem numeric0088 (i : Fin PriceData.ledger0088.ticketCount) :
    Supported (catalogue 88) (PriceData.ledger0088.ticket i).terms
      (PriceData.ledger0088.ticket i).price (PriceData.ledger0088.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0088_0000 k

private theorem core0089 : (catalogue 89).count=10 ∧ (catalogue 89).axis=0 ∧
    Numbers.base0089=Block.rawMatrix (catalogue 89).count (catalogue 89) := by decide +kernel

private theorem windows0089_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 89) PriceData.ledger0089 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 89) PriceData.ledger0089 10 0 Numbers.base0089
    (core0089).1 (core0089).2.1 (core0089).2.2 96 0 11 IntegerChecks.batch0089_0000 k

theorem numeric0089 (i : Fin PriceData.ledger0089.ticketCount) :
    Supported (catalogue 89) (PriceData.ledger0089.ticket i).terms
      (PriceData.ledger0089.ticket i).price (PriceData.ledger0089.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0089_0000 k

private theorem core0090 : (catalogue 90).count=11 ∧ (catalogue 90).axis=0 ∧
    Numbers.base0090=Block.rawMatrix (catalogue 90).count (catalogue 90) := by decide +kernel

private theorem windows0090_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 90) PriceData.ledger0090 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 90) PriceData.ledger0090 11 0 Numbers.base0090
    (core0090).1 (core0090).2.1 (core0090).2.2 96 0 12 IntegerChecks.batch0090_0000 k

theorem numeric0090 (i : Fin PriceData.ledger0090.ticketCount) :
    Supported (catalogue 90) (PriceData.ledger0090.ticket i).terms
      (PriceData.ledger0090.ticket i).price (PriceData.ledger0090.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0090_0000 k

private theorem core0092 : (catalogue 92).count=11 ∧ (catalogue 92).axis=0 ∧
    Numbers.base0092=Block.rawMatrix (catalogue 92).count (catalogue 92) := by decide +kernel

private theorem windows0092_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 92) PriceData.ledger0092 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 92) PriceData.ledger0092 11 0 Numbers.base0092
    (core0092).1 (core0092).2.1 (core0092).2.2 96 0 14 IntegerChecks.batch0092_0000 k

theorem numeric0092 (i : Fin PriceData.ledger0092.ticketCount) :
    Supported (catalogue 92) (PriceData.ledger0092.ticket i).terms
      (PriceData.ledger0092.ticket i).price (PriceData.ledger0092.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0092_0000 k

private theorem core0093 : (catalogue 93).count=12 ∧ (catalogue 93).axis=0 ∧
    Numbers.base0093=Block.rawMatrix (catalogue 93).count (catalogue 93) := by decide +kernel

private theorem windows0093_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 93) PriceData.ledger0093 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 93) PriceData.ledger0093 12 0 Numbers.base0093
    (core0093).1 (core0093).2.1 (core0093).2.2 96 0 14 IntegerChecks.batch0093_0000 k

theorem numeric0093 (i : Fin PriceData.ledger0093.ticketCount) :
    Supported (catalogue 93) (PriceData.ledger0093.ticket i).terms
      (PriceData.ledger0093.ticket i).price (PriceData.ledger0093.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0093_0000 k

private theorem core0094 : (catalogue 94).count=11 ∧ (catalogue 94).axis=0 ∧
    Numbers.base0094=Block.rawMatrix (catalogue 94).count (catalogue 94) := by decide +kernel

private theorem windows0094_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 94) PriceData.ledger0094 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 94) PriceData.ledger0094 11 0 Numbers.base0094
    (core0094).1 (core0094).2.1 (core0094).2.2 96 0 15 IntegerChecks.batch0094_0000 k

theorem numeric0094 (i : Fin PriceData.ledger0094.ticketCount) :
    Supported (catalogue 94) (PriceData.ledger0094.ticket i).terms
      (PriceData.ledger0094.ticket i).price (PriceData.ledger0094.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0094_0000 k

private theorem core0095 : (catalogue 95).count=11 ∧ (catalogue 95).axis=0 ∧
    Numbers.base0095=Block.rawMatrix (catalogue 95).count (catalogue 95) := by decide +kernel

private theorem windows0095_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 95) PriceData.ledger0095 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 95) PriceData.ledger0095 11 0 Numbers.base0095
    (core0095).1 (core0095).2.1 (core0095).2.2 96 0 12 IntegerChecks.batch0095_0000 k

theorem numeric0095 (i : Fin PriceData.ledger0095.ticketCount) :
    Supported (catalogue 95) (PriceData.ledger0095.ticket i).terms
      (PriceData.ledger0095.ticket i).price (PriceData.ledger0095.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0095_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0099 : (catalogue 99).count=10 ∧ (catalogue 99).axis=0 ∧
    Numbers.base0099=Block.rawMatrix (catalogue 99).count (catalogue 99) := by decide +kernel

private theorem windows0099_0000 (k : Fin 42) :
    Arithmetic.window (catalogue 99) PriceData.ledger0099 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 99) PriceData.ledger0099 10 0 Numbers.base0099
    (core0099).1 (core0099).2.1 (core0099).2.2 96 0 42 IntegerChecks.batch0099_0000 k

theorem numeric0099 (i : Fin PriceData.ledger0099.ticketCount) :
    Supported (catalogue 99) (PriceData.ledger0099.ticket i).terms
      (PriceData.ledger0099.ticket i).price (PriceData.ledger0099.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 42 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0099_0000 k

private theorem core0100 : (catalogue 100).count=9 ∧ (catalogue 100).axis=0 ∧
    Numbers.base0100=Block.rawMatrix (catalogue 100).count (catalogue 100) := by decide +kernel

private theorem windows0100_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 100) PriceData.ledger0100 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 100) PriceData.ledger0100 9 0 Numbers.base0100
    (core0100).1 (core0100).2.1 (core0100).2.2 96 0 11 IntegerChecks.batch0100_0000 k

theorem numeric0100 (i : Fin PriceData.ledger0100.ticketCount) :
    Supported (catalogue 100) (PriceData.ledger0100.ticket i).terms
      (PriceData.ledger0100.ticket i).price (PriceData.ledger0100.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0100_0000 k

private theorem core0101 : (catalogue 101).count=10 ∧ (catalogue 101).axis=0 ∧
    Numbers.base0101=Block.rawMatrix (catalogue 101).count (catalogue 101) := by decide +kernel

private theorem windows0101_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 101) PriceData.ledger0101 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 101) PriceData.ledger0101 10 0 Numbers.base0101
    (core0101).1 (core0101).2.1 (core0101).2.2 96 0 11 IntegerChecks.batch0101_0000 k

theorem numeric0101 (i : Fin PriceData.ledger0101.ticketCount) :
    Supported (catalogue 101) (PriceData.ledger0101.ticket i).terms
      (PriceData.ledger0101.ticket i).price (PriceData.ledger0101.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0101_0000 k

private theorem core0102 : (catalogue 102).count=11 ∧ (catalogue 102).axis=0 ∧
    Numbers.base0102=Block.rawMatrix (catalogue 102).count (catalogue 102) := by decide +kernel

private theorem windows0102_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 102) PriceData.ledger0102 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 102) PriceData.ledger0102 11 0 Numbers.base0102
    (core0102).1 (core0102).2.1 (core0102).2.2 96 0 14 IntegerChecks.batch0102_0000 k

theorem numeric0102 (i : Fin PriceData.ledger0102.ticketCount) :
    Supported (catalogue 102) (PriceData.ledger0102.ticket i).terms
      (PriceData.ledger0102.ticket i).price (PriceData.ledger0102.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0102_0000 k

private theorem core0103 : (catalogue 103).count=9 ∧ (catalogue 103).axis=0 ∧
    Numbers.base0103=Block.rawMatrix (catalogue 103).count (catalogue 103) := by decide +kernel

private theorem windows0103_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 103) PriceData.ledger0103 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 103) PriceData.ledger0103 9 0 Numbers.base0103
    (core0103).1 (core0103).2.1 (core0103).2.2 96 0 8 IntegerChecks.batch0103_0000 k

theorem numeric0103 (i : Fin PriceData.ledger0103.ticketCount) :
    Supported (catalogue 103) (PriceData.ledger0103.ticket i).terms
      (PriceData.ledger0103.ticket i).price (PriceData.ledger0103.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0103_0000 k

private theorem core0104 : (catalogue 104).count=10 ∧ (catalogue 104).axis=0 ∧
    Numbers.base0104=Block.rawMatrix (catalogue 104).count (catalogue 104) := by decide +kernel

private theorem windows0104_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 104) PriceData.ledger0104 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 104) PriceData.ledger0104 10 0 Numbers.base0104
    (core0104).1 (core0104).2.1 (core0104).2.2 96 0 11 IntegerChecks.batch0104_0000 k

theorem numeric0104 (i : Fin PriceData.ledger0104.ticketCount) :
    Supported (catalogue 104) (PriceData.ledger0104.ticket i).terms
      (PriceData.ledger0104.ticket i).price (PriceData.ledger0104.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0104_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0106 : (catalogue 106).count=10 ∧ (catalogue 106).axis=0 ∧
    Numbers.base0106=Block.rawMatrix (catalogue 106).count (catalogue 106) := by decide +kernel

private theorem windows0106_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 106) PriceData.ledger0106 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 106) PriceData.ledger0106 10 0 Numbers.base0106
    (core0106).1 (core0106).2.1 (core0106).2.2 96 0 11 IntegerChecks.batch0106_0000 k

theorem numeric0106 (i : Fin PriceData.ledger0106.ticketCount) :
    Supported (catalogue 106) (PriceData.ledger0106.ticket i).terms
      (PriceData.ledger0106.ticket i).price (PriceData.ledger0106.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0106_0000 k

private theorem core0108 : (catalogue 108).count=10 ∧ (catalogue 108).axis=0 ∧
    Numbers.base0108=Block.rawMatrix (catalogue 108).count (catalogue 108) := by decide +kernel

private theorem windows0108_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 108) PriceData.ledger0108 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 108) PriceData.ledger0108 10 0 Numbers.base0108
    (core0108).1 (core0108).2.1 (core0108).2.2 96 0 10 IntegerChecks.batch0108_0000 k

theorem numeric0108 (i : Fin PriceData.ledger0108.ticketCount) :
    Supported (catalogue 108) (PriceData.ledger0108.ticket i).terms
      (PriceData.ledger0108.ticket i).price (PriceData.ledger0108.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0108_0000 k

private theorem core0110 : (catalogue 110).count=10 ∧ (catalogue 110).axis=0 ∧
    Numbers.base0110=Block.rawMatrix (catalogue 110).count (catalogue 110) := by decide +kernel

private theorem windows0110_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 110) PriceData.ledger0110 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 110) PriceData.ledger0110 10 0 Numbers.base0110
    (core0110).1 (core0110).2.1 (core0110).2.2 96 0 11 IntegerChecks.batch0110_0000 k

theorem numeric0110 (i : Fin PriceData.ledger0110.ticketCount) :
    Supported (catalogue 110) (PriceData.ledger0110.ticket i).terms
      (PriceData.ledger0110.ticket i).price (PriceData.ledger0110.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0110_0000 k

private theorem core0111 : (catalogue 111).count=10 ∧ (catalogue 111).axis=0 ∧
    Numbers.base0111=Block.rawMatrix (catalogue 111).count (catalogue 111) := by decide +kernel

private theorem windows0111_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 111) PriceData.ledger0111 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 111) PriceData.ledger0111 10 0 Numbers.base0111
    (core0111).1 (core0111).2.1 (core0111).2.2 96 0 10 IntegerChecks.batch0111_0000 k

theorem numeric0111 (i : Fin PriceData.ledger0111.ticketCount) :
    Supported (catalogue 111) (PriceData.ledger0111.ticket i).terms
      (PriceData.ledger0111.ticket i).price (PriceData.ledger0111.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0111_0000 k

private theorem core0112 : (catalogue 112).count=11 ∧ (catalogue 112).axis=0 ∧
    Numbers.base0112=Block.rawMatrix (catalogue 112).count (catalogue 112) := by decide +kernel

private theorem windows0112_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 112) PriceData.ledger0112 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 112) PriceData.ledger0112 11 0 Numbers.base0112
    (core0112).1 (core0112).2.1 (core0112).2.2 96 0 12 IntegerChecks.batch0112_0000 k

theorem numeric0112 (i : Fin PriceData.ledger0112.ticketCount) :
    Supported (catalogue 112) (PriceData.ledger0112.ticket i).terms
      (PriceData.ledger0112.ticket i).price (PriceData.ledger0112.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0112_0000 k

private theorem core0113 : (catalogue 113).count=10 ∧ (catalogue 113).axis=0 ∧
    Numbers.base0113=Block.rawMatrix (catalogue 113).count (catalogue 113) := by decide +kernel

private theorem windows0113_0000 (k : Fin 33) :
    Arithmetic.window (catalogue 113) PriceData.ledger0113 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 113) PriceData.ledger0113 10 0 Numbers.base0113
    (core0113).1 (core0113).2.1 (core0113).2.2 96 0 33 IntegerChecks.batch0113_0000 k

theorem numeric0113 (i : Fin PriceData.ledger0113.ticketCount) :
    Supported (catalogue 113) (PriceData.ledger0113.ticket i).terms
      (PriceData.ledger0113.ticket i).price (PriceData.ledger0113.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 33 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0113_0000 k

private theorem core0114 : (catalogue 114).count=11 ∧ (catalogue 114).axis=0 ∧
    Numbers.base0114=Block.rawMatrix (catalogue 114).count (catalogue 114) := by decide +kernel

private theorem windows0114_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 114) PriceData.ledger0114 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 114) PriceData.ledger0114 11 0 Numbers.base0114
    (core0114).1 (core0114).2.1 (core0114).2.2 96 0 13 IntegerChecks.batch0114_0000 k

theorem numeric0114 (i : Fin PriceData.ledger0114.ticketCount) :
    Supported (catalogue 114) (PriceData.ledger0114.ticket i).terms
      (PriceData.ledger0114.ticket i).price (PriceData.ledger0114.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0114_0000 k

private theorem core0115 : (catalogue 115).count=10 ∧ (catalogue 115).axis=0 ∧
    Numbers.base0115=Block.rawMatrix (catalogue 115).count (catalogue 115) := by decide +kernel

private theorem windows0115_0000 (k : Fin 40) :
    Arithmetic.window (catalogue 115) PriceData.ledger0115 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 115) PriceData.ledger0115 10 0 Numbers.base0115
    (core0115).1 (core0115).2.1 (core0115).2.2 96 0 40 IntegerChecks.batch0115_0000 k

theorem numeric0115 (i : Fin PriceData.ledger0115.ticketCount) :
    Supported (catalogue 115) (PriceData.ledger0115.ticket i).terms
      (PriceData.ledger0115.ticket i).price (PriceData.ledger0115.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 40 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0115_0000 k

private theorem core0116 : (catalogue 116).count=11 ∧ (catalogue 116).axis=0 ∧
    Numbers.base0116=Block.rawMatrix (catalogue 116).count (catalogue 116) := by decide +kernel

private theorem windows0116_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 116) PriceData.ledger0116 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 116) PriceData.ledger0116 11 0 Numbers.base0116
    (core0116).1 (core0116).2.1 (core0116).2.2 96 0 13 IntegerChecks.batch0116_0000 k

theorem numeric0116 (i : Fin PriceData.ledger0116.ticketCount) :
    Supported (catalogue 116) (PriceData.ledger0116.ticket i).terms
      (PriceData.ledger0116.ticket i).price (PriceData.ledger0116.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0116_0000 k

private theorem core0118 : (catalogue 118).count=10 ∧ (catalogue 118).axis=0 ∧
    Numbers.base0118=Block.rawMatrix (catalogue 118).count (catalogue 118) := by decide +kernel

private theorem windows0118_0000 (k : Fin 49) :
    Arithmetic.window (catalogue 118) PriceData.ledger0118 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 118) PriceData.ledger0118 10 0 Numbers.base0118
    (core0118).1 (core0118).2.1 (core0118).2.2 96 0 49 IntegerChecks.batch0118_0000 k

theorem numeric0118 (i : Fin PriceData.ledger0118.ticketCount) :
    Supported (catalogue 118) (PriceData.ledger0118.ticket i).terms
      (PriceData.ledger0118.ticket i).price (PriceData.ledger0118.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 49 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0118_0000 k

private theorem core0120 : (catalogue 120).count=11 ∧ (catalogue 120).axis=0 ∧
    Numbers.base0120=Block.rawMatrix (catalogue 120).count (catalogue 120) := by decide +kernel

private theorem windows0120_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 120) PriceData.ledger0120 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 120) PriceData.ledger0120 11 0 Numbers.base0120
    (core0120).1 (core0120).2.1 (core0120).2.2 96 0 15 IntegerChecks.batch0120_0000 k

theorem numeric0120 (i : Fin PriceData.ledger0120.ticketCount) :
    Supported (catalogue 120) (PriceData.ledger0120.ticket i).terms
      (PriceData.ledger0120.ticket i).price (PriceData.ledger0120.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0120_0000 k

private theorem core0121 : (catalogue 121).count=10 ∧ (catalogue 121).axis=0 ∧
    Numbers.base0121=Block.rawMatrix (catalogue 121).count (catalogue 121) := by decide +kernel

private theorem windows0121_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 121) PriceData.ledger0121 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 121) PriceData.ledger0121 10 0 Numbers.base0121
    (core0121).1 (core0121).2.1 (core0121).2.2 96 0 11 IntegerChecks.batch0121_0000 k

theorem numeric0121 (i : Fin PriceData.ledger0121.ticketCount) :
    Supported (catalogue 121) (PriceData.ledger0121.ticket i).terms
      (PriceData.ledger0121.ticket i).price (PriceData.ledger0121.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0121_0000 k

private theorem core0123 : (catalogue 123).count=11 ∧ (catalogue 123).axis=0 ∧
    Numbers.base0123=Block.rawMatrix (catalogue 123).count (catalogue 123) := by decide +kernel

private theorem windows0123_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 123) PriceData.ledger0123 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 123) PriceData.ledger0123 11 0 Numbers.base0123
    (core0123).1 (core0123).2.1 (core0123).2.2 96 0 12 IntegerChecks.batch0123_0000 k

theorem numeric0123 (i : Fin PriceData.ledger0123.ticketCount) :
    Supported (catalogue 123) (PriceData.ledger0123.ticket i).terms
      (PriceData.ledger0123.ticket i).price (PriceData.ledger0123.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0123_0000 k

private theorem core0124 : (catalogue 124).count=11 ∧ (catalogue 124).axis=0 ∧
    Numbers.base0124=Block.rawMatrix (catalogue 124).count (catalogue 124) := by decide +kernel

private theorem windows0124_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 124) PriceData.ledger0124 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 124) PriceData.ledger0124 11 0 Numbers.base0124
    (core0124).1 (core0124).2.1 (core0124).2.2 96 0 15 IntegerChecks.batch0124_0000 k

theorem numeric0124 (i : Fin PriceData.ledger0124.ticketCount) :
    Supported (catalogue 124) (PriceData.ledger0124.ticket i).terms
      (PriceData.ledger0124.ticket i).price (PriceData.ledger0124.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0124_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0131 : (catalogue 131).count=10 ∧ (catalogue 131).axis=0 ∧
    Numbers.base0131=Block.rawMatrix (catalogue 131).count (catalogue 131) := by decide +kernel

private theorem windows0131_0000 (k : Fin 47) :
    Arithmetic.window (catalogue 131) PriceData.ledger0131 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 131) PriceData.ledger0131 10 0 Numbers.base0131
    (core0131).1 (core0131).2.1 (core0131).2.2 96 0 47 IntegerChecks.batch0131_0000 k

theorem numeric0131 (i : Fin PriceData.ledger0131.ticketCount) :
    Supported (catalogue 131) (PriceData.ledger0131.ticket i).terms
      (PriceData.ledger0131.ticket i).price (PriceData.ledger0131.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 47 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0131_0000 k

private theorem core0132 : (catalogue 132).count=9 ∧ (catalogue 132).axis=0 ∧
    Numbers.base0132=Block.rawMatrix (catalogue 132).count (catalogue 132) := by decide +kernel

private theorem windows0132_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 132) PriceData.ledger0132 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 132) PriceData.ledger0132 9 0 Numbers.base0132
    (core0132).1 (core0132).2.1 (core0132).2.2 96 0 10 IntegerChecks.batch0132_0000 k

theorem numeric0132 (i : Fin PriceData.ledger0132.ticketCount) :
    Supported (catalogue 132) (PriceData.ledger0132.ticket i).terms
      (PriceData.ledger0132.ticket i).price (PriceData.ledger0132.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0132_0000 k

private theorem core0135 : (catalogue 135).count=9 ∧ (catalogue 135).axis=0 ∧
    Numbers.base0135=Block.rawMatrix (catalogue 135).count (catalogue 135) := by decide +kernel

private theorem windows0135_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 135) PriceData.ledger0135 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 135) PriceData.ledger0135 9 0 Numbers.base0135
    (core0135).1 (core0135).2.1 (core0135).2.2 96 0 8 IntegerChecks.batch0135_0000 k

theorem numeric0135 (i : Fin PriceData.ledger0135.ticketCount) :
    Supported (catalogue 135) (PriceData.ledger0135.ticket i).terms
      (PriceData.ledger0135.ticket i).price (PriceData.ledger0135.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0135_0000 k

end Levine.BookPair.PriceArithmetic
