import Levine.BookPairInteger.Part062B00
import Levine.BookPairInteger.Part062B01
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core6185 : (catalogue 6185).count=9 ∧ (catalogue 6185).axis=0 ∧
    Numbers.base6185=Block.rawMatrix (catalogue 6185).count (catalogue 6185) := by decide +kernel

private theorem windows6185_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6185) PriceData.ledger6185 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6185) PriceData.ledger6185 9 0 Numbers.base6185
    (core6185).1 (core6185).2.1 (core6185).2.2 96 0 8 IntegerChecks.batch6185_0000 k

theorem numeric6185 (i : Fin PriceData.ledger6185.ticketCount) :
    Supported (catalogue 6185) (PriceData.ledger6185.ticket i).terms
      (PriceData.ledger6185.ticket i).price (PriceData.ledger6185.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6185_0000 k

private theorem core6189 : (catalogue 6189).count=9 ∧ (catalogue 6189).axis=0 ∧
    Numbers.base6189=Block.rawMatrix (catalogue 6189).count (catalogue 6189) := by decide +kernel

private theorem windows6189_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6189) PriceData.ledger6189 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6189) PriceData.ledger6189 9 0 Numbers.base6189
    (core6189).1 (core6189).2.1 (core6189).2.2 96 0 8 IntegerChecks.batch6189_0000 k

theorem numeric6189 (i : Fin PriceData.ledger6189.ticketCount) :
    Supported (catalogue 6189) (PriceData.ledger6189.ticket i).terms
      (PriceData.ledger6189.ticket i).price (PriceData.ledger6189.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6189_0000 k

private theorem core6191 : (catalogue 6191).count=9 ∧ (catalogue 6191).axis=0 ∧
    Numbers.base6191=Block.rawMatrix (catalogue 6191).count (catalogue 6191) := by decide +kernel

private theorem windows6191_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6191) PriceData.ledger6191 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6191) PriceData.ledger6191 9 0 Numbers.base6191
    (core6191).1 (core6191).2.1 (core6191).2.2 96 0 8 IntegerChecks.batch6191_0000 k

theorem numeric6191 (i : Fin PriceData.ledger6191.ticketCount) :
    Supported (catalogue 6191) (PriceData.ledger6191.ticket i).terms
      (PriceData.ledger6191.ticket i).price (PriceData.ledger6191.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6191_0000 k

private theorem core6193 : (catalogue 6193).count=9 ∧ (catalogue 6193).axis=0 ∧
    Numbers.base6193=Block.rawMatrix (catalogue 6193).count (catalogue 6193) := by decide +kernel

private theorem windows6193_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6193) PriceData.ledger6193 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6193) PriceData.ledger6193 9 0 Numbers.base6193
    (core6193).1 (core6193).2.1 (core6193).2.2 96 0 8 IntegerChecks.batch6193_0000 k

theorem numeric6193 (i : Fin PriceData.ledger6193.ticketCount) :
    Supported (catalogue 6193) (PriceData.ledger6193.ticket i).terms
      (PriceData.ledger6193.ticket i).price (PriceData.ledger6193.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6193_0000 k

private theorem core6225 : (catalogue 6225).count=9 ∧ (catalogue 6225).axis=0 ∧
    Numbers.base6225=Block.rawMatrix (catalogue 6225).count (catalogue 6225) := by decide +kernel

private theorem windows6225_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6225) PriceData.ledger6225 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6225) PriceData.ledger6225 9 0 Numbers.base6225
    (core6225).1 (core6225).2.1 (core6225).2.2 96 0 8 IntegerChecks.batch6225_0000 k

theorem numeric6225 (i : Fin PriceData.ledger6225.ticketCount) :
    Supported (catalogue 6225) (PriceData.ledger6225.ticket i).terms
      (PriceData.ledger6225.ticket i).price (PriceData.ledger6225.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6225_0000 k

private theorem core6771 : (catalogue 6771).count=9 ∧ (catalogue 6771).axis=0 ∧
    Numbers.base6771=Block.rawMatrix (catalogue 6771).count (catalogue 6771) := by decide +kernel

private theorem windows6771_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 6771) PriceData.ledger6771 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6771) PriceData.ledger6771 9 0 Numbers.base6771
    (core6771).1 (core6771).2.1 (core6771).2.2 96 0 9 IntegerChecks.batch6771_0000 k

theorem numeric6771 (i : Fin PriceData.ledger6771.ticketCount) :
    Supported (catalogue 6771) (PriceData.ledger6771.ticket i).terms
      (PriceData.ledger6771.ticket i).price (PriceData.ledger6771.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6771_0000 k

private theorem core6934 : (catalogue 6934).count=9 ∧ (catalogue 6934).axis=0 ∧
    Numbers.base6934=Block.rawMatrix (catalogue 6934).count (catalogue 6934) := by decide +kernel

private theorem windows6934_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 6934) PriceData.ledger6934 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6934) PriceData.ledger6934 9 0 Numbers.base6934
    (core6934).1 (core6934).2.1 (core6934).2.2 96 0 9 IntegerChecks.batch6934_0000 k

theorem numeric6934 (i : Fin PriceData.ledger6934.ticketCount) :
    Supported (catalogue 6934) (PriceData.ledger6934.ticket i).terms
      (PriceData.ledger6934.ticket i).price (PriceData.ledger6934.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6934_0000 k

private theorem core6988 : (catalogue 6988).count=9 ∧ (catalogue 6988).axis=0 ∧
    Numbers.base6988=Block.rawMatrix (catalogue 6988).count (catalogue 6988) := by decide +kernel

private theorem windows6988_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6988) PriceData.ledger6988 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6988) PriceData.ledger6988 9 0 Numbers.base6988
    (core6988).1 (core6988).2.1 (core6988).2.2 96 0 8 IntegerChecks.batch6988_0000 k

theorem numeric6988 (i : Fin PriceData.ledger6988.ticketCount) :
    Supported (catalogue 6988) (PriceData.ledger6988.ticket i).terms
      (PriceData.ledger6988.ticket i).price (PriceData.ledger6988.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6988_0000 k

private theorem core7008 : (catalogue 7008).count=9 ∧ (catalogue 7008).axis=0 ∧
    Numbers.base7008=Block.rawMatrix (catalogue 7008).count (catalogue 7008) := by decide +kernel

private theorem windows7008_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7008) PriceData.ledger7008 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7008) PriceData.ledger7008 9 0 Numbers.base7008
    (core7008).1 (core7008).2.1 (core7008).2.2 96 0 8 IntegerChecks.batch7008_0000 k

theorem numeric7008 (i : Fin PriceData.ledger7008.ticketCount) :
    Supported (catalogue 7008) (PriceData.ledger7008.ticket i).terms
      (PriceData.ledger7008.ticket i).price (PriceData.ledger7008.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7008_0000 k

private theorem core7054 : (catalogue 7054).count=9 ∧ (catalogue 7054).axis=0 ∧
    Numbers.base7054=Block.rawMatrix (catalogue 7054).count (catalogue 7054) := by decide +kernel

private theorem windows7054_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 7054) PriceData.ledger7054 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7054) PriceData.ledger7054 9 0 Numbers.base7054
    (core7054).1 (core7054).2.1 (core7054).2.2 96 0 15 IntegerChecks.batch7054_0000 k

theorem numeric7054 (i : Fin PriceData.ledger7054.ticketCount) :
    Supported (catalogue 7054) (PriceData.ledger7054.ticket i).terms
      (PriceData.ledger7054.ticket i).price (PriceData.ledger7054.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7054_0000 k

private theorem core7055 : (catalogue 7055).count=10 ∧ (catalogue 7055).axis=0 ∧
    Numbers.base7055=Block.rawMatrix (catalogue 7055).count (catalogue 7055) := by decide +kernel

private theorem windows7055_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 7055) PriceData.ledger7055 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7055) PriceData.ledger7055 10 0 Numbers.base7055
    (core7055).1 (core7055).2.1 (core7055).2.2 96 0 12 IntegerChecks.batch7055_0000 k

theorem numeric7055 (i : Fin PriceData.ledger7055.ticketCount) :
    Supported (catalogue 7055) (PriceData.ledger7055.ticket i).terms
      (PriceData.ledger7055.ticket i).price (PriceData.ledger7055.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7055_0000 k

private theorem core7057 : (catalogue 7057).count=10 ∧ (catalogue 7057).axis=0 ∧
    Numbers.base7057=Block.rawMatrix (catalogue 7057).count (catalogue 7057) := by decide +kernel

private theorem windows7057_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 7057) PriceData.ledger7057 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7057) PriceData.ledger7057 10 0 Numbers.base7057
    (core7057).1 (core7057).2.1 (core7057).2.2 96 0 10 IntegerChecks.batch7057_0000 k

theorem numeric7057 (i : Fin PriceData.ledger7057.ticketCount) :
    Supported (catalogue 7057) (PriceData.ledger7057.ticket i).terms
      (PriceData.ledger7057.ticket i).price (PriceData.ledger7057.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7057_0000 k

private theorem core7059 : (catalogue 7059).count=9 ∧ (catalogue 7059).axis=0 ∧
    Numbers.base7059=Block.rawMatrix (catalogue 7059).count (catalogue 7059) := by decide +kernel

private theorem windows7059_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7059) PriceData.ledger7059 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7059) PriceData.ledger7059 9 0 Numbers.base7059
    (core7059).1 (core7059).2.1 (core7059).2.2 96 0 8 IntegerChecks.batch7059_0000 k

theorem numeric7059 (i : Fin PriceData.ledger7059.ticketCount) :
    Supported (catalogue 7059) (PriceData.ledger7059.ticket i).terms
      (PriceData.ledger7059.ticket i).price (PriceData.ledger7059.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7059_0000 k

private theorem core7061 : (catalogue 7061).count=9 ∧ (catalogue 7061).axis=0 ∧
    Numbers.base7061=Block.rawMatrix (catalogue 7061).count (catalogue 7061) := by decide +kernel

private theorem windows7061_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7061) PriceData.ledger7061 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7061) PriceData.ledger7061 9 0 Numbers.base7061
    (core7061).1 (core7061).2.1 (core7061).2.2 96 0 8 IntegerChecks.batch7061_0000 k

theorem numeric7061 (i : Fin PriceData.ledger7061.ticketCount) :
    Supported (catalogue 7061) (PriceData.ledger7061.ticket i).terms
      (PriceData.ledger7061.ticket i).price (PriceData.ledger7061.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7061_0000 k

private theorem core7063 : (catalogue 7063).count=9 ∧ (catalogue 7063).axis=0 ∧
    Numbers.base7063=Block.rawMatrix (catalogue 7063).count (catalogue 7063) := by decide +kernel

private theorem windows7063_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7063) PriceData.ledger7063 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7063) PriceData.ledger7063 9 0 Numbers.base7063
    (core7063).1 (core7063).2.1 (core7063).2.2 96 0 8 IntegerChecks.batch7063_0000 k

theorem numeric7063 (i : Fin PriceData.ledger7063.ticketCount) :
    Supported (catalogue 7063) (PriceData.ledger7063.ticket i).terms
      (PriceData.ledger7063.ticket i).price (PriceData.ledger7063.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7063_0000 k

private theorem core7065 : (catalogue 7065).count=9 ∧ (catalogue 7065).axis=0 ∧
    Numbers.base7065=Block.rawMatrix (catalogue 7065).count (catalogue 7065) := by decide +kernel

private theorem windows7065_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7065) PriceData.ledger7065 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7065) PriceData.ledger7065 9 0 Numbers.base7065
    (core7065).1 (core7065).2.1 (core7065).2.2 96 0 8 IntegerChecks.batch7065_0000 k

theorem numeric7065 (i : Fin PriceData.ledger7065.ticketCount) :
    Supported (catalogue 7065) (PriceData.ledger7065.ticket i).terms
      (PriceData.ledger7065.ticket i).price (PriceData.ledger7065.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7065_0000 k

end Levine.BookPair.PriceArithmetic
