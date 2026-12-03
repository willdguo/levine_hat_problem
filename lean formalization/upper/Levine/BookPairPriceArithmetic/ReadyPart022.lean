import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Part019B01
import Levine.BookPairInteger.Part022B00
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0091 : (catalogue 91).count=10 ∧ (catalogue 91).axis=0 ∧
    Numbers.base0091=Block.rawMatrix (catalogue 91).count (catalogue 91) := by decide +kernel

private theorem windows0091_0000 (k : Fin 35) :
    Arithmetic.window (catalogue 91) PriceData.ledger0091 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 91) PriceData.ledger0091 10 0 Numbers.base0091
    (core0091).1 (core0091).2.1 (core0091).2.2 96 0 35 IntegerChecks.batch0091_0000 k

theorem numeric0091 (i : Fin PriceData.ledger0091.ticketCount) :
    Supported (catalogue 91) (PriceData.ledger0091.ticket i).terms
      (PriceData.ledger0091.ticket i).price (PriceData.ledger0091.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 35 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0091_0000 k

private theorem core0133 : (catalogue 133).count=10 ∧ (catalogue 133).axis=0 ∧
    Numbers.base0133=Block.rawMatrix (catalogue 133).count (catalogue 133) := by decide +kernel

private theorem windows0133_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 133) PriceData.ledger0133 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 133) PriceData.ledger0133 10 0 Numbers.base0133
    (core0133).1 (core0133).2.1 (core0133).2.2 96 0 12 IntegerChecks.batch0133_0000 k

theorem numeric0133 (i : Fin PriceData.ledger0133.ticketCount) :
    Supported (catalogue 133) (PriceData.ledger0133.ticket i).terms
      (PriceData.ledger0133.ticket i).price (PriceData.ledger0133.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0133_0000 k

private theorem core0134 : (catalogue 134).count=11 ∧ (catalogue 134).axis=0 ∧
    Numbers.base0134=Block.rawMatrix (catalogue 134).count (catalogue 134) := by decide +kernel

private theorem windows0134_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 134) PriceData.ledger0134 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 134) PriceData.ledger0134 11 0 Numbers.base0134
    (core0134).1 (core0134).2.1 (core0134).2.2 96 0 17 IntegerChecks.batch0134_0000 k

theorem numeric0134 (i : Fin PriceData.ledger0134.ticketCount) :
    Supported (catalogue 134) (PriceData.ledger0134.ticket i).terms
      (PriceData.ledger0134.ticket i).price (PriceData.ledger0134.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0134_0000 k

end Levine.BookPair.PriceArithmetic
