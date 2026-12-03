import Levine.BookPairInteger.Part053B00
import Levine.BookPairInteger.Part053B01
import Levine.BookPairInteger.Part053B02
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1788 : (catalogue 1788).count=10 ∧ (catalogue 1788).axis=0 ∧
    Numbers.base1788=Block.rawMatrix (catalogue 1788).count (catalogue 1788) := by decide +kernel

private theorem windows1788_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1788) PriceData.ledger1788 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1788) PriceData.ledger1788 10 0 Numbers.base1788
    (core1788).1 (core1788).2.1 (core1788).2.2 96 0 11 IntegerChecks.batch1788_0000 k

theorem numeric1788 (i : Fin PriceData.ledger1788.ticketCount) :
    Supported (catalogue 1788) (PriceData.ledger1788.ticket i).terms
      (PriceData.ledger1788.ticket i).price (PriceData.ledger1788.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1788_0000 k

private theorem core1824 : (catalogue 1824).count=10 ∧ (catalogue 1824).axis=0 ∧
    Numbers.base1824=Block.rawMatrix (catalogue 1824).count (catalogue 1824) := by decide +kernel

private theorem windows1824_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1824) PriceData.ledger1824 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1824) PriceData.ledger1824 10 0 Numbers.base1824
    (core1824).1 (core1824).2.1 (core1824).2.2 96 0 11 IntegerChecks.batch1824_0000 k

theorem numeric1824 (i : Fin PriceData.ledger1824.ticketCount) :
    Supported (catalogue 1824) (PriceData.ledger1824.ticket i).terms
      (PriceData.ledger1824.ticket i).price (PriceData.ledger1824.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1824_0000 k

private theorem core1865 : (catalogue 1865).count=10 ∧ (catalogue 1865).axis=0 ∧
    Numbers.base1865=Block.rawMatrix (catalogue 1865).count (catalogue 1865) := by decide +kernel

private theorem windows1865_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1865) PriceData.ledger1865 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1865) PriceData.ledger1865 10 0 Numbers.base1865
    (core1865).1 (core1865).2.1 (core1865).2.2 96 0 11 IntegerChecks.batch1865_0000 k

theorem numeric1865 (i : Fin PriceData.ledger1865.ticketCount) :
    Supported (catalogue 1865) (PriceData.ledger1865.ticket i).terms
      (PriceData.ledger1865.ticket i).price (PriceData.ledger1865.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1865_0000 k

private theorem core1964 : (catalogue 1964).count=10 ∧ (catalogue 1964).axis=0 ∧
    Numbers.base1964=Block.rawMatrix (catalogue 1964).count (catalogue 1964) := by decide +kernel

private theorem windows1964_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1964) PriceData.ledger1964 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1964) PriceData.ledger1964 10 0 Numbers.base1964
    (core1964).1 (core1964).2.1 (core1964).2.2 96 0 11 IntegerChecks.batch1964_0000 k

theorem numeric1964 (i : Fin PriceData.ledger1964.ticketCount) :
    Supported (catalogue 1964) (PriceData.ledger1964.ticket i).terms
      (PriceData.ledger1964.ticket i).price (PriceData.ledger1964.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1964_0000 k

private theorem core1965 : (catalogue 1965).count=10 ∧ (catalogue 1965).axis=0 ∧
    Numbers.base1965=Block.rawMatrix (catalogue 1965).count (catalogue 1965) := by decide +kernel

private theorem windows1965_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1965) PriceData.ledger1965 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1965) PriceData.ledger1965 10 0 Numbers.base1965
    (core1965).1 (core1965).2.1 (core1965).2.2 96 0 11 IntegerChecks.batch1965_0000 k

theorem numeric1965 (i : Fin PriceData.ledger1965.ticketCount) :
    Supported (catalogue 1965) (PriceData.ledger1965.ticket i).terms
      (PriceData.ledger1965.ticket i).price (PriceData.ledger1965.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1965_0000 k

private theorem core2010 : (catalogue 2010).count=10 ∧ (catalogue 2010).axis=0 ∧
    Numbers.base2010=Block.rawMatrix (catalogue 2010).count (catalogue 2010) := by decide +kernel

private theorem windows2010_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2010) PriceData.ledger2010 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2010) PriceData.ledger2010 10 0 Numbers.base2010
    (core2010).1 (core2010).2.1 (core2010).2.2 96 0 10 IntegerChecks.batch2010_0000 k

theorem numeric2010 (i : Fin PriceData.ledger2010.ticketCount) :
    Supported (catalogue 2010) (PriceData.ledger2010.ticket i).terms
      (PriceData.ledger2010.ticket i).price (PriceData.ledger2010.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2010_0000 k

private theorem core2037 : (catalogue 2037).count=10 ∧ (catalogue 2037).axis=0 ∧
    Numbers.base2037=Block.rawMatrix (catalogue 2037).count (catalogue 2037) := by decide +kernel

private theorem windows2037_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2037) PriceData.ledger2037 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2037) PriceData.ledger2037 10 0 Numbers.base2037
    (core2037).1 (core2037).2.1 (core2037).2.2 96 0 11 IntegerChecks.batch2037_0000 k

theorem numeric2037 (i : Fin PriceData.ledger2037.ticketCount) :
    Supported (catalogue 2037) (PriceData.ledger2037.ticket i).terms
      (PriceData.ledger2037.ticket i).price (PriceData.ledger2037.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2037_0000 k

private theorem core2038 : (catalogue 2038).count=10 ∧ (catalogue 2038).axis=0 ∧
    Numbers.base2038=Block.rawMatrix (catalogue 2038).count (catalogue 2038) := by decide +kernel

private theorem windows2038_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2038) PriceData.ledger2038 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2038) PriceData.ledger2038 10 0 Numbers.base2038
    (core2038).1 (core2038).2.1 (core2038).2.2 96 0 11 IntegerChecks.batch2038_0000 k

theorem numeric2038 (i : Fin PriceData.ledger2038.ticketCount) :
    Supported (catalogue 2038) (PriceData.ledger2038.ticket i).terms
      (PriceData.ledger2038.ticket i).price (PriceData.ledger2038.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2038_0000 k

private theorem core2043 : (catalogue 2043).count=10 ∧ (catalogue 2043).axis=0 ∧
    Numbers.base2043=Block.rawMatrix (catalogue 2043).count (catalogue 2043) := by decide +kernel

private theorem windows2043_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 2043) PriceData.ledger2043 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2043) PriceData.ledger2043 10 0 Numbers.base2043
    (core2043).1 (core2043).2.1 (core2043).2.2 96 0 13 IntegerChecks.batch2043_0000 k

theorem numeric2043 (i : Fin PriceData.ledger2043.ticketCount) :
    Supported (catalogue 2043) (PriceData.ledger2043.ticket i).terms
      (PriceData.ledger2043.ticket i).price (PriceData.ledger2043.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2043_0000 k

private theorem core2048 : (catalogue 2048).count=10 ∧ (catalogue 2048).axis=0 ∧
    Numbers.base2048=Block.rawMatrix (catalogue 2048).count (catalogue 2048) := by decide +kernel

private theorem windows2048_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 2048) PriceData.ledger2048 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2048) PriceData.ledger2048 10 0 Numbers.base2048
    (core2048).1 (core2048).2.1 (core2048).2.2 96 0 15 IntegerChecks.batch2048_0000 k

theorem numeric2048 (i : Fin PriceData.ledger2048.ticketCount) :
    Supported (catalogue 2048) (PriceData.ledger2048.ticket i).terms
      (PriceData.ledger2048.ticket i).price (PriceData.ledger2048.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2048_0000 k

private theorem core2052 : (catalogue 2052).count=10 ∧ (catalogue 2052).axis=0 ∧
    Numbers.base2052=Block.rawMatrix (catalogue 2052).count (catalogue 2052) := by decide +kernel

private theorem windows2052_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2052) PriceData.ledger2052 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2052) PriceData.ledger2052 10 0 Numbers.base2052
    (core2052).1 (core2052).2.1 (core2052).2.2 96 0 11 IntegerChecks.batch2052_0000 k

theorem numeric2052 (i : Fin PriceData.ledger2052.ticketCount) :
    Supported (catalogue 2052) (PriceData.ledger2052.ticket i).terms
      (PriceData.ledger2052.ticket i).price (PriceData.ledger2052.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2052_0000 k

private theorem core2058 : (catalogue 2058).count=10 ∧ (catalogue 2058).axis=0 ∧
    Numbers.base2058=Block.rawMatrix (catalogue 2058).count (catalogue 2058) := by decide +kernel

private theorem windows2058_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2058) PriceData.ledger2058 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2058) PriceData.ledger2058 10 0 Numbers.base2058
    (core2058).1 (core2058).2.1 (core2058).2.2 96 0 11 IntegerChecks.batch2058_0000 k

theorem numeric2058 (i : Fin PriceData.ledger2058.ticketCount) :
    Supported (catalogue 2058) (PriceData.ledger2058.ticket i).terms
      (PriceData.ledger2058.ticket i).price (PriceData.ledger2058.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2058_0000 k

private theorem core2070 : (catalogue 2070).count=11 ∧ (catalogue 2070).axis=0 ∧
    Numbers.base2070=Block.rawMatrix (catalogue 2070).count (catalogue 2070) := by decide +kernel

private theorem windows2070_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 2070) PriceData.ledger2070 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2070) PriceData.ledger2070 11 0 Numbers.base2070
    (core2070).1 (core2070).2.1 (core2070).2.2 96 0 12 IntegerChecks.batch2070_0000 k

theorem numeric2070 (i : Fin PriceData.ledger2070.ticketCount) :
    Supported (catalogue 2070) (PriceData.ledger2070.ticket i).terms
      (PriceData.ledger2070.ticket i).price (PriceData.ledger2070.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2070_0000 k

private theorem core2103 : (catalogue 2103).count=10 ∧ (catalogue 2103).axis=0 ∧
    Numbers.base2103=Block.rawMatrix (catalogue 2103).count (catalogue 2103) := by decide +kernel

private theorem windows2103_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2103) PriceData.ledger2103 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2103) PriceData.ledger2103 10 0 Numbers.base2103
    (core2103).1 (core2103).2.1 (core2103).2.2 96 0 10 IntegerChecks.batch2103_0000 k

theorem numeric2103 (i : Fin PriceData.ledger2103.ticketCount) :
    Supported (catalogue 2103) (PriceData.ledger2103.ticket i).terms
      (PriceData.ledger2103.ticket i).price (PriceData.ledger2103.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2103_0000 k

private theorem core2106 : (catalogue 2106).count=11 ∧ (catalogue 2106).axis=0 ∧
    Numbers.base2106=Block.rawMatrix (catalogue 2106).count (catalogue 2106) := by decide +kernel

private theorem windows2106_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 2106) PriceData.ledger2106 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2106) PriceData.ledger2106 11 0 Numbers.base2106
    (core2106).1 (core2106).2.1 (core2106).2.2 96 0 12 IntegerChecks.batch2106_0000 k

theorem numeric2106 (i : Fin PriceData.ledger2106.ticketCount) :
    Supported (catalogue 2106) (PriceData.ledger2106.ticket i).terms
      (PriceData.ledger2106.ticket i).price (PriceData.ledger2106.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2106_0000 k

private theorem core2135 : (catalogue 2135).count=11 ∧ (catalogue 2135).axis=0 ∧
    Numbers.base2135=Block.rawMatrix (catalogue 2135).count (catalogue 2135) := by decide +kernel

private theorem windows2135_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 2135) PriceData.ledger2135 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2135) PriceData.ledger2135 11 0 Numbers.base2135
    (core2135).1 (core2135).2.1 (core2135).2.2 96 0 12 IntegerChecks.batch2135_0000 k

theorem numeric2135 (i : Fin PriceData.ledger2135.ticketCount) :
    Supported (catalogue 2135) (PriceData.ledger2135.ticket i).terms
      (PriceData.ledger2135.ticket i).price (PriceData.ledger2135.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2135_0000 k

end Levine.BookPair.PriceArithmetic
