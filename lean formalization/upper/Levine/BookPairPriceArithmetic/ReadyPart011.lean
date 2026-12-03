import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Part011B00
import Levine.BookPairInteger.Part011B01
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0025 : (catalogue 25).count=10 ∧ (catalogue 25).axis=0 ∧
    Numbers.base0025=Block.rawMatrix (catalogue 25).count (catalogue 25) := by decide +kernel

private theorem windows0025_0000 (k : Fin 84) :
    Arithmetic.window (catalogue 25) PriceData.ledger0025 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 25) PriceData.ledger0025 10 0 Numbers.base0025
    (core0025).1 (core0025).2.1 (core0025).2.2 96 0 84 IntegerChecks.batch0025_0000 k

theorem numeric0025 (i : Fin PriceData.ledger0025.ticketCount) :
    Supported (catalogue 25) (PriceData.ledger0025.ticket i).terms
      (PriceData.ledger0025.ticket i).price (PriceData.ledger0025.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 84 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0025_0000 k

private theorem core0026 : (catalogue 26).count=11 ∧ (catalogue 26).axis=0 ∧
    Numbers.base0026=Block.rawMatrix (catalogue 26).count (catalogue 26) := by decide +kernel

private theorem windows0026_0000 (k : Fin 22) :
    Arithmetic.window (catalogue 26) PriceData.ledger0026 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 26) PriceData.ledger0026 11 0 Numbers.base0026
    (core0026).1 (core0026).2.1 (core0026).2.2 96 0 22 IntegerChecks.batch0026_0000 k

theorem numeric0026 (i : Fin PriceData.ledger0026.ticketCount) :
    Supported (catalogue 26) (PriceData.ledger0026.ticket i).terms
      (PriceData.ledger0026.ticket i).price (PriceData.ledger0026.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 22 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0026_0000 k

private theorem core0028 : (catalogue 28).count=10 ∧ (catalogue 28).axis=0 ∧
    Numbers.base0028=Block.rawMatrix (catalogue 28).count (catalogue 28) := by decide +kernel

private theorem windows0028_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 28) PriceData.ledger0028 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 28) PriceData.ledger0028 10 0 Numbers.base0028
    (core0028).1 (core0028).2.1 (core0028).2.2 96 0 14 IntegerChecks.batch0028_0000 k

theorem numeric0028 (i : Fin PriceData.ledger0028.ticketCount) :
    Supported (catalogue 28) (PriceData.ledger0028.ticket i).terms
      (PriceData.ledger0028.ticket i).price (PriceData.ledger0028.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0028_0000 k

private theorem core0029 : (catalogue 29).count=11 ∧ (catalogue 29).axis=0 ∧
    Numbers.base0029=Block.rawMatrix (catalogue 29).count (catalogue 29) := by decide +kernel

private theorem windows0029_0000 (k : Fin 22) :
    Arithmetic.window (catalogue 29) PriceData.ledger0029 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 29) PriceData.ledger0029 11 0 Numbers.base0029
    (core0029).1 (core0029).2.1 (core0029).2.2 96 0 22 IntegerChecks.batch0029_0000 k

theorem numeric0029 (i : Fin PriceData.ledger0029.ticketCount) :
    Supported (catalogue 29) (PriceData.ledger0029.ticket i).terms
      (PriceData.ledger0029.ticket i).price (PriceData.ledger0029.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 22 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0029_0000 k

end Levine.BookPair.PriceArithmetic
