---
title: "A bet where the average player wins and most players lose"
description: "A coin flip that pays 5% on average still leaves three out of four players poorer. The reason is volatility drag."
date: 2026-12-23
number-sections: false
---

You start with \$1. Each round, you flip a fair coin. Heads multiplies your money by
1.5, and tails multiplies it by 0.6. You always bet everything you have. Would you
play 20 rounds?

The average looks good. A round multiplies your money by $(1.5 + 0.6) / 2 = 1.05$ on
average, a gain of 5%. After 20 rounds the average player has
$1.05^{20} \approx 2.65$ dollars.

But the *typical* player has 35 cents.

# Where the money goes

Only the number of wins matters, not their order. After $K$ wins in 20 rounds, you
have $1.5^K \cdot 0.6^{20-K}$ dollars. The median player wins 10 rounds and loses 10,
which leaves

$$1.5^{10} \cdot 0.6^{10} = 0.9^{10} \approx 0.35.$$

A win and a loss don't cancel out. Together they multiply your money by
$1.5 \times 0.6 = 0.9$, so each such pair costs you 10%. You need at least 12 wins to
come out ahead.

<!-- Drawn as SVG so that it follows the light and dark themes. -->

```{=html}
<svg viewBox="0 0 640 334" role="img" aria-labelledby="wealth-title" class="chart">
<title id="wealth-title">Chance of each number of wins in 20 rounds. Players with 11 wins or fewer, 75% of them, end with less than $1. Players with 12 or more, 25% of them, end with more.</title>
<line x1="54" x2="640" y1="280.0" y2="280.0" class="grid" /><text x="46" y="285.0" text-anchor="end">0%</text>
<line x1="54" x2="640" y1="225.0" y2="225.0" class="grid" /><text x="46" y="230.0" text-anchor="end">5%</text>
<line x1="54" x2="640" y1="170.0" y2="170.0" class="grid" /><text x="46" y="175.0" text-anchor="end">10%</text>
<line x1="54" x2="640" y1="115.0" y2="115.0" class="grid" /><text x="46" y="120.0" text-anchor="end">15%</text>
<line x1="54" x2="640" y1="60.0" y2="60.0" class="grid" /><text x="46" y="65.0" text-anchor="end">20%</text>
<path class="lose" d="M60.0 280v-0.0q0 -0.0 0.0 -0.0h21.6q0.0 0 0.0 0.0v0.0z"><title>0 wins: under 0.1% of players, ending with less than 1 cent</title></path>
<text x="70.8" y="300" text-anchor="middle">0</text>
<path class="lose" d="M87.6 280v-0.0q0 -0.0 0.0 -0.0h21.6q0.0 0 0.0 0.0v0.0z"><title>1 wins: under 0.1% of players, ending with less than 1 cent</title></path>
<path class="lose" d="M115.2 280v-0.0q0 -0.2 0.2 -0.2h21.2q0.2 0 0.2 0.2v0.0z"><title>2 wins: under 0.1% of players, ending with less than 1 cent</title></path>
<path class="lose" d="M142.9 280v-0.0q0 -1.2 1.2 -1.2h19.2q1.2 0 1.2 1.2v0.0z"><title>3 wins: 0.1% of players, ending with less than 1 cent</title></path>
<path class="lose" d="M170.5 280v-1.1q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v1.1z"><title>4 wins: 0.5% of players, ending with less than 1 cent</title></path>
<path class="lose" d="M198.1 280v-12.3q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v12.3z"><title>5 wins: 1.5% of players, ending with less than 1 cent</title></path>
<text x="208.9" y="300" text-anchor="middle">5</text>
<path class="lose" d="M225.7 280v-36.7q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v36.7z"><title>6 wins: 3.7% of players, ending with $0.01</title></path>
<path class="lose" d="M253.3 280v-77.3q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v77.3z"><title>7 wins: 7.4% of players, ending with $0.02</title></path>
<path class="lose" d="M281.0 280v-128.1q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v128.1z"><title>8 wins: 12.0% of players, ending with $0.06</title></path>
<path class="lose" d="M308.6 280v-172.2q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v172.2z"><title>9 wins: 16.0% of players, ending with $0.14</title></path>
<path class="lose" d="M336.2 280v-189.8q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v189.8z"><title>10 wins: 17.6% of players, ending with $0.35</title></path>
<text x="347.0" y="300" text-anchor="middle">10</text>
<path class="lose" d="M363.8 280v-172.2q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v172.2z"><title>11 wins: 16.0% of players, ending with $0.87</title></path>
<path class="gain" d="M391.4 280v-128.1q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v128.1z"><title>12 wins: 12.0% of players, ending with $2.18</title></path>
<path class="gain" d="M419.0 280v-77.3q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v77.3z"><title>13 wins: 7.4% of players, ending with $5.45</title></path>
<path class="gain" d="M446.7 280v-36.7q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v36.7z"><title>14 wins: 3.7% of players, ending with $13.62</title></path>
<path class="gain" d="M474.3 280v-12.3q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v12.3z"><title>15 wins: 1.5% of players, ending with $34.05</title></path>
<text x="485.1" y="300" text-anchor="middle">15</text>
<path class="gain" d="M501.9 280v-1.1q0 -4.0 4.0 -4.0h13.6q4.0 0 4.0 4.0v1.1z"><title>16 wins: 0.5% of players, ending with $85.13</title></path>
<path class="gain" d="M529.5 280v-0.0q0 -1.2 1.2 -1.2h19.2q1.2 0 1.2 1.2v0.0z"><title>17 wins: 0.1% of players, ending with $212.82</title></path>
<path class="gain" d="M557.1 280v-0.0q0 -0.2 0.2 -0.2h21.2q0.2 0 0.2 0.2v0.0z"><title>18 wins: under 0.1% of players, ending with $532.04</title></path>
<path class="gain" d="M584.8 280v-0.0q0 -0.0 0.0 -0.0h21.6q0.0 0 0.0 0.0v0.0z"><title>19 wins: under 0.1% of players, ending with $1,330.10</title></path>
<path class="gain" d="M612.4 280v-0.0q0 -0.0 0.0 -0.0h21.6q0.0 0 0.0 0.0v0.0z"><title>20 wins: under 0.1% of players, ending with $3,325.26</title></path>
<text x="623.2" y="300" text-anchor="middle">20</text>
<text x="350" y="328" text-anchor="middle">Rounds won, out of 20</text>
<line x1="388.4" x2="388.4" y1="14" y2="280" class="split" />
<text x="376" y="28" text-anchor="end" class="label">75% end with less than $1</text>
<text x="400" y="28" class="label">25% end with more</text>
</svg>
```

The chart shows how likely each number of wins is. About 75% of players finish with
less than they started with.

| Rounds won | Share of players | They end with |
|-----------:|-----------------:|--------------:|
|          8 |              12% |        \$0.06 |
|         10 |              18% |        \$0.35 |
|         12 |              12% |        \$2.18 |
|         14 |             3.7% |       \$13.62 |
|         16 |             0.5% |       \$85.13 |

So where does the average of \$2.65 come from? From a few very lucky players. Those
with 14 wins or more are 6% of all players, and on average they hold 66% of the money.

# The gap has a name

The average grows by 5% per round. The typical player's money changes by a factor of
$\sqrt{1.5 \times 0.6} \approx 0.949$ per round, a loss of 5.1%. The difference is
called *volatility drag*, and for small swings it is roughly $\sigma^2 / 2$, where
$\sigma$ is the standard deviation of the return. Here $\sigma = 0.45$, so the rule
predicts $0.05 - 0.45^2/2 \approx -0.051$. That is very close, even though these
swings are not small.

It applies to anything that compounds. Take two investments with the same average
return. The one that swings more leaves its typical holder with less.

# Bet less, end up with more

The trouble is not the coin but the size of the bet. Suppose you stake only a quarter
of your money each round. Heads now multiplies your money by 1.125, and tails by 0.9.
A win and a loss together give $1.125 \times 0.9 = 1.0125$, which is a gain. The
median player now ends with $1.0125^{10} \approx 1.13$ dollars instead of 0.35.

A quarter is in fact the best fraction for this coin. The rule that finds it is called
the [Kelly criterion](https://en.wikipedia.org/wiki/Kelly_criterion).

# Try it yourself

[![distribution-algebra: a calculator for random variables](../img/banners/distribution-algebra.png){.banner width=416}](https://vaibhavkarve.github.io/distribution-algebra/)

I wrote [distribution-algebra](https://vaibhavkarve.github.io/distribution-algebra/),
a Python package that lets you calculate with random variables as if they were
numbers. The whole game is two lines:

```python
from distribution_algebra import Binomial, seed

seed(0)

wins = Binomial(n=20, p=0.5)
wealth = 1.5**wins * 0.6 ** (20 - wins)

wealth.mean    # about 2.7
wealth.median  # 0.35
```

The package estimates this mean from random samples, so it lands near the exact 2.65
and changes a little with the seed.

The package's documentation has a page of
[puzzles and paradoxes](https://vaibhavkarve.github.io/distribution-algebra/puzzles-and-paradoxes/)
worked out the same way.
