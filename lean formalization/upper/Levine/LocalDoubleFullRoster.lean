import Levine.GraphicMinorForbidden

/-! The four vertex labels need not coincide with the four coordinate
axes. The list covers all pair-difference masks from four arbitrary
labels and zero. It includes the fifteen hyperplanes to cover dependent
labels. A proposed index is checked by containment in each case. -/

namespace Levine.LocalDoubleCut.Full.Roster

open GraphicMinor.Codes GraphicMinor.Forbidden

set_option maxHeartbeats 0
set_option maxRecDepth 32768
set_option Elab.async false

private def get (i : ℕ) : ℕ :=
  (0xfca7fc9bfc6bfc57fac7fa9dfa6dfa37f9cbf9adf95df93bf6cbf6adf65df63bf5c7f59df56df537f3a7f39bf36bf357f00feed3eeb5ee79ee1fede3edb9ed75ed2febe5ebd9eb73eb4fe87fe7e9e7d5e7b3e78fe4bfe2dfe1efdee3deb9de75de2fddd3ddb5dd79dd1fdbe9dbd5dbb3db8fd8bfd7e5d7d9d773d74fd47fd2efd1dfcfa7cf9bcf6bcf57cc33caf7c9fbc6fbc5f7c3c3bee5bed9be73be4fbde9bdd5bdb3bd8fbbd3bbb5bb79bb1fb8dfb7e3b7b9b775b72fb4efb27fb1bfafc7af9daf6daf37acf7aa55a9fda6fda5a5a3f79fcb9fad9f5d9f3b9cfb9afd9999966995fd93fb8e7f8dbf8bdf87ef7ee97ed57eb37e8f7de57dd97d737d4f7be37bb97b757b2f78ef77d377b57779771f74df72bf717f6fcb6fad6f5d6f3b6cfb6afd6969669965fd63fb5fc75f9d5f6d5f375cf75aa559fd56fd555553f74ebf4d7f4bef47df3fa73f9b3f6b3f573cc33af739fb36fb35f733332edf2def2b7f27bf1eef1ddf1bbf177f0f0f00ff >>> (16*i)) % 65536

def masks : List ℕ := (List.range 183).map get

private def hint (m : ℕ) : ℕ :=
  let shift := (0x12014b50380500003058030282f0c80010c4c024010941622c3d000320c803084571c8260fc0a0b805074510e4090100e014090100a0600007c82000210183a0a400004070080508c1500008000030440900804 >>> (10*(m%67))) % 1024
  (0xa1006d140001667403000b0f287b6d5f870300a4210000003b00005b009647521546af3a494f7c750558478a181333001200a2638e5114075193719fa30100479c780073000f002425a911066400429e00424e1daa002f029200864d720640014e718c0071010240004680000000000d534001a0389b3718002200109e0248019024716245369e18240a419e000045096b006c398f01038b7a1401ae00198500614f5800156a009a27070cad1400000407066e3e16002aa74c2e0647795a00003f020000002640a80022ac0600846925008d06001b00440a3500156c232c41002c00230000000d440b6c1c006c7d5e02250018203c833d6f00571407020097b600011f2499811c084b000014b40ab56f16010100600e04002225013200982b1c007756526c4a005d060a6800000315ab0000000a340000147f254e54404700007600464001b24f0a0140b1014f0fa5434e00005289a655b3191e0019001701311a028246007e00414f1400760f9500018a2d00069491000a5c19001b22881c0152000840410050305944000029000002000067006c44b09d006570000000000000196c >>> (8*((m+shift)%419))) % 256

private def test (m : ℕ) :=
  (m &&& get (hint m % 183)) == m

private theorem swap1 (a b c d : Code 4) : mask a b c d = mask b a c d := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [mask, Nat.testBit_or, Nat.xor_comm b.val a.val]
  ac_rfl

private theorem swap2 (a b c d : Code 4) : mask a b c d = mask a c b d := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [mask, Nat.testBit_or, Nat.xor_comm c.val b.val]
  ac_rfl

private theorem swap3 (a b c d : Code 4) : mask a b c d = mask a b d c := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [mask, Nat.testBit_or, Nat.xor_comm d.val c.val]
  ac_rfl

private def mk (a b c d : ℕ) : ℕ :=
  1 ||| 2^a ||| 2^b ||| 2^c ||| 2^d |||
    2^(a ^^^ b) ||| 2^(a ^^^ c) ||| 2^(a ^^^ d) |||
    2^(b ^^^ c) ||| 2^(b ^^^ d) ||| 2^(c ^^^ d)

private def sweep (a : ℕ) :=
  (List.range 16).all fun b =>
  if a ≤ b then
    (List.range 16).all fun c =>
    if b ≤ c then
      (List.range 16).all fun d => if c ≤ d then test (mk a b c d) else true
    else true
  else true

private theorem checked : (List.range 16).all sweep = true := by decide +kernel

private theorem sorted (a b c d : Code 4) (ab : a ≤ b) (bc : b ≤ c) (cd : c ≤ d) :
    test (mask a b c d) = true := by
  have y := List.all_eq_true.mp checked a.val (List.mem_range.mpr a.isLt)
  unfold sweep at y
  have z := List.all_eq_true.mp y b.val (List.mem_range.mpr b.isLt)
  rw [if_pos (show a.val ≤ b.val from ab)] at z
  have u := List.all_eq_true.mp z c.val (List.mem_range.mpr c.isLt)
  rw [if_pos (show b.val ≤ c.val from bc)] at u
  have v := List.all_eq_true.mp u d.val (List.mem_range.mpr d.isLt)
  rw [if_pos (show c.val ≤ d.val from cd)] at v
  exact v

private theorem triple (a b c d : Code 4) (ab : a ≤ b) (bc : b ≤ c) :
    test (mask a b c d) = true := by
  rcases le_total c d with cd|dc
  · exact sorted a b c d ab bc cd
  rw [swap3]
  rcases le_total b d with bd|db
  · exact sorted a b d c ab bd dc
  rw [swap2]
  rcases le_total a d with ad|da
  · exact sorted a d b c ad db bc
  rw [swap1]
  exact sorted d a b c da ab bc

private theorem double (a b c d : Code 4) (ab : a ≤ b) :
    test (mask a b c d) = true := by
  rcases le_total b c with bc|cb
  · exact triple a b c d ab bc
  rw [swap2]
  rcases le_total a c with ac|ca
  · exact triple a c b d ac cb
  rw [swap1]
  exact triple c a b d ca ab

theorem covers (a b c d : Code 4) :
    ∃ q ∈ masks, mask a b c d &&& q = mask a b c d := by
  have h : test (mask a b c d) = true := by
    rcases le_total a b with ab|ba
    · exact double a b c d ab
    rw [swap1]
    exact double b a c d ba
  let i := hint (mask a b c d) % 183
  have hi : i < 183 := Nat.mod_lt _ (by decide)
  exact ⟨get i,List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩,beq_iff_eq.mp h⟩

end Levine.LocalDoubleCut.Full.Roster
