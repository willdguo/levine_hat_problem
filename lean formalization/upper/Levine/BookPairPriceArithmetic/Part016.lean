import Levine.BookPairInteger.Part016B00
import Levine.BookPairInteger.Part016B01
import Levine.BookPairInteger.Part016B02
import Levine.BookPairInteger.Part016B03
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0045 : (catalogue 45).count=11 ∧ (catalogue 45).axis=0 ∧
    Numbers.base0045=Block.rawMatrix (catalogue 45).count (catalogue 45) := by decide +kernel

private theorem windows0045_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 45) PriceData.ledger0045 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 45) PriceData.ledger0045 11 0 Numbers.base0045
    (core0045).1 (core0045).2.1 (core0045).2.2 96 0 17 IntegerChecks.batch0045_0000 k

theorem numeric0045 (i : Fin PriceData.ledger0045.ticketCount) :
    Supported (catalogue 45) (PriceData.ledger0045.ticket i).terms
      (PriceData.ledger0045.ticket i).price (PriceData.ledger0045.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0045_0000 k

private theorem core0046 : (catalogue 46).count=11 ∧ (catalogue 46).axis=0 ∧
    Numbers.base0046=Block.rawMatrix (catalogue 46).count (catalogue 46) := by decide +kernel

private theorem windows0046_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 46) PriceData.ledger0046 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 46) PriceData.ledger0046 11 0 Numbers.base0046
    (core0046).1 (core0046).2.1 (core0046).2.2 96 0 17 IntegerChecks.batch0046_0000 k

theorem numeric0046 (i : Fin PriceData.ledger0046.ticketCount) :
    Supported (catalogue 46) (PriceData.ledger0046.ticket i).terms
      (PriceData.ledger0046.ticket i).price (PriceData.ledger0046.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0046_0000 k

private theorem core0047 : (catalogue 47).count=12 ∧ (catalogue 47).axis=0 ∧
    Numbers.base0047=Block.rawMatrix (catalogue 47).count (catalogue 47) := by decide +kernel

private theorem windows0047_0000 (k : Fin 23) :
    Arithmetic.window (catalogue 47) PriceData.ledger0047 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 47) PriceData.ledger0047 12 0 Numbers.base0047
    (core0047).1 (core0047).2.1 (core0047).2.2 96 0 23 IntegerChecks.batch0047_0000 k

theorem numeric0047 (i : Fin PriceData.ledger0047.ticketCount) :
    Supported (catalogue 47) (PriceData.ledger0047.ticket i).terms
      (PriceData.ledger0047.ticket i).price (PriceData.ledger0047.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 23 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0047_0000 k

private theorem core0048 : (catalogue 48).count=10 ∧ (catalogue 48).axis=0 ∧
    Numbers.base0048=Block.rawMatrix (catalogue 48).count (catalogue 48) := by decide +kernel

private theorem windows0048_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 48) PriceData.ledger0048 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 48) PriceData.ledger0048 10 0 Numbers.base0048
    (core0048).1 (core0048).2.1 (core0048).2.2 96 0 13 IntegerChecks.batch0048_0000 k

theorem numeric0048 (i : Fin PriceData.ledger0048.ticketCount) :
    Supported (catalogue 48) (PriceData.ledger0048.ticket i).terms
      (PriceData.ledger0048.ticket i).price (PriceData.ledger0048.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0048_0000 k

private theorem core0049 : (catalogue 49).count=11 ∧ (catalogue 49).axis=0 ∧
    Numbers.base0049=Block.rawMatrix (catalogue 49).count (catalogue 49) := by decide +kernel

private theorem windows0049_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 49) PriceData.ledger0049 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 49) PriceData.ledger0049 11 0 Numbers.base0049
    (core0049).1 (core0049).2.1 (core0049).2.2 96 0 17 IntegerChecks.batch0049_0000 k

theorem numeric0049 (i : Fin PriceData.ledger0049.ticketCount) :
    Supported (catalogue 49) (PriceData.ledger0049.ticket i).terms
      (PriceData.ledger0049.ticket i).price (PriceData.ledger0049.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0049_0000 k

private theorem core0052 : (catalogue 52).count=11 ∧ (catalogue 52).axis=0 ∧
    Numbers.base0052=Block.rawMatrix (catalogue 52).count (catalogue 52) := by decide +kernel

private theorem windows0052_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 52) PriceData.ledger0052 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 52) PriceData.ledger0052 11 0 Numbers.base0052
    (core0052).1 (core0052).2.1 (core0052).2.2 96 0 12 IntegerChecks.batch0052_0000 k

theorem numeric0052 (i : Fin PriceData.ledger0052.ticketCount) :
    Supported (catalogue 52) (PriceData.ledger0052.ticket i).terms
      (PriceData.ledger0052.ticket i).price (PriceData.ledger0052.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0052_0000 k

private theorem core0053 : (catalogue 53).count=11 ∧ (catalogue 53).axis=0 ∧
    Numbers.base0053=Block.rawMatrix (catalogue 53).count (catalogue 53) := by decide +kernel

private theorem windows0053_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 53) PriceData.ledger0053 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 53) PriceData.ledger0053 11 0 Numbers.base0053
    (core0053).1 (core0053).2.1 (core0053).2.2 96 0 12 IntegerChecks.batch0053_0000 k

theorem numeric0053 (i : Fin PriceData.ledger0053.ticketCount) :
    Supported (catalogue 53) (PriceData.ledger0053.ticket i).terms
      (PriceData.ledger0053.ticket i).price (PriceData.ledger0053.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0053_0000 k

private theorem core0054 : (catalogue 54).count=11 ∧ (catalogue 54).axis=0 ∧
    Numbers.base0054=Block.rawMatrix (catalogue 54).count (catalogue 54) := by decide +kernel

private theorem windows0054_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 54) PriceData.ledger0054 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 54) PriceData.ledger0054 11 0 Numbers.base0054
    (core0054).1 (core0054).2.1 (core0054).2.2 96 0 17 IntegerChecks.batch0054_0000 k

theorem numeric0054 (i : Fin PriceData.ledger0054.ticketCount) :
    Supported (catalogue 54) (PriceData.ledger0054.ticket i).terms
      (PriceData.ledger0054.ticket i).price (PriceData.ledger0054.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0054_0000 k

private theorem core0055 : (catalogue 55).count=11 ∧ (catalogue 55).axis=0 ∧
    Numbers.base0055=Block.rawMatrix (catalogue 55).count (catalogue 55) := by decide +kernel

private theorem windows0055_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 55) PriceData.ledger0055 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 55) PriceData.ledger0055 11 0 Numbers.base0055
    (core0055).1 (core0055).2.1 (core0055).2.2 96 0 12 IntegerChecks.batch0055_0000 k

theorem numeric0055 (i : Fin PriceData.ledger0055.ticketCount) :
    Supported (catalogue 55) (PriceData.ledger0055.ticket i).terms
      (PriceData.ledger0055.ticket i).price (PriceData.ledger0055.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0055_0000 k

private theorem core0056 : (catalogue 56).count=12 ∧ (catalogue 56).axis=0 ∧
    Numbers.base0056=Block.rawMatrix (catalogue 56).count (catalogue 56) := by decide +kernel

private theorem windows0056_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 56) PriceData.ledger0056 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 56) PriceData.ledger0056 12 0 Numbers.base0056
    (core0056).1 (core0056).2.1 (core0056).2.2 96 0 14 IntegerChecks.batch0056_0000 k

theorem numeric0056 (i : Fin PriceData.ledger0056.ticketCount) :
    Supported (catalogue 56) (PriceData.ledger0056.ticket i).terms
      (PriceData.ledger0056.ticket i).price (PriceData.ledger0056.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0056_0000 k

private theorem core0057 : (catalogue 57).count=11 ∧ (catalogue 57).axis=0 ∧
    Numbers.base0057=Block.rawMatrix (catalogue 57).count (catalogue 57) := by decide +kernel

private theorem windows0057_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 57) PriceData.ledger0057 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 57) PriceData.ledger0057 11 0 Numbers.base0057
    (core0057).1 (core0057).2.1 (core0057).2.2 96 0 12 IntegerChecks.batch0057_0000 k

theorem numeric0057 (i : Fin PriceData.ledger0057.ticketCount) :
    Supported (catalogue 57) (PriceData.ledger0057.ticket i).terms
      (PriceData.ledger0057.ticket i).price (PriceData.ledger0057.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0057_0000 k

private theorem core0058 : (catalogue 58).count=12 ∧ (catalogue 58).axis=0 ∧
    Numbers.base0058=Block.rawMatrix (catalogue 58).count (catalogue 58) := by decide +kernel

private theorem windows0058_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 58) PriceData.ledger0058 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 58) PriceData.ledger0058 12 0 Numbers.base0058
    (core0058).1 (core0058).2.1 (core0058).2.2 96 0 14 IntegerChecks.batch0058_0000 k

theorem numeric0058 (i : Fin PriceData.ledger0058.ticketCount) :
    Supported (catalogue 58) (PriceData.ledger0058.ticket i).terms
      (PriceData.ledger0058.ticket i).price (PriceData.ledger0058.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0058_0000 k

private theorem core0059 : (catalogue 59).count=12 ∧ (catalogue 59).axis=0 ∧
    Numbers.base0059=Block.rawMatrix (catalogue 59).count (catalogue 59) := by decide +kernel

private theorem windows0059_0000 (k : Fin 22) :
    Arithmetic.window (catalogue 59) PriceData.ledger0059 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 59) PriceData.ledger0059 12 0 Numbers.base0059
    (core0059).1 (core0059).2.1 (core0059).2.2 96 0 22 IntegerChecks.batch0059_0000 k

theorem numeric0059 (i : Fin PriceData.ledger0059.ticketCount) :
    Supported (catalogue 59) (PriceData.ledger0059.ticket i).terms
      (PriceData.ledger0059.ticket i).price (PriceData.ledger0059.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 22 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0059_0000 k

private theorem core0060 : (catalogue 60).count=12 ∧ (catalogue 60).axis=0 ∧
    Numbers.base0060=Block.rawMatrix (catalogue 60).count (catalogue 60) := by decide +kernel

private theorem windows0060_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 60) PriceData.ledger0060 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 60) PriceData.ledger0060 12 0 Numbers.base0060
    (core0060).1 (core0060).2.1 (core0060).2.2 96 0 14 IntegerChecks.batch0060_0000 k

theorem numeric0060 (i : Fin PriceData.ledger0060.ticketCount) :
    Supported (catalogue 60) (PriceData.ledger0060.ticket i).terms
      (PriceData.ledger0060.ticket i).price (PriceData.ledger0060.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0060_0000 k

private theorem core0061 : (catalogue 61).count=13 ∧ (catalogue 61).axis=0 ∧
    Numbers.base0061=Block.rawMatrix (catalogue 61).count (catalogue 61) := by decide +kernel

private theorem windows0061_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 61) PriceData.ledger0061 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 61) PriceData.ledger0061 13 0 Numbers.base0061
    (core0061).1 (core0061).2.1 (core0061).2.2 96 0 16 IntegerChecks.batch0061_0000 k

theorem numeric0061 (i : Fin PriceData.ledger0061.ticketCount) :
    Supported (catalogue 61) (PriceData.ledger0061.ticket i).terms
      (PriceData.ledger0061.ticket i).price (PriceData.ledger0061.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0061_0000 k

private theorem core0062 : (catalogue 62).count=12 ∧ (catalogue 62).axis=0 ∧
    Numbers.base0062=Block.rawMatrix (catalogue 62).count (catalogue 62) := by decide +kernel

private theorem windows0062_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 62) PriceData.ledger0062 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 62) PriceData.ledger0062 12 0 Numbers.base0062
    (core0062).1 (core0062).2.1 (core0062).2.2 96 0 14 IntegerChecks.batch0062_0000 k

theorem numeric0062 (i : Fin PriceData.ledger0062.ticketCount) :
    Supported (catalogue 62) (PriceData.ledger0062.ticket i).terms
      (PriceData.ledger0062.ticket i).price (PriceData.ledger0062.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0062_0000 k

end Levine.BookPair.PriceArithmetic
