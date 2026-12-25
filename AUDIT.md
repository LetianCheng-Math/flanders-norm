# What the proof covers

## Reading the 1953 statement

The question on [printed pages 112–113](https://msp.org/pjm/1953/3-1/pjm-v3-n1-p06-p.pdf#page=11) uses Definition 3. The relevant relation is one nonzero polynomial that vanishes at every point of the graph. There is no irreducibility condition and no requirement that the polynomial have a unique root above each input. [Definition 1 on page 108](https://msp.org/pjm/1953/3-1/pjm-v3-n1-p06-p.pdf#page=7) fixes the scalar exponent to the extension degree.

## What Lean checked

[Flanders.lean](Flanders.lean) defines the conjecture over pairs of fields in the first universe. A counterexample in that universe suffices to refute the statement for all fields. The proof uses the following facts.

1. The base field is the infinite field of rational numbers. The quadratic algebra with generator squared equal to two is a field since two is not a rational square. Its dimension is two.
2. Both identities hold for every input, including zero. The scalar exponent is the actual module dimension.
3. The relation is an actual multivariate polynomial. Substitution at output one and both input coordinates zero proves the polynomial is nonzero. Substitution along the graph gives zero.
4. The norm used for comparison is the determinant of multiplication. Mathlib's quadratic norm identity relates this to the explicit two-coordinate formula. A specific element separates the two functions.

The checked result is `Flanders.counterexample : ¬ Flanders.Conjecture`. The local check used Lean 4.35.0-rc2 and the cached mathlib revision in the Lake configuration. A second run imported the compiled module and printed the predicates and dependencies. The reported axioms were `propext`, `Classical.choice` and `Quot.sound`.

## Written classification

- **Fewest terms.** Minimize the number of distinct output exponents over the punctured graph. Cross multiplication eliminates an exponent as a polynomial identity, without evaluating a quotient at zeros.
- **Lowest terms.** Input multiplication by a nonzero field element is invertible and linear. Coprimality and preservation of degree force numerator and denominator separately to change by constants. Evaluating at the unit proves that both can be normalized.
- **Inseparability.** The adjugate argument gives divisibility by a power of the determinant norm. The needed factorization is [Flanders 1953, Theorem 2](https://msp.org/pjm/1953/3-1/pjm-v3-n1-p06-p.pdf) and [Flanders 1955, Theorem 2](https://msp.org/pjm/1955/5-4/pjm-v5-n4-p05-p.pdf). The norm can have repeated factors. Its degree and the scalar identity fix the exponent difference even in that case.
- **Graph ideal.** All cosets are dense because there are only finitely many, and multiplicative translation is linear. The distinct monic linear factors are prime, so divisibility by each gives divisibility by their product. This does not require their ideals to be comaximal. The product also vanishes at the origin.
- **Uniqueness criterion.** Taking a quotient of prime order is legitimate because every finite subgroup of a field's multiplicative group is cyclic. The reverse implication uses a linear functional on a vector space over a prime field.

Only the counterexample is machine-checked. An independent review of the classification would be useful, particularly for positive characteristic.
