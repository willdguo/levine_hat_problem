import Levine.CertifiedCensusFilters
import Levine.IncidenceReceipts

/-! A count using only row certificates already replayed in the kernel.
Every index for which the upper-bound theorem still asks for a proof
passes this explicitly counted filter. -/
namespace Levine.CertifiedCensus
open SpaceCensus

def afterReceipts (r k : ℕ) := beforeIncidence r k && !IncidenceReceipts.passed r k

theorem remaining_implies_afterReceipts {r k : ℕ} (h : remaining r k=true) : afterReceipts r k=true := by
  simp only [remaining,Bool.and_eq_true] at h
  have hi := h.1.2
  have hp := hi
  simp only [IncidenceCensus.remaining,Bool.and_eq_true] at hp
  simp [afterReceipts,beforeIncidence,h.1.1,h.2,hp.1.1,IncidenceReceipts.survives hi]

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
theorem counts_after_receipts : [3,4,5,6,7].map (fun r => ((List.range (Archive.count r)).filter (afterReceipts r)).length)
    = [1331,4745,2523,315,unresolvedSevenCount] := by decide +kernel

end Levine.CertifiedCensus
