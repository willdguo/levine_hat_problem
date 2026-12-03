import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Part017B00
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0063 : (catalogue 63).count=13 ∧ (catalogue 63).axis=0 ∧
    Numbers.base0063=Block.rawMatrix (catalogue 63).count (catalogue 63) := by decide +kernel

private theorem windows0063_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 63) PriceData.ledger0063 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 63) PriceData.ledger0063 13 0 Numbers.base0063
    (core0063).1 (core0063).2.1 (core0063).2.2 96 0 16 IntegerChecks.batch0063_0000 k

theorem numeric0063 (i : Fin PriceData.ledger0063.ticketCount) :
    Supported (catalogue 63) (PriceData.ledger0063.ticket i).terms
      (PriceData.ledger0063.ticket i).price (PriceData.ledger0063.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0063_0000 k

private theorem core0064 : (catalogue 64).count=13 ∧ (catalogue 64).axis=0 ∧
    Numbers.base0064=Block.rawMatrix (catalogue 64).count (catalogue 64) := by decide +kernel

private theorem windows0064_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 64) PriceData.ledger0064 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 64) PriceData.ledger0064 13 0 Numbers.base0064
    (core0064).1 (core0064).2.1 (core0064).2.2 96 0 16 IntegerChecks.batch0064_0000 k

theorem numeric0064 (i : Fin PriceData.ledger0064.ticketCount) :
    Supported (catalogue 64) (PriceData.ledger0064.ticket i).terms
      (PriceData.ledger0064.ticket i).price (PriceData.ledger0064.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0064_0000 k

private theorem core0065 : (catalogue 65).count=14 ∧ (catalogue 65).axis=0 ∧
    Numbers.base0065=Block.rawMatrix (catalogue 65).count (catalogue 65) := by decide +kernel

private theorem windows0065_0000 (k : Fin 18) :
    Arithmetic.window (catalogue 65) PriceData.ledger0065 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 65) PriceData.ledger0065 14 0 Numbers.base0065
    (core0065).1 (core0065).2.1 (core0065).2.2 96 0 18 IntegerChecks.batch0065_0000 k

theorem numeric0065 (i : Fin PriceData.ledger0065.ticketCount) :
    Supported (catalogue 65) (PriceData.ledger0065.ticket i).terms
      (PriceData.ledger0065.ticket i).price (PriceData.ledger0065.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 18 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0065_0000 k

end Levine.BookPair.PriceArithmetic
