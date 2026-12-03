import Levine.BookPairInteger.Part071B00
import Levine.BookPairInteger.Part071B01
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8180 : (catalogue 8180).count=10 ∧ (catalogue 8180).axis=1 ∧
    Numbers.base8180=Block.rawMatrix (catalogue 8180).count (catalogue 8180) := by decide +kernel

private theorem windows8180_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8180) PriceData.ledger8180 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8180) PriceData.ledger8180 10 1 Numbers.base8180
    (core8180).1 (core8180).2.1 (core8180).2.2 96 0 10 IntegerChecks.batch8180_0000 k

theorem numeric8180 (i : Fin PriceData.ledger8180.ticketCount) :
    Supported (catalogue 8180) (PriceData.ledger8180.ticket i).terms
      (PriceData.ledger8180.ticket i).price (PriceData.ledger8180.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8180_0000 k

private theorem core8191 : (catalogue 8191).count=9 ∧ (catalogue 8191).axis=1 ∧
    Numbers.base8191=Block.rawMatrix (catalogue 8191).count (catalogue 8191) := by decide +kernel

private theorem windows8191_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8191) PriceData.ledger8191 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8191) PriceData.ledger8191 9 1 Numbers.base8191
    (core8191).1 (core8191).2.1 (core8191).2.2 96 0 12 IntegerChecks.batch8191_0000 k

theorem numeric8191 (i : Fin PriceData.ledger8191.ticketCount) :
    Supported (catalogue 8191) (PriceData.ledger8191.ticket i).terms
      (PriceData.ledger8191.ticket i).price (PriceData.ledger8191.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8191_0000 k

private theorem core8193 : (catalogue 8193).count=9 ∧ (catalogue 8193).axis=1 ∧
    Numbers.base8193=Block.rawMatrix (catalogue 8193).count (catalogue 8193) := by decide +kernel

private theorem windows8193_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8193) PriceData.ledger8193 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8193) PriceData.ledger8193 9 1 Numbers.base8193
    (core8193).1 (core8193).2.1 (core8193).2.2 96 0 8 IntegerChecks.batch8193_0000 k

theorem numeric8193 (i : Fin PriceData.ledger8193.ticketCount) :
    Supported (catalogue 8193) (PriceData.ledger8193.ticket i).terms
      (PriceData.ledger8193.ticket i).price (PriceData.ledger8193.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8193_0000 k

private theorem core8195 : (catalogue 8195).count=9 ∧ (catalogue 8195).axis=1 ∧
    Numbers.base8195=Block.rawMatrix (catalogue 8195).count (catalogue 8195) := by decide +kernel

private theorem windows8195_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8195) PriceData.ledger8195 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8195) PriceData.ledger8195 9 1 Numbers.base8195
    (core8195).1 (core8195).2.1 (core8195).2.2 96 0 9 IntegerChecks.batch8195_0000 k

theorem numeric8195 (i : Fin PriceData.ledger8195.ticketCount) :
    Supported (catalogue 8195) (PriceData.ledger8195.ticket i).terms
      (PriceData.ledger8195.ticket i).price (PriceData.ledger8195.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8195_0000 k

private theorem core8196 : (catalogue 8196).count=9 ∧ (catalogue 8196).axis=1 ∧
    Numbers.base8196=Block.rawMatrix (catalogue 8196).count (catalogue 8196) := by decide +kernel

private theorem windows8196_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8196) PriceData.ledger8196 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8196) PriceData.ledger8196 9 1 Numbers.base8196
    (core8196).1 (core8196).2.1 (core8196).2.2 96 0 8 IntegerChecks.batch8196_0000 k

theorem numeric8196 (i : Fin PriceData.ledger8196.ticketCount) :
    Supported (catalogue 8196) (PriceData.ledger8196.ticket i).terms
      (PriceData.ledger8196.ticket i).price (PriceData.ledger8196.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8196_0000 k

private theorem core8197 : (catalogue 8197).count=9 ∧ (catalogue 8197).axis=1 ∧
    Numbers.base8197=Block.rawMatrix (catalogue 8197).count (catalogue 8197) := by decide +kernel

private theorem windows8197_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8197) PriceData.ledger8197 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8197) PriceData.ledger8197 9 1 Numbers.base8197
    (core8197).1 (core8197).2.1 (core8197).2.2 96 0 8 IntegerChecks.batch8197_0000 k

theorem numeric8197 (i : Fin PriceData.ledger8197.ticketCount) :
    Supported (catalogue 8197) (PriceData.ledger8197.ticket i).terms
      (PriceData.ledger8197.ticket i).price (PriceData.ledger8197.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8197_0000 k

private theorem core8199 : (catalogue 8199).count=9 ∧ (catalogue 8199).axis=1 ∧
    Numbers.base8199=Block.rawMatrix (catalogue 8199).count (catalogue 8199) := by decide +kernel

private theorem windows8199_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8199) PriceData.ledger8199 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8199) PriceData.ledger8199 9 1 Numbers.base8199
    (core8199).1 (core8199).2.1 (core8199).2.2 96 0 8 IntegerChecks.batch8199_0000 k

theorem numeric8199 (i : Fin PriceData.ledger8199.ticketCount) :
    Supported (catalogue 8199) (PriceData.ledger8199.ticket i).terms
      (PriceData.ledger8199.ticket i).price (PriceData.ledger8199.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8199_0000 k

private theorem core8203 : (catalogue 8203).count=9 ∧ (catalogue 8203).axis=1 ∧
    Numbers.base8203=Block.rawMatrix (catalogue 8203).count (catalogue 8203) := by decide +kernel

private theorem windows8203_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8203) PriceData.ledger8203 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8203) PriceData.ledger8203 9 1 Numbers.base8203
    (core8203).1 (core8203).2.1 (core8203).2.2 96 0 9 IntegerChecks.batch8203_0000 k

theorem numeric8203 (i : Fin PriceData.ledger8203.ticketCount) :
    Supported (catalogue 8203) (PriceData.ledger8203.ticket i).terms
      (PriceData.ledger8203.ticket i).price (PriceData.ledger8203.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8203_0000 k

private theorem core8204 : (catalogue 8204).count=9 ∧ (catalogue 8204).axis=1 ∧
    Numbers.base8204=Block.rawMatrix (catalogue 8204).count (catalogue 8204) := by decide +kernel

private theorem windows8204_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8204) PriceData.ledger8204 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8204) PriceData.ledger8204 9 1 Numbers.base8204
    (core8204).1 (core8204).2.1 (core8204).2.2 96 0 8 IntegerChecks.batch8204_0000 k

theorem numeric8204 (i : Fin PriceData.ledger8204.ticketCount) :
    Supported (catalogue 8204) (PriceData.ledger8204.ticket i).terms
      (PriceData.ledger8204.ticket i).price (PriceData.ledger8204.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8204_0000 k

private theorem core8205 : (catalogue 8205).count=9 ∧ (catalogue 8205).axis=1 ∧
    Numbers.base8205=Block.rawMatrix (catalogue 8205).count (catalogue 8205) := by decide +kernel

private theorem windows8205_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8205) PriceData.ledger8205 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8205) PriceData.ledger8205 9 1 Numbers.base8205
    (core8205).1 (core8205).2.1 (core8205).2.2 96 0 9 IntegerChecks.batch8205_0000 k

theorem numeric8205 (i : Fin PriceData.ledger8205.ticketCount) :
    Supported (catalogue 8205) (PriceData.ledger8205.ticket i).terms
      (PriceData.ledger8205.ticket i).price (PriceData.ledger8205.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8205_0000 k

private theorem core8206 : (catalogue 8206).count=10 ∧ (catalogue 8206).axis=1 ∧
    Numbers.base8206=Block.rawMatrix (catalogue 8206).count (catalogue 8206) := by decide +kernel

private theorem windows8206_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8206) PriceData.ledger8206 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8206) PriceData.ledger8206 10 1 Numbers.base8206
    (core8206).1 (core8206).2.1 (core8206).2.2 96 0 10 IntegerChecks.batch8206_0000 k

theorem numeric8206 (i : Fin PriceData.ledger8206.ticketCount) :
    Supported (catalogue 8206) (PriceData.ledger8206.ticket i).terms
      (PriceData.ledger8206.ticket i).price (PriceData.ledger8206.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8206_0000 k

private theorem core8210 : (catalogue 8210).count=10 ∧ (catalogue 8210).axis=1 ∧
    Numbers.base8210=Block.rawMatrix (catalogue 8210).count (catalogue 8210) := by decide +kernel

private theorem windows8210_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8210) PriceData.ledger8210 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8210) PriceData.ledger8210 10 1 Numbers.base8210
    (core8210).1 (core8210).2.1 (core8210).2.2 96 0 10 IntegerChecks.batch8210_0000 k

theorem numeric8210 (i : Fin PriceData.ledger8210.ticketCount) :
    Supported (catalogue 8210) (PriceData.ledger8210.ticket i).terms
      (PriceData.ledger8210.ticket i).price (PriceData.ledger8210.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8210_0000 k

private theorem core8218 : (catalogue 8218).count=10 ∧ (catalogue 8218).axis=1 ∧
    Numbers.base8218=Block.rawMatrix (catalogue 8218).count (catalogue 8218) := by decide +kernel

private theorem windows8218_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8218) PriceData.ledger8218 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8218) PriceData.ledger8218 10 1 Numbers.base8218
    (core8218).1 (core8218).2.1 (core8218).2.2 96 0 10 IntegerChecks.batch8218_0000 k

theorem numeric8218 (i : Fin PriceData.ledger8218.ticketCount) :
    Supported (catalogue 8218) (PriceData.ledger8218.ticket i).terms
      (PriceData.ledger8218.ticket i).price (PriceData.ledger8218.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8218_0000 k

private theorem core8220 : (catalogue 8220).count=10 ∧ (catalogue 8220).axis=1 ∧
    Numbers.base8220=Block.rawMatrix (catalogue 8220).count (catalogue 8220) := by decide +kernel

private theorem windows8220_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8220) PriceData.ledger8220 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8220) PriceData.ledger8220 10 1 Numbers.base8220
    (core8220).1 (core8220).2.1 (core8220).2.2 96 0 10 IntegerChecks.batch8220_0000 k

theorem numeric8220 (i : Fin PriceData.ledger8220.ticketCount) :
    Supported (catalogue 8220) (PriceData.ledger8220.ticket i).terms
      (PriceData.ledger8220.ticket i).price (PriceData.ledger8220.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8220_0000 k

private theorem core8221 : (catalogue 8221).count=8 ∧ (catalogue 8221).axis=1 ∧
    Numbers.base8221=Block.rawMatrix (catalogue 8221).count (catalogue 8221) := by decide +kernel

private theorem windows8221_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8221) PriceData.ledger8221 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8221) PriceData.ledger8221 8 1 Numbers.base8221
    (core8221).1 (core8221).2.1 (core8221).2.2 96 0 9 IntegerChecks.batch8221_0000 k

theorem numeric8221 (i : Fin PriceData.ledger8221.ticketCount) :
    Supported (catalogue 8221) (PriceData.ledger8221.ticket i).terms
      (PriceData.ledger8221.ticket i).price (PriceData.ledger8221.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8221_0000 k

private theorem core8223 : (catalogue 8223).count=9 ∧ (catalogue 8223).axis=1 ∧
    Numbers.base8223=Block.rawMatrix (catalogue 8223).count (catalogue 8223) := by decide +kernel

private theorem windows8223_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8223) PriceData.ledger8223 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8223) PriceData.ledger8223 9 1 Numbers.base8223
    (core8223).1 (core8223).2.1 (core8223).2.2 96 0 8 IntegerChecks.batch8223_0000 k

theorem numeric8223 (i : Fin PriceData.ledger8223.ticketCount) :
    Supported (catalogue 8223) (PriceData.ledger8223.ticket i).terms
      (PriceData.ledger8223.ticket i).price (PriceData.ledger8223.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8223_0000 k

end Levine.BookPair.PriceArithmetic
