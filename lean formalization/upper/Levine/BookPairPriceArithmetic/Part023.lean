import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part023B00
import Levine.BookPairInteger.Part023B01
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0136 : (catalogue 136).count=10 ∧ (catalogue 136).axis=0 ∧
    Numbers.base0136=Block.rawMatrix (catalogue 136).count (catalogue 136) := by decide +kernel

private theorem windows0136_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 136) PriceData.ledger0136 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 136) PriceData.ledger0136 10 0 Numbers.base0136
    (core0136).1 (core0136).2.1 (core0136).2.2 96 0 10 IntegerChecks.batch0136_0000 k

theorem numeric0136 (i : Fin PriceData.ledger0136.ticketCount) :
    Supported (catalogue 136) (PriceData.ledger0136.ticket i).terms
      (PriceData.ledger0136.ticket i).price (PriceData.ledger0136.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0136_0000 k

private theorem core0138 : (catalogue 138).count=10 ∧ (catalogue 138).axis=0 ∧
    Numbers.base0138=Block.rawMatrix (catalogue 138).count (catalogue 138) := by decide +kernel

private theorem windows0138_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 138) PriceData.ledger0138 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 138) PriceData.ledger0138 10 0 Numbers.base0138
    (core0138).1 (core0138).2.1 (core0138).2.2 96 0 10 IntegerChecks.batch0138_0000 k

theorem numeric0138 (i : Fin PriceData.ledger0138.ticketCount) :
    Supported (catalogue 138) (PriceData.ledger0138.ticket i).terms
      (PriceData.ledger0138.ticket i).price (PriceData.ledger0138.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0138_0000 k

private theorem core0140 : (catalogue 140).count=10 ∧ (catalogue 140).axis=0 ∧
    Numbers.base0140=Block.rawMatrix (catalogue 140).count (catalogue 140) := by decide +kernel

private theorem windows0140_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 140) PriceData.ledger0140 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 140) PriceData.ledger0140 10 0 Numbers.base0140
    (core0140).1 (core0140).2.1 (core0140).2.2 96 0 11 IntegerChecks.batch0140_0000 k

theorem numeric0140 (i : Fin PriceData.ledger0140.ticketCount) :
    Supported (catalogue 140) (PriceData.ledger0140.ticket i).terms
      (PriceData.ledger0140.ticket i).price (PriceData.ledger0140.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0140_0000 k

private theorem core0141 : (catalogue 141).count=11 ∧ (catalogue 141).axis=0 ∧
    Numbers.base0141=Block.rawMatrix (catalogue 141).count (catalogue 141) := by decide +kernel

private theorem windows0141_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 141) PriceData.ledger0141 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 141) PriceData.ledger0141 11 0 Numbers.base0141
    (core0141).1 (core0141).2.1 (core0141).2.2 96 0 12 IntegerChecks.batch0141_0000 k

theorem numeric0141 (i : Fin PriceData.ledger0141.ticketCount) :
    Supported (catalogue 141) (PriceData.ledger0141.ticket i).terms
      (PriceData.ledger0141.ticket i).price (PriceData.ledger0141.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0141_0000 k

private theorem core0143 : (catalogue 143).count=10 ∧ (catalogue 143).axis=0 ∧
    Numbers.base0143=Block.rawMatrix (catalogue 143).count (catalogue 143) := by decide +kernel

private theorem windows0143_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 143) PriceData.ledger0143 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 143) PriceData.ledger0143 10 0 Numbers.base0143
    (core0143).1 (core0143).2.1 (core0143).2.2 96 0 11 IntegerChecks.batch0143_0000 k

theorem numeric0143 (i : Fin PriceData.ledger0143.ticketCount) :
    Supported (catalogue 143) (PriceData.ledger0143.ticket i).terms
      (PriceData.ledger0143.ticket i).price (PriceData.ledger0143.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0143_0000 k

private theorem core0145 : (catalogue 145).count=10 ∧ (catalogue 145).axis=0 ∧
    Numbers.base0145=Block.rawMatrix (catalogue 145).count (catalogue 145) := by decide +kernel

private theorem windows0145_0000 (k : Fin 35) :
    Arithmetic.window (catalogue 145) PriceData.ledger0145 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 145) PriceData.ledger0145 10 0 Numbers.base0145
    (core0145).1 (core0145).2.1 (core0145).2.2 96 0 35 IntegerChecks.batch0145_0000 k

theorem numeric0145 (i : Fin PriceData.ledger0145.ticketCount) :
    Supported (catalogue 145) (PriceData.ledger0145.ticket i).terms
      (PriceData.ledger0145.ticket i).price (PriceData.ledger0145.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 35 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0145_0000 k

private theorem core0146 : (catalogue 146).count=11 ∧ (catalogue 146).axis=0 ∧
    Numbers.base0146=Block.rawMatrix (catalogue 146).count (catalogue 146) := by decide +kernel

private theorem windows0146_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 146) PriceData.ledger0146 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 146) PriceData.ledger0146 11 0 Numbers.base0146
    (core0146).1 (core0146).2.1 (core0146).2.2 96 0 12 IntegerChecks.batch0146_0000 k

theorem numeric0146 (i : Fin PriceData.ledger0146.ticketCount) :
    Supported (catalogue 146) (PriceData.ledger0146.ticket i).terms
      (PriceData.ledger0146.ticket i).price (PriceData.ledger0146.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0146_0000 k

private theorem core0147 : (catalogue 147).count=10 ∧ (catalogue 147).axis=0 ∧
    Numbers.base0147=Block.rawMatrix (catalogue 147).count (catalogue 147) := by decide +kernel

private theorem windows0147_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 147) PriceData.ledger0147 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 147) PriceData.ledger0147 10 0 Numbers.base0147
    (core0147).1 (core0147).2.1 (core0147).2.2 96 0 12 IntegerChecks.batch0147_0000 k

theorem numeric0147 (i : Fin PriceData.ledger0147.ticketCount) :
    Supported (catalogue 147) (PriceData.ledger0147.ticket i).terms
      (PriceData.ledger0147.ticket i).price (PriceData.ledger0147.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0147_0000 k

private theorem core0148 : (catalogue 148).count=11 ∧ (catalogue 148).axis=0 ∧
    Numbers.base0148=Block.rawMatrix (catalogue 148).count (catalogue 148) := by decide +kernel

private theorem windows0148_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 148) PriceData.ledger0148 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 148) PriceData.ledger0148 11 0 Numbers.base0148
    (core0148).1 (core0148).2.1 (core0148).2.2 96 0 12 IntegerChecks.batch0148_0000 k

theorem numeric0148 (i : Fin PriceData.ledger0148.ticketCount) :
    Supported (catalogue 148) (PriceData.ledger0148.ticket i).terms
      (PriceData.ledger0148.ticket i).price (PriceData.ledger0148.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0148_0000 k

end Levine.BookPair.PriceArithmetic
