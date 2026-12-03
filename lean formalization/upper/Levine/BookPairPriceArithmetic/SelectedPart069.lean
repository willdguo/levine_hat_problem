import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part3
import Levine.BookPairInteger.Part069B00
import Levine.BookPairInteger.Part069B01
import Levine.BookPairInteger.Part069B02
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8137 : (catalogue 8137).count=10 ∧ (catalogue 8137).axis=1 ∧
    Numbers.base8137=Block.rawMatrix (catalogue 8137).count (catalogue 8137) := by decide +kernel

private theorem windows8137_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8137) PriceData.ledger8137 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8137) PriceData.ledger8137 10 1 Numbers.base8137
    (core8137).1 (core8137).2.1 (core8137).2.2 96 0 10 IntegerChecks.batch8137_0000 k

theorem numeric8137 (i : Fin PriceData.ledger8137.ticketCount) :
    Supported (catalogue 8137) (PriceData.ledger8137.ticket i).terms
      (PriceData.ledger8137.ticket i).price (PriceData.ledger8137.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8137_0000 k

private theorem core8138 : (catalogue 8138).count=8 ∧ (catalogue 8138).axis=1 ∧
    Numbers.base8138=Block.rawMatrix (catalogue 8138).count (catalogue 8138) := by decide +kernel

private theorem windows8138_0000 (k : Fin 30) :
    Arithmetic.window (catalogue 8138) PriceData.ledger8138 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8138) PriceData.ledger8138 8 1 Numbers.base8138
    (core8138).1 (core8138).2.1 (core8138).2.2 96 0 30 IntegerChecks.batch8138_0000 k

theorem numeric8138 (i : Fin PriceData.ledger8138.ticketCount) :
    Supported (catalogue 8138) (PriceData.ledger8138.ticket i).terms
      (PriceData.ledger8138.ticket i).price (PriceData.ledger8138.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 30 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8138_0000 k

private theorem core8139 : (catalogue 8139).count=9 ∧ (catalogue 8139).axis=1 ∧
    Numbers.base8139=Block.rawMatrix (catalogue 8139).count (catalogue 8139) := by decide +kernel

private theorem windows8139_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8139) PriceData.ledger8139 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8139) PriceData.ledger8139 9 1 Numbers.base8139
    (core8139).1 (core8139).2.1 (core8139).2.2 96 0 8 IntegerChecks.batch8139_0000 k

theorem numeric8139 (i : Fin PriceData.ledger8139.ticketCount) :
    Supported (catalogue 8139) (PriceData.ledger8139.ticket i).terms
      (PriceData.ledger8139.ticket i).price (PriceData.ledger8139.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8139_0000 k

private theorem core8140 : (catalogue 8140).count=9 ∧ (catalogue 8140).axis=1 ∧
    Numbers.base8140=Block.rawMatrix (catalogue 8140).count (catalogue 8140) := by decide +kernel

private theorem windows8140_0000 (k : Fin 21) :
    Arithmetic.window (catalogue 8140) PriceData.ledger8140 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8140) PriceData.ledger8140 9 1 Numbers.base8140
    (core8140).1 (core8140).2.1 (core8140).2.2 96 0 21 IntegerChecks.batch8140_0000 k

theorem numeric8140 (i : Fin PriceData.ledger8140.ticketCount) :
    Supported (catalogue 8140) (PriceData.ledger8140.ticket i).terms
      (PriceData.ledger8140.ticket i).price (PriceData.ledger8140.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 21 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8140_0000 k

private theorem core8141 : (catalogue 8141).count=9 ∧ (catalogue 8141).axis=1 ∧
    Numbers.base8141=Block.rawMatrix (catalogue 8141).count (catalogue 8141) := by decide +kernel

private theorem windows8141_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8141) PriceData.ledger8141 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8141) PriceData.ledger8141 9 1 Numbers.base8141
    (core8141).1 (core8141).2.1 (core8141).2.2 96 0 8 IntegerChecks.batch8141_0000 k

theorem numeric8141 (i : Fin PriceData.ledger8141.ticketCount) :
    Supported (catalogue 8141) (PriceData.ledger8141.ticket i).terms
      (PriceData.ledger8141.ticket i).price (PriceData.ledger8141.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8141_0000 k

private theorem core8142 : (catalogue 8142).count=10 ∧ (catalogue 8142).axis=1 ∧
    Numbers.base8142=Block.rawMatrix (catalogue 8142).count (catalogue 8142) := by decide +kernel

private theorem windows8142_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8142) PriceData.ledger8142 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8142) PriceData.ledger8142 10 1 Numbers.base8142
    (core8142).1 (core8142).2.1 (core8142).2.2 96 0 10 IntegerChecks.batch8142_0000 k

theorem numeric8142 (i : Fin PriceData.ledger8142.ticketCount) :
    Supported (catalogue 8142) (PriceData.ledger8142.ticket i).terms
      (PriceData.ledger8142.ticket i).price (PriceData.ledger8142.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8142_0000 k

private theorem core8143 : (catalogue 8143).count=8 ∧ (catalogue 8143).axis=1 ∧
    Numbers.base8143=Block.rawMatrix (catalogue 8143).count (catalogue 8143) := by decide +kernel

private theorem windows8143_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 8143) PriceData.ledger8143 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8143) PriceData.ledger8143 8 1 Numbers.base8143
    (core8143).1 (core8143).2.1 (core8143).2.2 96 0 13 IntegerChecks.batch8143_0000 k

theorem numeric8143 (i : Fin PriceData.ledger8143.ticketCount) :
    Supported (catalogue 8143) (PriceData.ledger8143.ticket i).terms
      (PriceData.ledger8143.ticket i).price (PriceData.ledger8143.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8143_0000 k

private theorem core8144 : (catalogue 8144).count=9 ∧ (catalogue 8144).axis=1 ∧
    Numbers.base8144=Block.rawMatrix (catalogue 8144).count (catalogue 8144) := by decide +kernel

private theorem windows8144_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8144) PriceData.ledger8144 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8144) PriceData.ledger8144 9 1 Numbers.base8144
    (core8144).1 (core8144).2.1 (core8144).2.2 96 0 8 IntegerChecks.batch8144_0000 k

theorem numeric8144 (i : Fin PriceData.ledger8144.ticketCount) :
    Supported (catalogue 8144) (PriceData.ledger8144.ticket i).terms
      (PriceData.ledger8144.ticket i).price (PriceData.ledger8144.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8144_0000 k

private theorem core8146 : (catalogue 8146).count=11 ∧ (catalogue 8146).axis=1 ∧
    Numbers.base8146=Block.rawMatrix (catalogue 8146).count (catalogue 8146) := by decide +kernel

private theorem windows8146_0000 (k : Fin 50) :
    Arithmetic.window (catalogue 8146) PriceData.ledger8146 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8146) PriceData.ledger8146 11 1 Numbers.base8146
    (core8146).1 (core8146).2.1 (core8146).2.2 96 0 50 IntegerChecks.batch8146_0000 k

theorem numeric8146 (i : Fin PriceData.ledger8146.ticketCount) :
    Supported (catalogue 8146) (PriceData.ledger8146.ticket i).terms
      (PriceData.ledger8146.ticket i).price (PriceData.ledger8146.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 50 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8146_0000 k

private theorem core8147 : (catalogue 8147).count=10 ∧ (catalogue 8147).axis=1 ∧
    Numbers.base8147=Block.rawMatrix (catalogue 8147).count (catalogue 8147) := by decide +kernel

private theorem windows8147_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8147) PriceData.ledger8147 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8147) PriceData.ledger8147 10 1 Numbers.base8147
    (core8147).1 (core8147).2.1 (core8147).2.2 96 0 11 IntegerChecks.batch8147_0000 k

theorem numeric8147 (i : Fin PriceData.ledger8147.ticketCount) :
    Supported (catalogue 8147) (PriceData.ledger8147.ticket i).terms
      (PriceData.ledger8147.ticket i).price (PriceData.ledger8147.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8147_0000 k

end Levine.BookPair.PriceArithmetic
