import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairClassModels.Part4
import Levine.BookPairInteger.Part079B00
import Levine.BookPairInteger.Part079B01
import Levine.BookPairInteger.Part079B02
import Levine.BookPairInteger.Part079B03
import Levine.BookPairInteger.Part079B04
import Levine.BookPairInteger.Part080B00
import Levine.BookPairInteger.Part080B01
import Levine.BookPairInteger.Part080B02
import Levine.BookPairInteger.Part081B00
import Levine.BookPairInteger.Part081B01
import Levine.BookPairInteger.Part081B02
import Levine.BookPairInteger.Part081B03
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8232 : (catalogue 8232).count=8 ∧ (catalogue 8232).axis=2 ∧
    Numbers.base8232=Block.rawMatrix (catalogue 8232).count (catalogue 8232) := by decide +kernel

private theorem windows8232_0000 (k : Fin 53) :
    Arithmetic.window (catalogue 8232) PriceData.ledger8232 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8232) PriceData.ledger8232 8 2 Numbers.base8232
    (core8232).1 (core8232).2.1 (core8232).2.2 96 0 53 IntegerChecks.batch8232_0000 k

theorem numeric8232 (i : Fin PriceData.ledger8232.ticketCount) :
    Supported (catalogue 8232) (PriceData.ledger8232.ticket i).terms
      (PriceData.ledger8232.ticket i).price (PriceData.ledger8232.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 53 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8232_0000 k

private theorem core8233 : (catalogue 8233).count=9 ∧ (catalogue 8233).axis=2 ∧
    Numbers.base8233=Block.rawMatrix (catalogue 8233).count (catalogue 8233) := by decide +kernel

private theorem windows8233_0000 (k : Fin 60) :
    Arithmetic.window (catalogue 8233) PriceData.ledger8233 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8233) PriceData.ledger8233 9 2 Numbers.base8233
    (core8233).1 (core8233).2.1 (core8233).2.2 96 0 60 IntegerChecks.batch8233_0000 k

theorem numeric8233 (i : Fin PriceData.ledger8233.ticketCount) :
    Supported (catalogue 8233) (PriceData.ledger8233.ticket i).terms
      (PriceData.ledger8233.ticket i).price (PriceData.ledger8233.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 60 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8233_0000 k

private theorem core8234 : (catalogue 8234).count=9 ∧ (catalogue 8234).axis=2 ∧
    Numbers.base8234=Block.rawMatrix (catalogue 8234).count (catalogue 8234) := by decide +kernel

private theorem windows8234_0000 (k : Fin 56) :
    Arithmetic.window (catalogue 8234) PriceData.ledger8234 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8234) PriceData.ledger8234 9 2 Numbers.base8234
    (core8234).1 (core8234).2.1 (core8234).2.2 96 0 56 IntegerChecks.batch8234_0000 k

theorem numeric8234 (i : Fin PriceData.ledger8234.ticketCount) :
    Supported (catalogue 8234) (PriceData.ledger8234.ticket i).terms
      (PriceData.ledger8234.ticket i).price (PriceData.ledger8234.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 56 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8234_0000 k

private theorem core8235 : (catalogue 8235).count=8 ∧ (catalogue 8235).axis=2 ∧
    Numbers.base8235=Block.rawMatrix (catalogue 8235).count (catalogue 8235) := by decide +kernel

private theorem windows8235_0000 (k : Fin 20) :
    Arithmetic.window (catalogue 8235) PriceData.ledger8235 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8235) PriceData.ledger8235 8 2 Numbers.base8235
    (core8235).1 (core8235).2.1 (core8235).2.2 96 0 20 IntegerChecks.batch8235_0000 k

theorem numeric8235 (i : Fin PriceData.ledger8235.ticketCount) :
    Supported (catalogue 8235) (PriceData.ledger8235.ticket i).terms
      (PriceData.ledger8235.ticket i).price (PriceData.ledger8235.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 20 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8235_0000 k

private theorem core8236 : (catalogue 8236).count=8 ∧ (catalogue 8236).axis=2 ∧
    Numbers.base8236=Block.rawMatrix (catalogue 8236).count (catalogue 8236) := by decide +kernel

private theorem windows8236_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 8236) PriceData.ledger8236 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8236) PriceData.ledger8236 8 2 Numbers.base8236
    (core8236).1 (core8236).2.1 (core8236).2.2 96 0 14 IntegerChecks.batch8236_0000 k

theorem numeric8236 (i : Fin PriceData.ledger8236.ticketCount) :
    Supported (catalogue 8236) (PriceData.ledger8236.ticket i).terms
      (PriceData.ledger8236.ticket i).price (PriceData.ledger8236.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8236_0000 k

private theorem core8237 : (catalogue 8237).count=8 ∧ (catalogue 8237).axis=2 ∧
    Numbers.base8237=Block.rawMatrix (catalogue 8237).count (catalogue 8237) := by decide +kernel

private theorem windows8237_0000 (k : Fin 28) :
    Arithmetic.window (catalogue 8237) PriceData.ledger8237 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8237) PriceData.ledger8237 8 2 Numbers.base8237
    (core8237).1 (core8237).2.1 (core8237).2.2 96 0 28 IntegerChecks.batch8237_0000 k

theorem numeric8237 (i : Fin PriceData.ledger8237.ticketCount) :
    Supported (catalogue 8237) (PriceData.ledger8237.ticket i).terms
      (PriceData.ledger8237.ticket i).price (PriceData.ledger8237.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 28 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8237_0000 k

private theorem core8238 : (catalogue 8238).count=9 ∧ (catalogue 8238).axis=2 ∧
    Numbers.base8238=Block.rawMatrix (catalogue 8238).count (catalogue 8238) := by decide +kernel

private theorem windows8238_0000 (k : Fin 21) :
    Arithmetic.window (catalogue 8238) PriceData.ledger8238 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8238) PriceData.ledger8238 9 2 Numbers.base8238
    (core8238).1 (core8238).2.1 (core8238).2.2 96 0 21 IntegerChecks.batch8238_0000 k

theorem numeric8238 (i : Fin PriceData.ledger8238.ticketCount) :
    Supported (catalogue 8238) (PriceData.ledger8238.ticket i).terms
      (PriceData.ledger8238.ticket i).price (PriceData.ledger8238.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 21 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8238_0000 k

private theorem core8239 : (catalogue 8239).count=8 ∧ (catalogue 8239).axis=2 ∧
    Numbers.base8239=Block.rawMatrix (catalogue 8239).count (catalogue 8239) := by decide +kernel

private theorem windows8239_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8239) PriceData.ledger8239 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8239) PriceData.ledger8239 8 2 Numbers.base8239
    (core8239).1 (core8239).2.1 (core8239).2.2 96 0 12 IntegerChecks.batch8239_0000 k

theorem numeric8239 (i : Fin PriceData.ledger8239.ticketCount) :
    Supported (catalogue 8239) (PriceData.ledger8239.ticket i).terms
      (PriceData.ledger8239.ticket i).price (PriceData.ledger8239.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8239_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8240 : (catalogue 8240).count=8 ∧ (catalogue 8240).axis=2 ∧
    Numbers.base8240=Block.rawMatrix (catalogue 8240).count (catalogue 8240) := by decide +kernel

private theorem windows8240_0000 (k : Fin 30) :
    Arithmetic.window (catalogue 8240) PriceData.ledger8240 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8240) PriceData.ledger8240 8 2 Numbers.base8240
    (core8240).1 (core8240).2.1 (core8240).2.2 96 0 30 IntegerChecks.batch8240_0000 k

theorem numeric8240 (i : Fin PriceData.ledger8240.ticketCount) :
    Supported (catalogue 8240) (PriceData.ledger8240.ticket i).terms
      (PriceData.ledger8240.ticket i).price (PriceData.ledger8240.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 30 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8240_0000 k

private theorem core8241 : (catalogue 8241).count=9 ∧ (catalogue 8241).axis=2 ∧
    Numbers.base8241=Block.rawMatrix (catalogue 8241).count (catalogue 8241) := by decide +kernel

private theorem windows8241_0000 (k : Fin 22) :
    Arithmetic.window (catalogue 8241) PriceData.ledger8241 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8241) PriceData.ledger8241 9 2 Numbers.base8241
    (core8241).1 (core8241).2.1 (core8241).2.2 96 0 22 IntegerChecks.batch8241_0000 k

theorem numeric8241 (i : Fin PriceData.ledger8241.ticketCount) :
    Supported (catalogue 8241) (PriceData.ledger8241.ticket i).terms
      (PriceData.ledger8241.ticket i).price (PriceData.ledger8241.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 22 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8241_0000 k

private theorem core8242 : (catalogue 8242).count=8 ∧ (catalogue 8242).axis=2 ∧
    Numbers.base8242=Block.rawMatrix (catalogue 8242).count (catalogue 8242) := by decide +kernel

private theorem windows8242_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8242) PriceData.ledger8242 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8242) PriceData.ledger8242 8 2 Numbers.base8242
    (core8242).1 (core8242).2.1 (core8242).2.2 96 0 12 IntegerChecks.batch8242_0000 k

theorem numeric8242 (i : Fin PriceData.ledger8242.ticketCount) :
    Supported (catalogue 8242) (PriceData.ledger8242.ticket i).terms
      (PriceData.ledger8242.ticket i).price (PriceData.ledger8242.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8242_0000 k

private theorem core8244 : (catalogue 8244).count=11 ∧ (catalogue 8244).axis=2 ∧
    Numbers.base8244=Block.rawMatrix (catalogue 8244).count (catalogue 8244) := by decide +kernel

private theorem windows8244_0000 (k : Fin 42) :
    Arithmetic.window (catalogue 8244) PriceData.ledger8244 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8244) PriceData.ledger8244 11 2 Numbers.base8244
    (core8244).1 (core8244).2.1 (core8244).2.2 96 0 42 IntegerChecks.batch8244_0000 k

theorem numeric8244 (i : Fin PriceData.ledger8244.ticketCount) :
    Supported (catalogue 8244) (PriceData.ledger8244.ticket i).terms
      (PriceData.ledger8244.ticket i).price (PriceData.ledger8244.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 42 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8244_0000 k

private theorem core8245 : (catalogue 8245).count=10 ∧ (catalogue 8245).axis=2 ∧
    Numbers.base8245=Block.rawMatrix (catalogue 8245).count (catalogue 8245) := by decide +kernel

private theorem windows8245_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 8245) PriceData.ledger8245 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8245) PriceData.ledger8245 10 2 Numbers.base8245
    (core8245).1 (core8245).2.1 (core8245).2.2 96 0 13 IntegerChecks.batch8245_0000 k

theorem numeric8245 (i : Fin PriceData.ledger8245.ticketCount) :
    Supported (catalogue 8245) (PriceData.ledger8245.ticket i).terms
      (PriceData.ledger8245.ticket i).price (PriceData.ledger8245.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8245_0000 k

private theorem core8246 : (catalogue 8246).count=11 ∧ (catalogue 8246).axis=2 ∧
    Numbers.base8246=Block.rawMatrix (catalogue 8246).count (catalogue 8246) := by decide +kernel

private theorem windows8246_0000 (k : Fin 26) :
    Arithmetic.window (catalogue 8246) PriceData.ledger8246 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8246) PriceData.ledger8246 11 2 Numbers.base8246
    (core8246).1 (core8246).2.1 (core8246).2.2 96 0 26 IntegerChecks.batch8246_0000 k

theorem numeric8246 (i : Fin PriceData.ledger8246.ticketCount) :
    Supported (catalogue 8246) (PriceData.ledger8246.ticket i).terms
      (PriceData.ledger8246.ticket i).price (PriceData.ledger8246.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 26 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8246_0000 k

private theorem core8247 : (catalogue 8247).count=10 ∧ (catalogue 8247).axis=2 ∧
    Numbers.base8247=Block.rawMatrix (catalogue 8247).count (catalogue 8247) := by decide +kernel

private theorem windows8247_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8247) PriceData.ledger8247 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8247) PriceData.ledger8247 10 2 Numbers.base8247
    (core8247).1 (core8247).2.1 (core8247).2.2 96 0 11 IntegerChecks.batch8247_0000 k

theorem numeric8247 (i : Fin PriceData.ledger8247.ticketCount) :
    Supported (catalogue 8247) (PriceData.ledger8247.ticket i).terms
      (PriceData.ledger8247.ticket i).price (PriceData.ledger8247.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8247_0000 k

private theorem core8248 : (catalogue 8248).count=11 ∧ (catalogue 8248).axis=2 ∧
    Numbers.base8248=Block.rawMatrix (catalogue 8248).count (catalogue 8248) := by decide +kernel

private theorem windows8248_0000 (k : Fin 24) :
    Arithmetic.window (catalogue 8248) PriceData.ledger8248 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8248) PriceData.ledger8248 11 2 Numbers.base8248
    (core8248).1 (core8248).2.1 (core8248).2.2 96 0 24 IntegerChecks.batch8248_0000 k

theorem numeric8248 (i : Fin PriceData.ledger8248.ticketCount) :
    Supported (catalogue 8248) (PriceData.ledger8248.ticket i).terms
      (PriceData.ledger8248.ticket i).price (PriceData.ledger8248.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 24 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8248_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8249 : (catalogue 8249).count=10 ∧ (catalogue 8249).axis=2 ∧
    Numbers.base8249=Block.rawMatrix (catalogue 8249).count (catalogue 8249) := by decide +kernel

private theorem windows8249_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8249) PriceData.ledger8249 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8249) PriceData.ledger8249 10 2 Numbers.base8249
    (core8249).1 (core8249).2.1 (core8249).2.2 96 0 11 IntegerChecks.batch8249_0000 k

theorem numeric8249 (i : Fin PriceData.ledger8249.ticketCount) :
    Supported (catalogue 8249) (PriceData.ledger8249.ticket i).terms
      (PriceData.ledger8249.ticket i).price (PriceData.ledger8249.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8249_0000 k

private theorem core8250 : (catalogue 8250).count=10 ∧ (catalogue 8250).axis=2 ∧
    Numbers.base8250=Block.rawMatrix (catalogue 8250).count (catalogue 8250) := by decide +kernel

private theorem windows8250_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8250) PriceData.ledger8250 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8250) PriceData.ledger8250 10 2 Numbers.base8250
    (core8250).1 (core8250).2.1 (core8250).2.2 96 0 11 IntegerChecks.batch8250_0000 k

theorem numeric8250 (i : Fin PriceData.ledger8250.ticketCount) :
    Supported (catalogue 8250) (PriceData.ledger8250.ticket i).terms
      (PriceData.ledger8250.ticket i).price (PriceData.ledger8250.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8250_0000 k

private theorem core8251 : (catalogue 8251).count=10 ∧ (catalogue 8251).axis=2 ∧
    Numbers.base8251=Block.rawMatrix (catalogue 8251).count (catalogue 8251) := by decide +kernel

private theorem windows8251_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8251) PriceData.ledger8251 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8251) PriceData.ledger8251 10 2 Numbers.base8251
    (core8251).1 (core8251).2.1 (core8251).2.2 96 0 10 IntegerChecks.batch8251_0000 k

theorem numeric8251 (i : Fin PriceData.ledger8251.ticketCount) :
    Supported (catalogue 8251) (PriceData.ledger8251.ticket i).terms
      (PriceData.ledger8251.ticket i).price (PriceData.ledger8251.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8251_0000 k

private theorem core8252 : (catalogue 8252).count=10 ∧ (catalogue 8252).axis=2 ∧
    Numbers.base8252=Block.rawMatrix (catalogue 8252).count (catalogue 8252) := by decide +kernel

private theorem windows8252_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8252) PriceData.ledger8252 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8252) PriceData.ledger8252 10 2 Numbers.base8252
    (core8252).1 (core8252).2.1 (core8252).2.2 96 0 11 IntegerChecks.batch8252_0000 k

theorem numeric8252 (i : Fin PriceData.ledger8252.ticketCount) :
    Supported (catalogue 8252) (PriceData.ledger8252.ticket i).terms
      (PriceData.ledger8252.ticket i).price (PriceData.ledger8252.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8252_0000 k

private theorem core8253 : (catalogue 8253).count=10 ∧ (catalogue 8253).axis=2 ∧
    Numbers.base8253=Block.rawMatrix (catalogue 8253).count (catalogue 8253) := by decide +kernel

private theorem windows8253_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8253) PriceData.ledger8253 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8253) PriceData.ledger8253 10 2 Numbers.base8253
    (core8253).1 (core8253).2.1 (core8253).2.2 96 0 11 IntegerChecks.batch8253_0000 k

theorem numeric8253 (i : Fin PriceData.ledger8253.ticketCount) :
    Supported (catalogue 8253) (PriceData.ledger8253.ticket i).terms
      (PriceData.ledger8253.ticket i).price (PriceData.ledger8253.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8253_0000 k

private theorem core8254 : (catalogue 8254).count=10 ∧ (catalogue 8254).axis=2 ∧
    Numbers.base8254=Block.rawMatrix (catalogue 8254).count (catalogue 8254) := by decide +kernel

private theorem windows8254_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8254) PriceData.ledger8254 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8254) PriceData.ledger8254 10 2 Numbers.base8254
    (core8254).1 (core8254).2.1 (core8254).2.2 96 0 12 IntegerChecks.batch8254_0000 k

theorem numeric8254 (i : Fin PriceData.ledger8254.ticketCount) :
    Supported (catalogue 8254) (PriceData.ledger8254.ticket i).terms
      (PriceData.ledger8254.ticket i).price (PriceData.ledger8254.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8254_0000 k

private theorem core8255 : (catalogue 8255).count=10 ∧ (catalogue 8255).axis=2 ∧
    Numbers.base8255=Block.rawMatrix (catalogue 8255).count (catalogue 8255) := by decide +kernel

private theorem windows8255_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8255) PriceData.ledger8255 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8255) PriceData.ledger8255 10 2 Numbers.base8255
    (core8255).1 (core8255).2.1 (core8255).2.2 96 0 11 IntegerChecks.batch8255_0000 k

theorem numeric8255 (i : Fin PriceData.ledger8255.ticketCount) :
    Supported (catalogue 8255) (PriceData.ledger8255.ticket i).terms
      (PriceData.ledger8255.ticket i).price (PriceData.ledger8255.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8255_0000 k

private theorem core8256 : (catalogue 8256).count=10 ∧ (catalogue 8256).axis=2 ∧
    Numbers.base8256=Block.rawMatrix (catalogue 8256).count (catalogue 8256) := by decide +kernel

private theorem windows8256_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8256) PriceData.ledger8256 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8256) PriceData.ledger8256 10 2 Numbers.base8256
    (core8256).1 (core8256).2.1 (core8256).2.2 96 0 11 IntegerChecks.batch8256_0000 k

theorem numeric8256 (i : Fin PriceData.ledger8256.ticketCount) :
    Supported (catalogue 8256) (PriceData.ledger8256.ticket i).terms
      (PriceData.ledger8256.ticket i).price (PriceData.ledger8256.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8256_0000 k

private theorem core8257 : (catalogue 8257).count=10 ∧ (catalogue 8257).axis=2 ∧
    Numbers.base8257=Block.rawMatrix (catalogue 8257).count (catalogue 8257) := by decide +kernel

private theorem windows8257_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8257) PriceData.ledger8257 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8257) PriceData.ledger8257 10 2 Numbers.base8257
    (core8257).1 (core8257).2.1 (core8257).2.2 96 0 10 IntegerChecks.batch8257_0000 k

theorem numeric8257 (i : Fin PriceData.ledger8257.ticketCount) :
    Supported (catalogue 8257) (PriceData.ledger8257.ticket i).terms
      (PriceData.ledger8257.ticket i).price (PriceData.ledger8257.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8257_0000 k

private theorem core8258 : (catalogue 8258).count=10 ∧ (catalogue 8258).axis=2 ∧
    Numbers.base8258=Block.rawMatrix (catalogue 8258).count (catalogue 8258) := by decide +kernel

private theorem windows8258_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8258) PriceData.ledger8258 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8258) PriceData.ledger8258 10 2 Numbers.base8258
    (core8258).1 (core8258).2.1 (core8258).2.2 96 0 12 IntegerChecks.batch8258_0000 k

theorem numeric8258 (i : Fin PriceData.ledger8258.ticketCount) :
    Supported (catalogue 8258) (PriceData.ledger8258.ticket i).terms
      (PriceData.ledger8258.ticket i).price (PriceData.ledger8258.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8258_0000 k

private theorem core8259 : (catalogue 8259).count=10 ∧ (catalogue 8259).axis=2 ∧
    Numbers.base8259=Block.rawMatrix (catalogue 8259).count (catalogue 8259) := by decide +kernel

private theorem windows8259_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 8259) PriceData.ledger8259 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8259) PriceData.ledger8259 10 2 Numbers.base8259
    (core8259).1 (core8259).2.1 (core8259).2.2 96 0 13 IntegerChecks.batch8259_0000 k

theorem numeric8259 (i : Fin PriceData.ledger8259.ticketCount) :
    Supported (catalogue 8259) (PriceData.ledger8259.ticket i).terms
      (PriceData.ledger8259.ticket i).price (PriceData.ledger8259.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8259_0000 k

private theorem core8260 : (catalogue 8260).count=11 ∧ (catalogue 8260).axis=2 ∧
    Numbers.base8260=Block.rawMatrix (catalogue 8260).count (catalogue 8260) := by decide +kernel

private theorem windows8260_0000 (k : Fin 26) :
    Arithmetic.window (catalogue 8260) PriceData.ledger8260 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8260) PriceData.ledger8260 11 2 Numbers.base8260
    (core8260).1 (core8260).2.1 (core8260).2.2 96 0 26 IntegerChecks.batch8260_0000 k

theorem numeric8260 (i : Fin PriceData.ledger8260.ticketCount) :
    Supported (catalogue 8260) (PriceData.ledger8260.ticket i).terms
      (PriceData.ledger8260.ticket i).price (PriceData.ledger8260.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 26 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8260_0000 k

private theorem core8261 : (catalogue 8261).count=10 ∧ (catalogue 8261).axis=2 ∧
    Numbers.base8261=Block.rawMatrix (catalogue 8261).count (catalogue 8261) := by decide +kernel

private theorem windows8261_0000 (k : Fin 83) :
    Arithmetic.window (catalogue 8261) PriceData.ledger8261 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8261) PriceData.ledger8261 10 2 Numbers.base8261
    (core8261).1 (core8261).2.1 (core8261).2.2 96 0 83 IntegerChecks.batch8261_0000 k

theorem numeric8261 (i : Fin PriceData.ledger8261.ticketCount) :
    Supported (catalogue 8261) (PriceData.ledger8261.ticket i).terms
      (PriceData.ledger8261.ticket i).price (PriceData.ledger8261.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 83 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8261_0000 k

private theorem core8262 : (catalogue 8262).count=11 ∧ (catalogue 8262).axis=2 ∧
    Numbers.base8262=Block.rawMatrix (catalogue 8262).count (catalogue 8262) := by decide +kernel

private theorem windows8262_0000 (k : Fin 44) :
    Arithmetic.window (catalogue 8262) PriceData.ledger8262 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8262) PriceData.ledger8262 11 2 Numbers.base8262
    (core8262).1 (core8262).2.1 (core8262).2.2 96 0 44 IntegerChecks.batch8262_0000 k

theorem numeric8262 (i : Fin PriceData.ledger8262.ticketCount) :
    Supported (catalogue 8262) (PriceData.ledger8262.ticket i).terms
      (PriceData.ledger8262.ticket i).price (PriceData.ledger8262.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 44 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8262_0000 k

private theorem core8263 : (catalogue 8263).count=10 ∧ (catalogue 8263).axis=2 ∧
    Numbers.base8263=Block.rawMatrix (catalogue 8263).count (catalogue 8263) := by decide +kernel

private theorem windows8263_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8263) PriceData.ledger8263 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8263) PriceData.ledger8263 10 2 Numbers.base8263
    (core8263).1 (core8263).2.1 (core8263).2.2 96 0 11 IntegerChecks.batch8263_0000 k

theorem numeric8263 (i : Fin PriceData.ledger8263.ticketCount) :
    Supported (catalogue 8263) (PriceData.ledger8263.ticket i).terms
      (PriceData.ledger8263.ticket i).price (PriceData.ledger8263.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8263_0000 k

end Levine.BookPair.PriceArithmetic
