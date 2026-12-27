import Levine.GraphBatch
import Levine.GraphBatchReplayed
import Levine.GraphOpenMasks
import Levine.UpperGraphCases

/-! An exact split of the graph condition in the measurable upper bound.
Only the proof-carrying index discharges cases here. The December 26
snapshot separates the previous certificates from the outstanding work.
Its literals never count as proofs. -/
namespace Levine.GraphBatch
open SpaceCensus PhysicalChartRanks PhysicalRemainder
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

/-- Union of NewPhysicalVerifiedBatch6 and the separate rank indices
through December 26 (0600 for ranks four and six, 0700 for rank five).
Rank three is handled as a whole by RankThreeConditionalJoin. -/
def previousBits : ℕ → ℕ
  | 4 => 0x100000000000020010000340001004002200000001010000000000000020000d1114000102000080858000000000020000000000000000002000350000501020000000080040000004000020000001000000200014000000000000000040400000000000101002001000000400a010480008000020000000000000401001001000110108100000000a08800000000000040000102640000a80024a000004400000004060100040000000024002008000000810b002040008400000101000000080000800400600078009140020004000c00a1300000940484088400900800008002000000200800000000001000000000100a040021020404014008021110080054091400000000000001080000148600002000400000000000010413000002004000c400200080024310200000000010000000000a0800000000184040102080000014898022002040004000400002c00010042404121010800080000000002000000000008000a002201104040000600000203100045100400400e00000002600a002000000400400001024000200000441000810320200400000000884202002c81004544140004003000000088000000804508000010000042000800004008200003002010810104014000100048411001000000010208000800002000003040000031025980200200002042008000400000000000000000000000208000080000028000000001000400400000002000020000000000240021009402040540800000000000000004010000930200000000040080c4000200a000040400016c0a1c0a20881040001190200200161040000004080a023800806083903160002200a80808c00027004050408d89910002288208001000848004844022090c60000002200010060f090501060b1000112400000611825121418007044200048850002603007d302142860802a80048b10088020008784216000201180493248080005200524b29400a384b204820304206010808b000010000001600242010800000a0
  | 5 => 0x100000040b0000200c04000802002200800200040000000001000030400000000000002000000000008000020800000000000004000000000000000000030d8000a888000002044a00020012000010002000002000000080000005024020010000804100940100000000000021002800000200000100400000024800308015002000052480020602400000e41002280014040002800026488462260040660800002a001911280464008000108910900000024c0000202008008202c108000040008080012004048009200950000800000210000501010011140622004011000180200001000100480000401000100400200740080002004800002400000100006e00080200900032421801004008042060001a0803511442100008000488000102194000004b49758000000402882812008800212000000100220400840001084802402001054c0418440a048cd8002000600384004482800000180009a01a1a1a820080120010828402000010400004a4290c02002004022003000b00140082098b08105122312801800780034180008288807800110000220040020002000040080002200303002900040a040900844004100c000c00080000920000850061428020c61000200028000011220502a10021000640800a2020025002580000a20014418301080801004018823002420000080008a812330800500166008010a200cc05004380062000104002018800280150801820404800000000400000000
  | 6 => 0x108001401204200a0080101010000000000e0400400c01018d9e00822100400910004022000004048000008121001000058638030400c2001042230000000010000004000000004480801c0e040400100
  | _ => 0

def prior (r k : ℕ) : Bool := decide (r = 3) || (previousBits r).testBit k

/-- This predicate is the exact remaining graph hypothesis after using
the new cases and the earlier cases already replayed in this build. -/
def unjoined (r k : ℕ) : Bool := remaining r k && (!(mask r).testBit k && !(Replayed.mask r).testBit k)

/-- The two parts of the remaining hypothesis. A wrong previousBits
literal can only move a row from one part to the other. -/
def earlier (r k : ℕ) : Bool := unjoined r k && prior r k
def pending (r k : ℕ) : Bool := unjoined r k && !prior r k

def RequiredFor (p : ℕ → ℕ → Bool) : Prop :=
  ∀ r, 3 ≤ r → r ≤ 6 → ∀ k : Fin (Archive.count r),
    p r k.val = true → Checked (Archive.basis r k.val)

theorem discharge (rest : RequiredFor unjoined) : PhysicalRemainder.Required := by
  intro r lo hi k keep
  by_cases pass : (mask r).testBit k.val = true
  · exact (index r).sound k (by rw [bits_eq]; exact pass)
  · by_cases archived : (Replayed.mask r).testBit k.val = true
    · exact (Replayed.index r).sound k (by rw [Replayed.bits_eq]; exact archived)
    · exact rest r lo hi k (by simp [unjoined, keep, pass, archived])

theorem join (old : RequiredFor earlier) (rest : RequiredFor pending) :
    RequiredFor unjoined := by
  intro r lo hi k keep
  by_cases h : prior r k.val = true
  · exact old r lo hi k (by simp [earlier, keep, h])
  · exact rest r lo hi k (by simp [pending, keep, h])

/-- No assumption on the validity of a census mask or generator.
Both sets of outstanding certificates are explicit hypotheses. -/
theorem upper (old : RequiredFor earlier) (rest : RequiredFor pending) :
    UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_physicalRemainder (discharge (join old rest))

def rows (p : ℕ → ℕ → Bool) (r : ℕ) : ℕ :=
  ((List.range (Archive.count r)).filter (p r)).length

/-- Enumerate the exact obligations for ranks four through six. Passing
`true` selects earlier proofs still needed by the incremental build.
Passing `false` selects the cases not present in any of the indices. -/
def requestedKeys (old : Bool) (r : ℕ) : List ℕ :=
  (List.range (Archive.count r)).filter fun k =>
    (openBits r).testBit k &&
      (!(mask r).testBit k && !(Replayed.mask r).testBit k) &&
      ((previousBits r).testBit k == old)

theorem requestedKeys_eq {r : ℕ} (lo : 4 ≤ r) (hi : r ≤ 6) (old : Bool) :
    requestedKeys old r =
      (List.range (Archive.count r)).filter (if old then earlier r else pending r) := by
  have ne : r ≠ 3 := by omega
  apply List.filter_congr
  intro k hk
  have h := openBits_eq lo hi ⟨k, List.mem_range.mp hk⟩
  change remaining r k = _ at h
  cases old <;> simp [earlier, pending, prior, unjoined, h, ne]

theorem requestedKeys_nodup (old : Bool) (r : ℕ) : (requestedKeys old r).Nodup :=
  List.nodup_range.filter _

/-- No rank-three case is pending. This equivalence allows the next
certificate search to work entirely with the enumerated archive IDs. -/
theorem pending_iff :
    RequiredFor pending ↔
      ∀ r, 4 ≤ r → r ≤ 6 → ∀ k ∈ requestedKeys false r,
        Checked (Archive.basis r k) := by
  constructor
  · intro h r lo hi k hk
    rw [requestedKeys_eq lo hi] at hk
    obtain ⟨mem, keep⟩ := List.mem_filter.mp hk
    exact h r (by omega) hi ⟨k, List.mem_range.mp mem⟩ keep
  · intro h r lo hi k keep
    by_cases eq : r = 3
    · simp [pending, prior, eq] at keep
    have lo' : 4 ≤ r := by omega
    apply h r lo' hi k.val
    rw [requestedKeys_eq lo' hi]
    exact List.mem_filter.mpr ⟨List.mem_range.mpr k.isLt, keep⟩

private theorem pending_size {r n : ℕ} (lo : 4 ≤ r) (hi : r ≤ 6)
    (computed : (requestedKeys false r).length = n) : rows pending r = n := by
  rw [requestedKeys_eq lo hi] at computed
  exact computed

private theorem earlier_size {r n : ℕ} (lo : 4 ≤ r) (hi : r ≤ 6)
    (computed : (requestedKeys true r).length = n) : rows earlier r = n := by
  rw [requestedKeys_eq lo hi] at computed
  exact computed

theorem earlier_three : rows earlier 3 = 419 := by
  have eq : earlier 3 = remaining 3 := by
    funext k
    simp [earlier, unjoined, prior, mask, Replayed.mask]
  exact (congrArg (fun f => ((List.range (Archive.count 3)).filter f).length) eq).trans three_count

theorem earlier_four : rows earlier 4 = 571 :=
  earlier_size (by decide) (by decide) (by decide +kernel)

theorem earlier_five : rows earlier 5 = 527 :=
  earlier_size (by decide) (by decide) (by decide +kernel)

theorem earlier_six : rows earlier 6 = 86 :=
  earlier_size (by decide) (by decide) (by decide +kernel)

theorem earlier_total :
    rows earlier 3 + rows earlier 4 + rows earlier 5 + rows earlier 6 = 1603 := by
  rw [earlier_three, earlier_four, earlier_five, earlier_six]

theorem pending_three : rows pending 3 = 0 := by
  simp [rows, pending, prior]

theorem pending_four : rows pending 4 = 695 :=
  pending_size (by decide) (by decide) (by decide +kernel)

theorem pending_five : rows pending 5 = 810 :=
  pending_size (by decide) (by decide) (by decide +kernel)

theorem pending_six : rows pending 6 = 172 :=
  pending_size (by decide) (by decide) (by decide +kernel)

theorem pending_total :
    rows pending 3 + rows pending 4 + rows pending 5 + rows pending 6 = 1677 :=
  by rw [pending_three, pending_four, pending_five, pending_six]

theorem partition (r : ℕ) :
    rows unjoined r = rows earlier r + rows pending r := by
  have eq := List.length_eq_countP_add_countP (prior r)
    (l := (List.range (Archive.count r)).filter (unjoined r))
  let ks := List.range (Archive.count r)
  change (ks.filter (unjoined r)).length =
    (ks.filter (fun k => unjoined r k && prior r k)).length +
    (ks.filter (fun k => unjoined r k && !prior r k)).length
  simpa [ks, List.countP_eq_length_filter, List.filter_filter, Bool.and_comm] using eq

private theorem sum_parts {a b c d x y z w n m : ℕ}
    (first : a + b + c + d = n) (second : x + y + z + w = m) :
    a + x + (b + y) + (c + z) + (d + w) = n + m := by omega

theorem unjoined_total :
    rows unjoined 3 + rows unjoined 4 + rows unjoined 5 + rows unjoined 6 =
      1603 + 1677 := by
  simp only [partition]
  exact sum_parts earlier_total pending_total

end Levine.GraphBatch
