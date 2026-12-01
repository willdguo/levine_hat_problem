# Direct east-wing replay

The target signed score is \(t=62849999/100000000\). The test sets both the premise and the limit to this value. It uses the original rational duals and the conditional verifier at main-branch commit `51b697fce5d26401c8dc0ab347434a75cc94a484`.

| Coefficient interval | Archive | Number of rectangles | Status |
|---|---|---:|---|
| \([89/100,114/125]\) | `r29_signed_middle_wing.json.gz` | 182 | Passed all 182. Maximum \(88453414268015/140737488355328\) |
| \([173/200,89/100]\) | `r31_signed_upper_wing.json.gz` | 590 | Passed all 590. Maximum \(88453499478771/140737488355328\) |

The November 23 console reported a completed 182-rectangle replay with maximum \(88453414268015/140737488355328\). No corresponding on-disk cell receipts were recovered. The process handle for the previous 590-rectangle calculation has expired. The November 26 replay checks each archived rectangle independently, records its exact upper bound, and validates the closed cover. An existing receipt lets a restarted worker skip that rectangle.

Run the following commands from the repository, using `replay_wings.py` in this directory. `WORK` is a fresh temporary directory. The setup extracts the pinned experiment sources from Git, checks each tracked blob, and rebuilds the physical profiles. After setup completes, the two wing commands can run concurrently.

```
python3 replay_wings.py setup --work "$WORK"
python3 replay_wings.py middle --work "$WORK"
python3 replay_wings.py upper --work "$WORK"
```

`middle-verified.json` and `upper-verified.json` are generated only after the worker has confirmed that its receipts have exactly the archived keys and every rational upper bound meets the target.

Both original ranges passed a separate restart and cover check on November 26. The second target and its receipts are under `stronger/`.
