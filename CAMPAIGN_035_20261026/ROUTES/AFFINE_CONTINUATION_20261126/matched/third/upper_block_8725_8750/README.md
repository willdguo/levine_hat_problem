# Delegated 58-leaf upper block

The upper-wing handoff assigns the closed rectangle \(8725/10000\le M\le8750/10000\), \(5/8\le p\le27/32\) at signed premise \(S>201/320\). All 58 original leaves are pinned in the delegated input. Forty-five were unresolved at handoff. The previously closed 13 are independently repriced from the upper-wing scan or its saved accepted dual. The remaining leaves use the unchanged shared oriented upper-wing system. Every fresh full-dual candidate is first priced at denominator \(2^{30}\), then rounded to \(2^{22}\) and checked again; the smaller-denominator witness is preferred whenever it still meets the target. Closed-box subdivisions, if any, stay inside the explicitly named original leaf.

From this directory, with the upper-wing shared model and verified native baseline installed, run

    python3 -B -u run.py search --work /private/tmp/levine-wings-20261126 --depth 3
    python3 -B -u run.py verify --work /private/tmp/levine-wings-20261126

The optional fast.py discovery wrapper keeps the same matrix/receipts and attempts nearby link and cross prices before a full simplex optimization. The original run was interrupted and reaped after leaf 404 to enable that acceleration. The active fresh search is fast.log. The exact checker and the standalone verification command are unchanged. No index outside the delegated block is searched or modified.

Final outcome: all 58 original indices passed fresh reconstruction, and the import selection uses standard \(2^{-22}\) prices on every leaf. Two exploratory finer-grid successes have independent full-LP alternatives on the ordinary grid. The single closed block has maximum recorded conditional upper \(88400713745509/140737488355328<201/320\). The complete import index is wings_import.json (SHA-256 5c06d52b4e807b2339f48a65402c986b5a93293ebd5775579f0e6b24804513a0).
