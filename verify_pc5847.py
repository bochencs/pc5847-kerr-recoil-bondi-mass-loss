#!/usr/bin/env python3
"""Exact component tests for the translation charge and radiation calculation.

Run with Python 3, using only the standard library. The tests use a basis
of arbitrary metric Hessians and polarization of quadratic forms. They do
not test the analytic estimates, null foliation, or stability theorem.
"""

from itertools import combinations, combinations_with_replacement, product

I = range(4)
D = (-1, 1, 1, 1)  # diagonal of the inverse flat metric
PAIRS = tuple(combinations_with_replacement(I, 2))


def require(ok, label):
    if not ok:
        raise ArithmeticError(label)


def eta(i, j):
    return D[i] if i == j else 0


def test_divergence():
    """All components of div U = 2 G' and the time-translation integrand."""
    for metric, derivs in product(PAIRS, repeat=2):

        def jet(a, b, i, j):
            return int(tuple(sorted((a, b))) == metric and
                       tuple(sorted((i, j))) == derivs)

        def dv(i, j):
            return sum(D[k] * (jet(k, j, i, k) - jet(k, k, i, j)) for k in I)

        def du(d, i, j, v):
            return (jet(j, v, d, i) - jet(i, v, d, j)
                    + eta(j, v) * dv(d, i) - eta(i, v) * dv(d, j))

        def dg(d, a, i, j):  # twice the differentiated linear connection
            return D[a] * (jet(a, j, d, i) + jet(a, i, d, j) - jet(i, j, d, a))

        ric = {(i, j): sum(dg(a, a, i, j) - dg(j, a, i, a) for a in I)
               for i, j in product(I, repeat=2)}
        trace = sum(D[i] * ric[i, i] for i in I)
        for i, j in product(I, repeat=2):
            div = sum(D[k] * du(k, i, k, j) for k in I)
            require(2 * div == 2 * ric[i, j] - eta(i, j) * trace,
                    ("divergence", metric, derivs, i, j))
        for i, d in product(range(1, 4), I):
            adm = sum(jet(i, j, d, j) - jet(j, j, d, i) for j in range(1, 4))
            require(du(d, 0, i, 0) == adm, ("spatial charge", i, d))
    print("PASS  linearized Einstein divergence and ADM integrand, 100 Hessian jets")


def wave(row):
    # k = dt - dx. The other two axes span the angular plane.
    # These are all transverse traceless profiles, including mixed terms.
    a, b, c, d, e = row
    return ((a, -a, b, c), (-a, a, -b, -c),
            (b, -b, d, e), (c, -c, e, -d))


def test_profile(values):
    h, news, accel = (wave(values[i:i+5]) for i in (0, 5, 10))
    k = (1, -1, 0, 0)

    def linear(t):
        return {(a, i, j): D[a] * (k[i] * t[a][j] + k[j] * t[a][i]
                                   - k[a] * t[i][j])
                for a, i, j in product(I, repeat=3)}

    # A and dA are twice the first connection coefficient and its derivative.
    # dB is twice the derivative of the second connection coefficient.
    A, dA = linear(news), linear(accel)
    dB = {(a, i, j): -D[a] * sum(news[a][l] * A[l, i, j] +
                                   h[a][l] * dA[l, i, j] for l in I)
          for a, i, j in product(I, repeat=3)}
    norm = sum(news[i][j] ** 2 for i, j in product((2, 3), repeat=2))
    cn_dot = norm + sum(h[i][j] * accel[i][j] for i, j in product((2, 3), repeat=2))
    ric = {}
    for i, j in product(I, repeat=2):
        lin = sum(k[a] * dA[a, i, j] - k[j] * dA[a, i, a] for a in I)
        require(lin == 0, ("linear wave Ricci", i, j))
        # Four times the second Ricci coefficient, computed before tracing.
        ric[i, j] = (
            2 * sum(k[a] * dB[a, i, j] - k[j] * dB[a, i, a] for a in I)
            + sum(A[a, a, l] * A[l, i, j] - A[a, j, l] * A[l, i, a]
                  for a, l in product(I, repeat=2)))
        require(ric[i, j] == k[i] * k[j] * (2 * cn_dot - norm),
                ("quadratic wave Ricci", values, i, j))
    require(sum(D[i] * ric[i, i] for i in I) == 0, "second trace")
    # For angular metric I + z C the first correction to its inverse
    # is -z C. Differentiate its log area term twice, retaining order z².
    def area_correction(t, s):
        return -sum(t[i][j] * s[j][i] for i, j in product((2, 3), repeat=2))

    area_dot = area_correction(h, accel) + area_correction(news, news)
    # In units of 1/(32 pi), vacuum reverses the sign of the radial
    # quadratic Einstein coefficient and the area correction enters twice.
    require(-ric[1, 0] + 2 * area_dot == -norm, "corrected flux")


def test_quadratic():
    # Every checked difference is homogeneous quadratic in 15 variables,
    # or linear for the first Ricci coefficient. Unit vectors determine all
    # diagonal entries, and pair sums then determine all mixed coefficients.
    count = 0
    for size in (1, 2):
        for support in combinations(range(15), size):
            test_profile(tuple(int(i in support) for i in range(15)))
            count += 1
    require(count == 120, "polarization count")
    print("PASS  quadratic Einstein tensor and shear correction, 120 polarization jets")


if __name__ == "__main__":
    test_divergence()
    test_quadratic()
