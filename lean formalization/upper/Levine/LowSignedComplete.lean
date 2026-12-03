import Levine.LowSignedRows
import Levine.LowSignedMatrixRecord
import Levine.LowUnsignedData
import Levine.Quotient.CensusBoolean

/-! Every rank-two graph left by the unsigned prices is identified by
its actual star list. A high decoder on that list must use one of the
84 explicitly recorded signed terminal cases. -/
namespace Levine.LowSigned

open Anchor CutSpace FiniteGame Terminal

set_option maxRecDepth 65536
set_option maxHeartbeats 520000000

private def linked (r : Fin 5732) : Bool :=
  LowUnsigned.paid r || ((lookup r).row.number==r.val && (lookup r).row.stars==LowUnsigned.canonical r)

private theorem linked_all : (List.finRange 5732).all linked=true := by kernel_check_true

theorem high_terminal (r : Fin 5732) (unpaid : LowUnsigned.paid r=false) (z : Fin 1024)
    {n : ℕ} {i j : Point → Fin n}
    (real : (Signature.mk z.val (LowUnsigned.canonical r)).Realizes i j)
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    (r.val,z.val)∈terminalPairs := by
  have h := List.all_eq_true.mp linked_all r (List.mem_finRange r)
  simp only [linked,unpaid,Bool.false_or,Bool.and_eq_true,beq_iff_eq] at h
  have placed : (Signature.mk z.val (lookup r).row.stars).Realizes i j := by simpa only [h.2] using real
  have result := (lookup r).row.terminal_of_matrix profile matrixPrice terminalPairs (lookup r).proof z placed f high
  simpa only [h.1] using result

end Levine.LowSigned
