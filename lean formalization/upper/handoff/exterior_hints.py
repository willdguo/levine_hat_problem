"""Additional exterior prices for four charts.

For a fixed cut space, assign nonnegative weights to the fifteen
characters with total weight one. Minimize the sum of the cut scores,
putting one upper bound per cut above each of the sixteen possible
character scores. Scaling a solution of this linear program gives the
integer proposals below. The checker recomputes the upper bounds and
verifies the price inequality for the actual lifts.
"""

EXTRA = {
    (4, 2089): [
        (34, 0, 0, 27, 4, 0, 0, 19, 0, 0, 0, 55, 22, 36, 0),
        (34, 4, 27, 0, 0, 0, 0, 0, 36, 0, 0, 55, 22, 0, 19),
    ],
    (4, 2090): [
        (30, 21, 0, 0, 0, 106, 72, 0, 0, 0, 0, 105, 0, 27, 0),
        (30, 21, 0, 106, 72, 0, 0, 0, 0, 0, 0, 27, 0, 105, 0),
        (30, 21, 0, 0, 0, 72, 106, 0, 0, 0, 0, 27, 0, 105, 0),
        (30, 21, 0, 72, 106, 0, 0, 0, 0, 0, 0, 105, 0, 27, 0),
    ],
    (4, 2195): [
        (0, 0, 2, 3, 5, 2, 0, 0, 0, 2, 0, 5, 3, 0, 2),
        (0, 3, 5, 0, 2, 2, 0, 0, 0, 5, 3, 2, 0, 0, 2),
    ],
    (4, 2722): [
        (12, 6, 6, 0, 0, 17, 17, 0, 6, 0, 0, 14, 14, 11, 11),
        (12, 17, 17, 0, 0, 6, 6, 0, 6, 11, 11, 14, 14, 0, 0),
    ],
}
