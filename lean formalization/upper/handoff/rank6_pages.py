"""Propose all page envelopes for chart 251.

Each Lean sheet compares every orientation with the original character
table and verifies invariance under the four free sign changes. The
assembly checks the address of each cut independently.
"""
from pathlib import Path
import re
import sys
import middle_rows
import rank6_signed_data as data
from fixed_bridge import envelope


def bank_indices():
    tags = {}
    for path in sorted((data.p/'LowSignedSheets').glob('Part*.lean')):
        part = int(path.stem[4:])
        names = re.findall(r'entry(\d+)', path.read_text().split(' := #[')[-1])
        tags.update((int(c), 256*part+j) for j,c in enumerate(names))
    for path in sorted(data.out.glob('Cuts??.lean')):
        part = int(path.stem[4:])
        names = re.findall(r'private def cut(\d+)', path.read_text())
        tags.update((int(c), 2048+64*part+j) for j,c in enumerate(names))
    return tags


def emit(dest):
    dest.mkdir(exist_ok=True)
    indices = bank_indices()
    words = [middle_rows.section(w) ^ c for w in middle_rows.span(
        middle_rows.entries(6)[251]) for c in middle_rows.SIMPLEX]
    assert len(set(words)) == len(words) == 1024
    size = 128
    for start in range(0, len(words), size):
        part = start // size
        block = words[start:start+size]
        text = """import Levine.RankSixSigned.HubSigns
import Levine.RankSixSigned.Bank
import Levine.SignedStarBridge

namespace Levine.RankSixSigned.Envelopes

open FixedSpaces.Bridge

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option Elab.async false

"""
        for j, c in enumerate(block):
            vals = envelope(c, [1,4,16,64])
            table = data.pl(list(map(int,vals)))
            text += f"private def row{j} : Sheet free :=\n  widen free (bank {indices[c]}) {table} (by kernel_check_true)\n\n"
        names = ', '.join(f'row{j}' for j in range(size))
        text += f"""private def rows : Array (Sheet free) := #[{names}]

def part{part} (i : Nat) := rows[i]?.getD row0

end Levine.RankSixSigned.Envelopes
"""
        (dest/f'Envelope{part}.lean').write_text(text)


def emit_index(dest):
    text = ''.join(f'import Levine.RankSixSigned.Envelope{j}\n' for j in range(8))
    text += """import Levine.RankSixSigned.PageKeys

namespace Levine.RankSixSigned.Envelopes

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option Elab.async false

def sheets : Sheets := fun x =>
  let j := x.val % 128
  match x.val / 128 with
""" + ''.join(f'  | {j} => part{j} j\n' for j in range(7))
    text += """  | _ => part7 j

theorem correct : labels sheets = true := by kernel_check_true

end Levine.RankSixSigned.Envelopes
"""
    (dest/'EnvelopeBank.lean').write_text(text)

    for normal in [0, 36, 52, 136]:
        m = sum(1 << i for i in range(1024) if (i & normal).bit_count() % 2 == 0)
        body = f"""import Levine.RankSixSigned.EnvelopeBank

namespace Levine.RankSixSigned.Envelopes

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option Elab.async false

def target{normal} : Nat := {m:#x}

theorem keys{normal} : keyCheck sheets target{normal} = true := by kernel_check_true

end Levine.RankSixSigned.Envelopes
"""
        (dest/f'Keys{normal}.lean').write_text(body)


if __name__ == '__main__':
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else data.out
    emit(path)
    emit_index(path)
