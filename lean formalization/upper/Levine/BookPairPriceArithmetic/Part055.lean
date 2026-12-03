import Levine.BookPairInteger.Part055B00
import Levine.BookPairInteger.Part055B01
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core2456 : (catalogue 2456).count=11 ∧ (catalogue 2456).axis=0 ∧
    Numbers.base2456=Block.rawMatrix (catalogue 2456).count (catalogue 2456) := by decide +kernel

private theorem windows2456_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 2456) PriceData.ledger2456 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2456) PriceData.ledger2456 11 0 Numbers.base2456
    (core2456).1 (core2456).2.1 (core2456).2.2 96 0 12 IntegerChecks.batch2456_0000 k

theorem numeric2456 (i : Fin PriceData.ledger2456.ticketCount) :
    Supported (catalogue 2456) (PriceData.ledger2456.ticket i).terms
      (PriceData.ledger2456.ticket i).price (PriceData.ledger2456.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2456_0000 k

private theorem core2487 : (catalogue 2487).count=10 ∧ (catalogue 2487).axis=0 ∧
    Numbers.base2487=Block.rawMatrix (catalogue 2487).count (catalogue 2487) := by decide +kernel

private theorem windows2487_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2487) PriceData.ledger2487 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2487) PriceData.ledger2487 10 0 Numbers.base2487
    (core2487).1 (core2487).2.1 (core2487).2.2 96 0 10 IntegerChecks.batch2487_0000 k

theorem numeric2487 (i : Fin PriceData.ledger2487.ticketCount) :
    Supported (catalogue 2487) (PriceData.ledger2487.ticket i).terms
      (PriceData.ledger2487.ticket i).price (PriceData.ledger2487.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2487_0000 k

private theorem core2680 : (catalogue 2680).count=11 ∧ (catalogue 2680).axis=0 ∧
    Numbers.base2680=Block.rawMatrix (catalogue 2680).count (catalogue 2680) := by decide +kernel

private theorem windows2680_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 2680) PriceData.ledger2680 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2680) PriceData.ledger2680 11 0 Numbers.base2680
    (core2680).1 (core2680).2.1 (core2680).2.2 96 0 12 IntegerChecks.batch2680_0000 k

theorem numeric2680 (i : Fin PriceData.ledger2680.ticketCount) :
    Supported (catalogue 2680) (PriceData.ledger2680.ticket i).terms
      (PriceData.ledger2680.ticket i).price (PriceData.ledger2680.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2680_0000 k

private theorem core2783 : (catalogue 2783).count=10 ∧ (catalogue 2783).axis=0 ∧
    Numbers.base2783=Block.rawMatrix (catalogue 2783).count (catalogue 2783) := by decide +kernel

private theorem windows2783_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2783) PriceData.ledger2783 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2783) PriceData.ledger2783 10 0 Numbers.base2783
    (core2783).1 (core2783).2.1 (core2783).2.2 96 0 10 IntegerChecks.batch2783_0000 k

theorem numeric2783 (i : Fin PriceData.ledger2783.ticketCount) :
    Supported (catalogue 2783) (PriceData.ledger2783.ticket i).terms
      (PriceData.ledger2783.ticket i).price (PriceData.ledger2783.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2783_0000 k

private theorem core2787 : (catalogue 2787).count=10 ∧ (catalogue 2787).axis=0 ∧
    Numbers.base2787=Block.rawMatrix (catalogue 2787).count (catalogue 2787) := by decide +kernel

private theorem windows2787_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2787) PriceData.ledger2787 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2787) PriceData.ledger2787 10 0 Numbers.base2787
    (core2787).1 (core2787).2.1 (core2787).2.2 96 0 10 IntegerChecks.batch2787_0000 k

theorem numeric2787 (i : Fin PriceData.ledger2787.ticketCount) :
    Supported (catalogue 2787) (PriceData.ledger2787.ticket i).terms
      (PriceData.ledger2787.ticket i).price (PriceData.ledger2787.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2787_0000 k

private theorem core2799 : (catalogue 2799).count=10 ∧ (catalogue 2799).axis=0 ∧
    Numbers.base2799=Block.rawMatrix (catalogue 2799).count (catalogue 2799) := by decide +kernel

private theorem windows2799_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2799) PriceData.ledger2799 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2799) PriceData.ledger2799 10 0 Numbers.base2799
    (core2799).1 (core2799).2.1 (core2799).2.2 96 0 10 IntegerChecks.batch2799_0000 k

theorem numeric2799 (i : Fin PriceData.ledger2799.ticketCount) :
    Supported (catalogue 2799) (PriceData.ledger2799.ticket i).terms
      (PriceData.ledger2799.ticket i).price (PriceData.ledger2799.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2799_0000 k

private theorem core2807 : (catalogue 2807).count=10 ∧ (catalogue 2807).axis=0 ∧
    Numbers.base2807=Block.rawMatrix (catalogue 2807).count (catalogue 2807) := by decide +kernel

private theorem windows2807_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2807) PriceData.ledger2807 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2807) PriceData.ledger2807 10 0 Numbers.base2807
    (core2807).1 (core2807).2.1 (core2807).2.2 96 0 10 IntegerChecks.batch2807_0000 k

theorem numeric2807 (i : Fin PriceData.ledger2807.ticketCount) :
    Supported (catalogue 2807) (PriceData.ledger2807.ticket i).terms
      (PriceData.ledger2807.ticket i).price (PriceData.ledger2807.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2807_0000 k

private theorem core2819 : (catalogue 2819).count=10 ∧ (catalogue 2819).axis=0 ∧
    Numbers.base2819=Block.rawMatrix (catalogue 2819).count (catalogue 2819) := by decide +kernel

private theorem windows2819_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2819) PriceData.ledger2819 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2819) PriceData.ledger2819 10 0 Numbers.base2819
    (core2819).1 (core2819).2.1 (core2819).2.2 96 0 10 IntegerChecks.batch2819_0000 k

theorem numeric2819 (i : Fin PriceData.ledger2819.ticketCount) :
    Supported (catalogue 2819) (PriceData.ledger2819.ticket i).terms
      (PriceData.ledger2819.ticket i).price (PriceData.ledger2819.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2819_0000 k

private theorem core2857 : (catalogue 2857).count=10 ∧ (catalogue 2857).axis=0 ∧
    Numbers.base2857=Block.rawMatrix (catalogue 2857).count (catalogue 2857) := by decide +kernel

private theorem windows2857_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2857) PriceData.ledger2857 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2857) PriceData.ledger2857 10 0 Numbers.base2857
    (core2857).1 (core2857).2.1 (core2857).2.2 96 0 10 IntegerChecks.batch2857_0000 k

theorem numeric2857 (i : Fin PriceData.ledger2857.ticketCount) :
    Supported (catalogue 2857) (PriceData.ledger2857.ticket i).terms
      (PriceData.ledger2857.ticket i).price (PriceData.ledger2857.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2857_0000 k

private theorem core2861 : (catalogue 2861).count=10 ∧ (catalogue 2861).axis=0 ∧
    Numbers.base2861=Block.rawMatrix (catalogue 2861).count (catalogue 2861) := by decide +kernel

private theorem windows2861_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2861) PriceData.ledger2861 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2861) PriceData.ledger2861 10 0 Numbers.base2861
    (core2861).1 (core2861).2.1 (core2861).2.2 96 0 11 IntegerChecks.batch2861_0000 k

theorem numeric2861 (i : Fin PriceData.ledger2861.ticketCount) :
    Supported (catalogue 2861) (PriceData.ledger2861.ticket i).terms
      (PriceData.ledger2861.ticket i).price (PriceData.ledger2861.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2861_0000 k

private theorem core2873 : (catalogue 2873).count=10 ∧ (catalogue 2873).axis=0 ∧
    Numbers.base2873=Block.rawMatrix (catalogue 2873).count (catalogue 2873) := by decide +kernel

private theorem windows2873_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2873) PriceData.ledger2873 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2873) PriceData.ledger2873 10 0 Numbers.base2873
    (core2873).1 (core2873).2.1 (core2873).2.2 96 0 10 IntegerChecks.batch2873_0000 k

theorem numeric2873 (i : Fin PriceData.ledger2873.ticketCount) :
    Supported (catalogue 2873) (PriceData.ledger2873.ticket i).terms
      (PriceData.ledger2873.ticket i).price (PriceData.ledger2873.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2873_0000 k

private theorem core2881 : (catalogue 2881).count=10 ∧ (catalogue 2881).axis=0 ∧
    Numbers.base2881=Block.rawMatrix (catalogue 2881).count (catalogue 2881) := by decide +kernel

private theorem windows2881_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2881) PriceData.ledger2881 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2881) PriceData.ledger2881 10 0 Numbers.base2881
    (core2881).1 (core2881).2.1 (core2881).2.2 96 0 10 IntegerChecks.batch2881_0000 k

theorem numeric2881 (i : Fin PriceData.ledger2881.ticketCount) :
    Supported (catalogue 2881) (PriceData.ledger2881.ticket i).terms
      (PriceData.ledger2881.ticket i).price (PriceData.ledger2881.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2881_0000 k

private theorem core2883 : (catalogue 2883).count=10 ∧ (catalogue 2883).axis=0 ∧
    Numbers.base2883=Block.rawMatrix (catalogue 2883).count (catalogue 2883) := by decide +kernel

private theorem windows2883_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2883) PriceData.ledger2883 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2883) PriceData.ledger2883 10 0 Numbers.base2883
    (core2883).1 (core2883).2.1 (core2883).2.2 96 0 10 IntegerChecks.batch2883_0000 k

theorem numeric2883 (i : Fin PriceData.ledger2883.ticketCount) :
    Supported (catalogue 2883) (PriceData.ledger2883.ticket i).terms
      (PriceData.ledger2883.ticket i).price (PriceData.ledger2883.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2883_0000 k

end Levine.BookPair.PriceArithmetic
