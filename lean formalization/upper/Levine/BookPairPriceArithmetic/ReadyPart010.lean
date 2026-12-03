import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part0
import Levine.BookPairInteger.Part005B00
import Levine.BookPairInteger.Part005B01
import Levine.BookPairInteger.Part005B02
import Levine.BookPairInteger.Part008B00
import Levine.BookPairInteger.Part009B00
import Levine.BookPairInteger.Part009B01
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0009 : (catalogue 9).count=13 ∧ (catalogue 9).axis=0 ∧
    Numbers.base0009=Block.rawMatrix (catalogue 9).count (catalogue 9) := by decide +kernel

private theorem windows0009_0000 (k : Fin 49) :
    Arithmetic.window (catalogue 9) PriceData.ledger0009 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 9) PriceData.ledger0009 13 0 Numbers.base0009
    (core0009).1 (core0009).2.1 (core0009).2.2 96 0 49 IntegerChecks.batch0009_0000 k

theorem numeric0009 (i : Fin PriceData.ledger0009.ticketCount) :
    Supported (catalogue 9) (PriceData.ledger0009.ticket i).terms
      (PriceData.ledger0009.ticket i).price (PriceData.ledger0009.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 49 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0009_0000 k

private theorem core0010 : (catalogue 10).count=9 ∧ (catalogue 10).axis=0 ∧
    Numbers.base0010=Block.rawMatrix (catalogue 10).count (catalogue 10) := by decide +kernel

private theorem windows0010_0000 (k : Fin 42) :
    Arithmetic.window (catalogue 10) PriceData.ledger0010 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 10) PriceData.ledger0010 9 0 Numbers.base0010
    (core0010).1 (core0010).2.1 (core0010).2.2 96 0 42 IntegerChecks.batch0010_0000 k

theorem numeric0010 (i : Fin PriceData.ledger0010.ticketCount) :
    Supported (catalogue 10) (PriceData.ledger0010.ticket i).terms
      (PriceData.ledger0010.ticket i).price (PriceData.ledger0010.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 42 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0010_0000 k

private theorem core0011 : (catalogue 11).count=9 ∧ (catalogue 11).axis=0 ∧
    Numbers.base0011=Block.rawMatrix (catalogue 11).count (catalogue 11) := by decide +kernel

private theorem windows0011_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 11) PriceData.ledger0011 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 11) PriceData.ledger0011 9 0 Numbers.base0011
    (core0011).1 (core0011).2.1 (core0011).2.2 96 0 19 IntegerChecks.batch0011_0000 k

theorem numeric0011 (i : Fin PriceData.ledger0011.ticketCount) :
    Supported (catalogue 11) (PriceData.ledger0011.ticket i).terms
      (PriceData.ledger0011.ticket i).price (PriceData.ledger0011.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0011_0000 k

private theorem core0012 : (catalogue 12).count=10 ∧ (catalogue 12).axis=0 ∧
    Numbers.base0012=Block.rawMatrix (catalogue 12).count (catalogue 12) := by decide +kernel

private theorem windows0012_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 12) PriceData.ledger0012 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 12) PriceData.ledger0012 10 0 Numbers.base0012
    (core0012).1 (core0012).2.1 (core0012).2.2 96 0 13 IntegerChecks.batch0012_0000 k

theorem numeric0012 (i : Fin PriceData.ledger0012.ticketCount) :
    Supported (catalogue 12) (PriceData.ledger0012.ticket i).terms
      (PriceData.ledger0012.ticket i).price (PriceData.ledger0012.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0012_0000 k

private theorem core0013 : (catalogue 13).count=9 ∧ (catalogue 13).axis=0 ∧
    Numbers.base0013=Block.rawMatrix (catalogue 13).count (catalogue 13) := by decide +kernel

private theorem windows0013_0000 (k : Fin 42) :
    Arithmetic.window (catalogue 13) PriceData.ledger0013 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 13) PriceData.ledger0013 9 0 Numbers.base0013
    (core0013).1 (core0013).2.1 (core0013).2.2 96 0 42 IntegerChecks.batch0013_0000 k

theorem numeric0013 (i : Fin PriceData.ledger0013.ticketCount) :
    Supported (catalogue 13) (PriceData.ledger0013.ticket i).terms
      (PriceData.ledger0013.ticket i).price (PriceData.ledger0013.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 42 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0013_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0017 : (catalogue 17).count=11 ∧ (catalogue 17).axis=0 ∧
    Numbers.base0017=Block.rawMatrix (catalogue 17).count (catalogue 17) := by decide +kernel

private theorem windows0017_0000 (k : Fin 25) :
    Arithmetic.window (catalogue 17) PriceData.ledger0017 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 17) PriceData.ledger0017 11 0 Numbers.base0017
    (core0017).1 (core0017).2.1 (core0017).2.2 96 0 25 IntegerChecks.batch0017_0000 k

theorem numeric0017 (i : Fin PriceData.ledger0017.ticketCount) :
    Supported (catalogue 17) (PriceData.ledger0017.ticket i).terms
      (PriceData.ledger0017.ticket i).price (PriceData.ledger0017.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 25 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0017_0000 k

private theorem core0019 : (catalogue 19).count=10 ∧ (catalogue 19).axis=0 ∧
    Numbers.base0019=Block.rawMatrix (catalogue 19).count (catalogue 19) := by decide +kernel

private theorem windows0019_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 19) PriceData.ledger0019 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 19) PriceData.ledger0019 10 0 Numbers.base0019
    (core0019).1 (core0019).2.1 (core0019).2.2 96 0 14 IntegerChecks.batch0019_0000 k

theorem numeric0019 (i : Fin PriceData.ledger0019.ticketCount) :
    Supported (catalogue 19) (PriceData.ledger0019.ticket i).terms
      (PriceData.ledger0019.ticket i).price (PriceData.ledger0019.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0019_0000 k

private theorem core0020 : (catalogue 20).count=11 ∧ (catalogue 20).axis=0 ∧
    Numbers.base0020=Block.rawMatrix (catalogue 20).count (catalogue 20) := by decide +kernel

private theorem windows0020_0000 (k : Fin 23) :
    Arithmetic.window (catalogue 20) PriceData.ledger0020 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 20) PriceData.ledger0020 11 0 Numbers.base0020
    (core0020).1 (core0020).2.1 (core0020).2.2 96 0 23 IntegerChecks.batch0020_0000 k

theorem numeric0020 (i : Fin PriceData.ledger0020.ticketCount) :
    Supported (catalogue 20) (PriceData.ledger0020.ticket i).terms
      (PriceData.ledger0020.ticket i).price (PriceData.ledger0020.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 23 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0020_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0021 : (catalogue 21).count=12 ∧ (catalogue 21).axis=0 ∧
    Numbers.base0021=Block.rawMatrix (catalogue 21).count (catalogue 21) := by decide +kernel

private theorem windows0021_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 21) PriceData.ledger0021 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 21) PriceData.ledger0021 12 0 Numbers.base0021
    (core0021).1 (core0021).2.1 (core0021).2.2 96 0 19 IntegerChecks.batch0021_0000 k

theorem numeric0021 (i : Fin PriceData.ledger0021.ticketCount) :
    Supported (catalogue 21) (PriceData.ledger0021.ticket i).terms
      (PriceData.ledger0021.ticket i).price (PriceData.ledger0021.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0021_0000 k

private theorem core0022 : (catalogue 22).count=9 ∧ (catalogue 22).axis=0 ∧
    Numbers.base0022=Block.rawMatrix (catalogue 22).count (catalogue 22) := by decide +kernel

private theorem windows0022_0000 (k : Fin 65) :
    Arithmetic.window (catalogue 22) PriceData.ledger0022 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 22) PriceData.ledger0022 9 0 Numbers.base0022
    (core0022).1 (core0022).2.1 (core0022).2.2 96 0 65 IntegerChecks.batch0022_0000 k

theorem numeric0022 (i : Fin PriceData.ledger0022.ticketCount) :
    Supported (catalogue 22) (PriceData.ledger0022.ticket i).terms
      (PriceData.ledger0022.ticket i).price (PriceData.ledger0022.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 65 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0022_0000 k

private theorem core0023 : (catalogue 23).count=10 ∧ (catalogue 23).axis=0 ∧
    Numbers.base0023=Block.rawMatrix (catalogue 23).count (catalogue 23) := by decide +kernel

private theorem windows0023_0000 (k : Fin 39) :
    Arithmetic.window (catalogue 23) PriceData.ledger0023 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 23) PriceData.ledger0023 10 0 Numbers.base0023
    (core0023).1 (core0023).2.1 (core0023).2.2 96 0 39 IntegerChecks.batch0023_0000 k

theorem numeric0023 (i : Fin PriceData.ledger0023.ticketCount) :
    Supported (catalogue 23) (PriceData.ledger0023.ticket i).terms
      (PriceData.ledger0023.ticket i).price (PriceData.ledger0023.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 39 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0023_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

end Levine.BookPair.PriceArithmetic
