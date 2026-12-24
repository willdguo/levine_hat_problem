import Levine.MiddleRankIndex

/-! Source-derived proposed mask literals. The separate arithmetic theorem
checks the residual mask, and OldMiddleRankSix.index_bits checks the old
mask against actual proof-carrying receipts. -/
namespace Levine.OldMiddleRankSix
open SpaceCensus
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def oldMask : ℕ := 0x2000000000080080000000000408002002000000384044800001000040000004208000100400000000000820400000004200000401000000080040820000428002d0108804000410010040000a0101080
def openMask : ℕ := 0x1081294053a6200e7080307011b2028150ce14c0418d0103afbe288237b3410b1823582a89b10484d08060c12101f803bdd738a30415c78c9256ab015440a9361d2e6e755369fa4cfe829f2fe5fc0ef5f

def expectedOldRows : List ℕ := [7, 12, 20, 29, 31, 50, 60, 72, 78, 94, 103, 107, 112, 120, 122, 123, 125, 139, 141, 146, 165, 171, 178, 191, 220, 230, 253, 258, 290, 297, 303, 350, 360, 379, 385, 390, 418, 436, 459, 462, 466, 474, 479, 480, 481, 509, 521, 535, 542, 587, 599, 641]
def expectedOpenRows : List ℕ := [0, 1, 2, 3, 4, 6, 8, 9, 10, 11, 13, 14, 15, 22, 23, 24, 25, 26, 27, 28, 30, 33, 34, 35, 36, 37, 38, 39, 41, 44, 45, 46, 47, 48, 51, 53, 59, 61, 62, 63, 64, 65, 66, 67, 70, 71, 74, 77, 79, 80, 81, 82, 83, 84, 87, 89, 90, 92, 93, 96, 98, 100, 102, 104, 105, 106, 109, 110, 111, 113, 114, 117, 118, 119, 121, 124, 126, 127, 128, 133, 134, 136, 137, 140, 143, 145, 147, 154, 158, 160, 162, 164, 172, 173, 175, 177, 179, 181, 182, 184, 186, 189, 192, 195, 198, 199, 203, 204, 205, 206, 210, 211, 212, 214, 216, 222, 228, 229, 233, 235, 239, 240, 241, 244, 245, 246, 248, 250, 251, 252, 254, 255, 256, 257, 259, 260, 261, 271, 272, 273, 274, 275, 276, 284, 289, 292, 298, 299, 305, 306, 315, 320, 322, 323, 326, 331, 334, 340, 344, 345, 347, 348, 351, 355, 357, 359, 361, 367, 368, 370, 372, 373, 377, 383, 384, 388, 389, 391, 396, 402, 404, 405, 408, 409, 411, 412, 413, 414, 416, 417, 421, 427, 431, 433, 437, 438, 439, 440, 441, 443, 444, 445, 446, 447, 449, 451, 452, 453, 460, 468, 470, 471, 475, 476, 482, 490, 491, 494, 496, 501, 502, 503, 506, 507, 512, 514, 516, 523, 525, 533, 536, 537, 539, 540, 544, 552, 553, 554, 560, 561, 571, 576, 577, 578, 581, 582, 583, 593, 597, 598, 601, 603, 604, 605, 608, 610, 618, 620, 623, 625, 628, 635, 640]

theorem oldRows : (List.range (Archive.count 6)).filter oldMask.testBit = expectedOldRows := by decide +kernel
theorem openRows : (List.range (Archive.count 6)).filter openMask.testBit = expectedOpenRows := by decide +kernel
theorem oldCount : expectedOldRows.length = 52 := rfl
theorem openCount : expectedOpenRows.length = 263 := rfl

end Levine.OldMiddleRankSix
