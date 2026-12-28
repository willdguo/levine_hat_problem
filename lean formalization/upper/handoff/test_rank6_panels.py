"""Small deterministic Python checks for the chart packaging code."""
import re
from unittest import TestCase, main

from rank6_panels import decode, grouped_modules, groups, packed, routing, split_tail


class PanelTests(TestCase):
    def test_addresses(self):
        displaced = ('fun j => let i := j % 4; if (readGuide #[0xb] (i / 32)).testBit (i % 32) '
                     'then readGuide #[0x4000000000000000200000001] '
                     '(readGuide #[0x200000000] (i / 2) + i % 2) else 0')
        cases = [
            ('fun _ => 0', [0, 0, 0, 0]),
            ('fun j => match j with\n      | 1 => 9\n      | _ => 0', [0, 9, 0, 0]),
            ('fun j => readGuide #[0x30000000200000001] (j % 3)', [1, 2, 3, 1]),
            (displaced, [1, 2, 0, 4]),
        ]
        for expr, want in cases:
            self.assertEqual(list(map(decode(expr), range(4))), want)

    def test_panels(self):
        defs = dict(symmetries='[⟨[],[]⟩, ⟨[],[]⟩]', guard='Pivot.Spaces.alternate Remainder.guard fixed10',
                    prices='Pivot.Spaces.alternate route tickets', route='Pivot.Spaces.alternate blockGate signedGate')
        for n in (256, 512, 1024):
            route = routing(defs, n)
            self.assertEqual([route(i) for i in (2,4,8,16*n+32)], [(2,0),(3,0),(1,0),(0,2)])
            bits = packed(range(48000))
            masks = list(groups(bits, lambda a: a*16, route))
            self.assertTrue(all(0 < z.bit_count() <= 1024 for z in masks))
            self.assertEqual(sum(masks), bits)
            self.assertEqual(sum(z.bit_count() for z in masks), bits.bit_count())

    def test_chart_namespaces_and_masks(self):
        for key, count in ((65,512), (87,256), (98,512), (2,1024)):
            src = f'''namespace Levine.ChartWalshPrice.SignedPivot6_{key}
noncomputable def addr51 : ℕ → ℕ := fun _ => 0
noncomputable def pay51_0 : ℕ := ((1 <<< 262144) - 1) ^^^ Payments.sparse 18 2 0x40000
noncomputable def pay51_1 : Payments.Tiny := [
  (0, [0])]
noncomputable def covered51 : ℕ := (pay51_0 ||| (Payments.tinyMask pay51_1))
theorem rest51 : Payments.test 6 scheme51 guard addr51 51 covered51 = true :=
  by kernel_check_true
end Levine.ChartWalshPrice.SignedPivot6_{key}
'''
            [(name, out)] = grouped_modules([('X', src)], key, count)
            ns = 'Payments.Segmented' if key == 65 else f'Payments.Segmented6_{key}'
            self.assertIn(f'Bundle.{ns}\n', out)
            self.assertIn(f'{ns}.finish 6 scheme51 guard addr51 51 covered51', out)
            self.assertIn('noncomputable def rest51_bits0 : ℕ := 0x2\n', out)
            self.assertNotIn('Payments.Segmented.visit' if key != 65 else 'Payments.Segmented6_65', out)
            with self.assertRaises(ValueError):
                list(grouped_modules([('X', src.replace('Payments.tinyMask pay51_1', '0'))], key, count))

    def test_pairs_cross_module(self):
        # The first module contains the scan. Only the following module
        # consumes it. Keep both predecessor imports and emit the support once.
        first = """import Inputs
namespace Levine.ChartWalshPrice.SignedPivot6_2
noncomputable def addr51 : ℕ → ℕ := fun j => readGuide #[0x100000002] (j % 2)
noncomputable def pay51_0 : ℕ := ((1 <<< 262144) - 1) ^^^ Payments.sparse 18 2 0x40000
noncomputable def covered51 : ℕ := pay51_0
theorem rest51 : Payments.test 6 scheme51 guard addr51 51 covered51 = true :=
  by kernel_check_true
end Levine.ChartWalshPrice.SignedPivot6_2
"""
        second = """import ProofA
namespace Levine.ChartWalshPrice.SignedPivot6_2
theorem resolved51 : Star.Resolved 6 2 (pool.extend plan 51) guard 51 :=
  Payments.resolved (rot:=rotation6) rotation6_ok patterns6 scheme51 (pool.extend plan 51)
    guard addr51 51 covered51_paid rest51
end Levine.ChartWalshPrice.SignedPivot6_2
"""
        stream = [('ProofA', first), ('ProofB', second)]
        [(a, x), (b, y)] = grouped_modules(stream, 2, 1024, pairs=True)
        self.assertTrue(x.startswith('import Inputs\nimport Levine.ChartWalshPairCover\n'))
        self.assertEqual(x.count('import Levine.ChartWalshPairCover'), 1)
        self.assertNotIn('Segmented', x)
        self.assertTrue(y.startswith('import ProofA\nnamespace '))
        self.assertIn('Payments.Pairs.resolved', y)
        self.assertEqual(x.count('Payments.Pairs.of_test '), 1)
        self.assertIn(f'0x{((1 << 18 | 1) << 50 | (2 << 18)):x}', x)
        with self.assertRaises(ValueError):
            list(grouped_modules(stream[:1], 2, 1024, pairs=True))

    def test_tail_boundary(self):
        src = 'theorem finished : Star.Tail P 0 :=\n'
        src += ''.join(f'  (Star.Tail.step (a:={i}) (by decide) h{i}\n' for i in range(67))
        src += '    Star.Tail.done' + ')' * 67 + '\nend N\n'
        out = split_tail(src)
        self.assertEqual(len(re.findall(r'^theorem finished', out, re.M)), 67)
        self.assertIn('finished1)\nend N\n', out)
        self.assertEqual(split_tail(out), out)


if __name__ == '__main__':
    main()
