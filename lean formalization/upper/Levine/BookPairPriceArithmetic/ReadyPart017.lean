import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Part014B00
import Levine.BookPairInteger.Part015B00
import Levine.BookPairInteger.Part015B01
import Levine.BookPairInteger.Part015B02
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0034 : (catalogue 34).count=10 ∧ (catalogue 34).axis=0 ∧
    Numbers.base0034=Block.rawMatrix (catalogue 34).count (catalogue 34) := by decide +kernel

private theorem windows0034_0000 (k : Fin 54) :
    Arithmetic.window (catalogue 34) PriceData.ledger0034 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 34) PriceData.ledger0034 10 0 Numbers.base0034
    (core0034).1 (core0034).2.1 (core0034).2.2 96 0 54 IntegerChecks.batch0034_0000 k

theorem numeric0034 (i : Fin PriceData.ledger0034.ticketCount) :
    Supported (catalogue 34) (PriceData.ledger0034.ticket i).terms
      (PriceData.ledger0034.ticket i).price (PriceData.ledger0034.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 54 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0034_0000 k

private theorem core0036 : (catalogue 36).count=10 ∧ (catalogue 36).axis=0 ∧
    Numbers.base0036=Block.rawMatrix (catalogue 36).count (catalogue 36) := by decide +kernel

private theorem windows0036_0000 (k : Fin 55) :
    Arithmetic.window (catalogue 36) PriceData.ledger0036 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 36) PriceData.ledger0036 10 0 Numbers.base0036
    (core0036).1 (core0036).2.1 (core0036).2.2 96 0 55 IntegerChecks.batch0036_0000 k

theorem numeric0036 (i : Fin PriceData.ledger0036.ticketCount) :
    Supported (catalogue 36) (PriceData.ledger0036.ticket i).terms
      (PriceData.ledger0036.ticket i).price (PriceData.ledger0036.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 55 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0036_0000 k

private theorem core0037 : (catalogue 37).count=10 ∧ (catalogue 37).axis=0 ∧
    Numbers.base0037=Block.rawMatrix (catalogue 37).count (catalogue 37) := by decide +kernel

private theorem windows0037_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 37) PriceData.ledger0037 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 37) PriceData.ledger0037 10 0 Numbers.base0037
    (core0037).1 (core0037).2.1 (core0037).2.2 96 0 11 IntegerChecks.batch0037_0000 k

theorem numeric0037 (i : Fin PriceData.ledger0037.ticketCount) :
    Supported (catalogue 37) (PriceData.ledger0037.ticket i).terms
      (PriceData.ledger0037.ticket i).price (PriceData.ledger0037.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0037_0000 k

private theorem core0038 : (catalogue 38).count=10 ∧ (catalogue 38).axis=0 ∧
    Numbers.base0038=Block.rawMatrix (catalogue 38).count (catalogue 38) := by decide +kernel

private theorem windows0038_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 38) PriceData.ledger0038 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 38) PriceData.ledger0038 10 0 Numbers.base0038
    (core0038).1 (core0038).2.1 (core0038).2.2 96 0 11 IntegerChecks.batch0038_0000 k

theorem numeric0038 (i : Fin PriceData.ledger0038.ticketCount) :
    Supported (catalogue 38) (PriceData.ledger0038.ticket i).terms
      (PriceData.ledger0038.ticket i).price (PriceData.ledger0038.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0038_0000 k

private theorem core0039 : (catalogue 39).count=11 ∧ (catalogue 39).axis=0 ∧
    Numbers.base0039=Block.rawMatrix (catalogue 39).count (catalogue 39) := by decide +kernel

private theorem windows0039_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 39) PriceData.ledger0039 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 39) PriceData.ledger0039 11 0 Numbers.base0039
    (core0039).1 (core0039).2.1 (core0039).2.2 96 0 17 IntegerChecks.batch0039_0000 k

theorem numeric0039 (i : Fin PriceData.ledger0039.ticketCount) :
    Supported (catalogue 39) (PriceData.ledger0039.ticket i).terms
      (PriceData.ledger0039.ticket i).price (PriceData.ledger0039.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0039_0000 k

private theorem core0040 : (catalogue 40).count=11 ∧ (catalogue 40).axis=0 ∧
    Numbers.base0040=Block.rawMatrix (catalogue 40).count (catalogue 40) := by decide +kernel

private theorem windows0040_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 40) PriceData.ledger0040 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 40) PriceData.ledger0040 11 0 Numbers.base0040
    (core0040).1 (core0040).2.1 (core0040).2.2 96 0 16 IntegerChecks.batch0040_0000 k

theorem numeric0040 (i : Fin PriceData.ledger0040.ticketCount) :
    Supported (catalogue 40) (PriceData.ledger0040.ticket i).terms
      (PriceData.ledger0040.ticket i).price (PriceData.ledger0040.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0040_0000 k

private theorem core0042 : (catalogue 42).count=11 ∧ (catalogue 42).axis=0 ∧
    Numbers.base0042=Block.rawMatrix (catalogue 42).count (catalogue 42) := by decide +kernel

private theorem windows0042_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 42) PriceData.ledger0042 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 42) PriceData.ledger0042 11 0 Numbers.base0042
    (core0042).1 (core0042).2.1 (core0042).2.2 96 0 16 IntegerChecks.batch0042_0000 k

theorem numeric0042 (i : Fin PriceData.ledger0042.ticketCount) :
    Supported (catalogue 42) (PriceData.ledger0042.ticket i).terms
      (PriceData.ledger0042.ticket i).price (PriceData.ledger0042.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0042_0000 k

private theorem core0043 : (catalogue 43).count=12 ∧ (catalogue 43).axis=0 ∧
    Numbers.base0043=Block.rawMatrix (catalogue 43).count (catalogue 43) := by decide +kernel

private theorem windows0043_0000 (k : Fin 21) :
    Arithmetic.window (catalogue 43) PriceData.ledger0043 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 43) PriceData.ledger0043 12 0 Numbers.base0043
    (core0043).1 (core0043).2.1 (core0043).2.2 96 0 21 IntegerChecks.batch0043_0000 k

theorem numeric0043 (i : Fin PriceData.ledger0043.ticketCount) :
    Supported (catalogue 43) (PriceData.ledger0043.ticket i).terms
      (PriceData.ledger0043.ticket i).price (PriceData.ledger0043.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 21 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0043_0000 k

private theorem core0044 : (catalogue 44).count=10 ∧ (catalogue 44).axis=0 ∧
    Numbers.base0044=Block.rawMatrix (catalogue 44).count (catalogue 44) := by decide +kernel

private theorem windows0044_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 44) PriceData.ledger0044 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 44) PriceData.ledger0044 10 0 Numbers.base0044
    (core0044).1 (core0044).2.1 (core0044).2.2 96 0 13 IntegerChecks.batch0044_0000 k

theorem numeric0044 (i : Fin PriceData.ledger0044.ticketCount) :
    Supported (catalogue 44) (PriceData.ledger0044.ticket i).terms
      (PriceData.ledger0044.ticket i).price (PriceData.ledger0044.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0044_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

end Levine.BookPair.PriceArithmetic
