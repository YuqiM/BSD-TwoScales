# When doubling looks like sixteen

Yuqi Meng · AI-assisted text, translation and synthetic voice. The proof outline follows the external OpenAI manuscript. See Essay.pdf for assumptions and references.

## 0:00 · Experiment

Double the input.

The reading grows almost sixteen times as large.

A fourth power does exactly that.

So, have we found a zero of order four?

Let’s move closer to zero and try again.

Watch the orange curve.

The ratio drops, all the way down towards four.

We slipped in a tiny multiple of the square.

Close enough to zero, the square wins.

The order was two all along.

Try a point yourself.

Put zero in for x, and seventeen in for y.

Both sides give 289.

There’s another count.

Reduce the equation modulo a prime and count the solutions.

Counts at different primes build a function called the L-function.

Each row tests whether a sum of coefficients is even.

Look at the second row.

The only one sits in column three.

That forces the third coefficient to be even.

Every coefficient is even.

We can halve the relation because this curve has no rational point of order two.

Repeat forever.

Only zero can survive.

The four points give four independent directions.

We call the total number of independent directions the rank.

Near the center, look for the first power with a nonzero coefficient.

Its exponent is the analytic rank.

The prediction is that these two ranks always agree.

For our example, the completed function is even.

Its expansion uses only even powers.

For our curve, three readings let us isolate the fourth power.

Multiply by five, minus eight, and three, then add.

The constant and the square cancel.

We can measure the fourth coefficient even if the square is still there.

So what rules out the square?

The four points are independent.

Here we use one direction of the proof by OpenAI.

The rank cannot exceed the order of vanishing.

The fourth coefficient is nonzero.

Our numerical bounds give the other direction for this curve.

Read the essay to see which checks are formal.

Together, those facts explain the sixteen.

## 2:51 · The Blind Spot

Now turn the experiment around. Can two different signals give exactly the same answer?

Take a pure fourth power, and then add a tiny square to make a second signal.

Our three readings come from equally spaced positions, one step, two steps, and three.

For the square, the weighted contributions are five, minus thirty two, and twenty seven.

They add to zero. The square disappears, whatever its size.

The fourth power survives. Divide by its scale, and both instruments read exactly one.

Even a perfect instrument can miss something that its design deliberately cancels.

So keep two questions separate. Is the fourth coefficient present? And does it come first?

## 3:47 · Measurement Error

Now imagine that each reading can be wrong by the same tiny absolute amount.

A positive error in the middle reading pushes the answer down. Let's reverse that error.

Push the other two readings up. Now all three errors pull in the same direction.

The absolute weights add up to sixteen. And the denominator contains the fourth power of the step.

Halving the step makes that worst case error sixteen times as large.

Yet a sixth power left over from the expansion contributes only a quarter as much.

This is the tradeoff. Move in to suppress higher powers, and you amplify noise.

In the lab you can move the step yourself. Try to find the quietest region.

## 4:43 · Frobenius

So where does arithmetic get the information that our instrument throws away? Start with a prime.

We found ten points at five, including the point at infinity. Six would have been the baseline.

Now imagine a larger field with twenty five elements. Raise each coordinate to the fifth power.

The points that stay put are exactly the ones already defined over the field of five elements.

Draw the graph of this operation against the diagonal. A meeting means a fixed point.

Repeat the operation twice. Now every point over the field of twenty five elements stays put.

For this curve there are twenty such points. The change from the baseline even switches sign.

The same counts appear in a second place. Let's find them inside the analytic function.

## 5:39 · Reading A Zero

If a function contains four copies of a factor, its logarithmic derivative remembers the four.

Divide the derivative by the function. Each copy contributes a simple fraction with the same denominator.

At the center, the coefficient of that fraction tells us the order of the zero.

Far to the right, the very same operation turns the product over primes into a sum.

At five, the first two contributions carry the numbers four and minus six, times the logarithm of five.

We cannot simply plug the central value into that series. Its convergence there is a separate question.

The manuscript uses a weighted average and controls the error as the range of primes grows.

Now we have a way to read the order. How can rational points constrain that average?

## 6:35 · Local Savings

A small example explains the idea of a saving. Take a straight line with two unknown coefficients.

Require its value to vanish at zero. That sets the constant to zero.

Require it to vanish at five as well. Over the rationals, only the zero function survives.

But reduce both conditions modulo five. Suddenly the second test just repeats the first.

The slope is free again. One constraint has been saved at this particular prime.

The proof works with spaces of sections, a geometric version of functions with prescribed behavior.

As we demand more vanishing, the spaces nest inside each other like a stack of smaller boxes.

Move the conditions using rational points, and compare how much those spaces overlap.

## 7:31 · Points To Zeros

There are two ways to account for the same change. Picture a ledger with rows and columns.

Each independent direction has a length measured by a quadratic function called the canonical height.

Choose perpendicular unit directions. The proof approximates them before taking a limit.

Reading across the ledger gives a lower bound of two units per independent direction.

Reading down gives an upper bound of one per direction, plus a correction from coincident conditions.

Four directions require at least eight units. So the correction must supply at least four, in the limit.

The difficult step is showing that the average correction approaches the analytic order.

That is how points force zeros. Now forget those points. Could the zeros bring them back?

## 8:27 · Zeros To Points

Start with two spaces of independent choices. Three choices in one and five in the other give fifteen pairs.

Now couple the two variables. The proof counts how much freedom is lost.

Here is a scaled example from the limiting formula. Take analytic order two and coupling strength one.

The loss is two times one squared. Thirteen units of freedom remain.

Why does a square matter? Because squared lengths can tell us angles.

Measure two vectors separately, and then measure their sum. Subtract the two individual squares.

What remains is twice their inner product. Zero means the two nonzero vectors are perpendicular.

By varying pairs of conditions, the authors recover a whole table of inner products.

## 9:23 · Recovering Points

There is a trap here. Each of these two matrices has rank one. Their average has rank two.

So a full rank average can be misleading. The proof also controls fluctuations using a second moment.

That supplies directions of translation. Turning each direction into a rational point takes another argument.

Tests at many primes would force a quantity called a slope past its upper bound unless a kernel appears.

The kernel singles out a point. Counting ideals then rules out coordinates of degree greater than one.

Finally, perpendicular directions make a nontrivial relation too costly. The recovered points are independent.

That completes the picture. Our experiment isolates a coefficient. Arithmetic tells us why it comes first.

When you see sixteen, ask which terms your instrument was designed to ignore.
