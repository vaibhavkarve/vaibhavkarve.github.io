---
title: "Manhattan Traffic"
description: "How 50 patterns describe a year of Manhattan taxi traffic, show which seasons are orderly, and expose a hurricane."
toc-depth: 1
---

In this project, we analyze Manhattan taxi-traffic using a constrained
nonnegative matrix factorization algorithm that promotes sparsity and
allows us to decompose traffic into a linear combination of 50
distinct *traffic signatures*.

Original data files
:   [doi.org/10.13012/B2IDB-4900670~V1~](https://doi.org/10.13012/B2IDB-4900670_V1)

Paper in the Journal of Big Data Analytics in Transportation (2021)
:   [Seasonal Disorder in Urban Traffic Patterns: A Low Rank Analysis](https://link.springer.com/article/10.1007/s42421-021-00033-4)

The [congestion barcodes project](congestion_barcodes.md) was an offshoot of this work.

# The problem

Taxis with GPS record how busy a city's streets are, hour by hour. For New York in
2011 that is 8,760 hours of counts on 2,302 stretches of road, after leaving out roads
with too little data. No one can read a table that size. We wanted to know whether
there is a small number of patterns behind it, and what does not fit them.

# What we did

We split the table into two much smaller ones. The first holds 50 *signatures*, each
one a way that traffic rises and falls over the year. The second says how much of each
signature every road uses. Nothing in either table can be negative, so a road's
traffic is always a sum of patterns and never a cancellation of them.

We also pushed the second table to be sparse. In the end, each road is a mix of at
most eight signatures, which keeps the result readable.

```{=html}
<figure>
<svg viewBox="0 0 640 300" role="img" aria-labelledby="factor-title" class="diagram">
<title id="factor-title">A large grid of traffic by hour and road is approximately equal to a narrow grid of signatures by hour, times a short grid that says how much of each signature every road uses</title>
<rect x="30" y="44" width="160" height="224" class="frame" />
<rect x="31" y="45" width="14" height="14" rx="2" class="cell" fill-opacity="0.06" />
<rect x="63" y="45" width="14" height="14" rx="2" class="cell" fill-opacity="0.15" />
<rect x="79" y="45" width="14" height="14" rx="2" class="cell" fill-opacity="0.03" />
<rect x="111" y="45" width="14" height="14" rx="2" class="cell" fill-opacity="0.06" />
<rect x="127" y="45" width="14" height="14" rx="2" class="cell" fill-opacity="0.10" />
<rect x="143" y="45" width="14" height="14" rx="2" class="cell" fill-opacity="0.06" />
<rect x="175" y="45" width="14" height="14" rx="2" class="cell" fill-opacity="0.14" />
<rect x="31" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.26" />
<rect x="63" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="79" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.15" />
<rect x="111" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.29" />
<rect x="127" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.15" />
<rect x="143" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.09" />
<rect x="159" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.09" />
<rect x="175" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.20" />
<rect x="31" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.66" />
<rect x="63" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.56" />
<rect x="79" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.37" />
<rect x="111" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.73" />
<rect x="127" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.39" />
<rect x="143" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="159" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="175" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.50" />
<rect x="31" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="0.90" />
<rect x="63" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="0.94" />
<rect x="79" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="0.50" />
<rect x="111" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="1.00" />
<rect x="127" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="0.66" />
<rect x="143" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="0.38" />
<rect x="159" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="0.30" />
<rect x="175" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="0.84" />
<rect x="31" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.66" />
<rect x="63" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.94" />
<rect x="79" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.37" />
<rect x="111" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.73" />
<rect x="127" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.66" />
<rect x="143" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.38" />
<rect x="159" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="175" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.84" />
<rect x="31" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.26" />
<rect x="63" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.56" />
<rect x="79" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.16" />
<rect x="95" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.04" />
<rect x="111" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.29" />
<rect x="127" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.39" />
<rect x="143" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.24" />
<rect x="159" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.09" />
<rect x="175" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.50" />
<rect x="31" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.06" />
<rect x="47" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.12" />
<rect x="63" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="79" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.09" />
<rect x="95" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.16" />
<rect x="111" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.06" />
<rect x="127" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.15" />
<rect x="143" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.18" />
<rect x="175" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.20" />
<rect x="47" y="157" width="14" height="14" rx="2" class="cell" fill-opacity="0.35" />
<rect x="63" y="157" width="14" height="14" rx="2" class="cell" fill-opacity="0.15" />
<rect x="79" y="157" width="14" height="14" rx="2" class="cell" fill-opacity="0.18" />
<rect x="95" y="157" width="14" height="14" rx="2" class="cell" fill-opacity="0.44" />
<rect x="127" y="157" width="14" height="14" rx="2" class="cell" fill-opacity="0.10" />
<rect x="143" y="157" width="14" height="14" rx="2" class="cell" fill-opacity="0.32" />
<rect x="175" y="157" width="14" height="14" rx="2" class="cell" fill-opacity="0.14" />
<rect x="47" y="173" width="14" height="14" rx="2" class="cell" fill-opacity="0.65" />
<rect x="63" y="173" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="79" y="173" width="14" height="14" rx="2" class="cell" fill-opacity="0.33" />
<rect x="95" y="173" width="14" height="14" rx="2" class="cell" fill-opacity="0.81" />
<rect x="127" y="173" width="14" height="14" rx="2" class="cell" fill-opacity="0.15" />
<rect x="143" y="173" width="14" height="14" rx="2" class="cell" fill-opacity="0.58" />
<rect x="175" y="173" width="14" height="14" rx="2" class="cell" fill-opacity="0.20" />
<rect x="47" y="189" width="14" height="14" rx="2" class="cell" fill-opacity="0.80" />
<rect x="63" y="189" width="14" height="14" rx="2" class="cell" fill-opacity="0.56" />
<rect x="79" y="189" width="14" height="14" rx="2" class="cell" fill-opacity="0.40" />
<rect x="95" y="189" width="14" height="14" rx="2" class="cell" fill-opacity="1.00" />
<rect x="127" y="189" width="14" height="14" rx="2" class="cell" fill-opacity="0.39" />
<rect x="143" y="189" width="14" height="14" rx="2" class="cell" fill-opacity="0.82" />
<rect x="175" y="189" width="14" height="14" rx="2" class="cell" fill-opacity="0.50" />
<rect x="47" y="205" width="14" height="14" rx="2" class="cell" fill-opacity="0.65" />
<rect x="63" y="205" width="14" height="14" rx="2" class="cell" fill-opacity="0.94" />
<rect x="79" y="205" width="14" height="14" rx="2" class="cell" fill-opacity="0.33" />
<rect x="95" y="205" width="14" height="14" rx="2" class="cell" fill-opacity="0.81" />
<rect x="127" y="205" width="14" height="14" rx="2" class="cell" fill-opacity="0.66" />
<rect x="143" y="205" width="14" height="14" rx="2" class="cell" fill-opacity="0.86" />
<rect x="175" y="205" width="14" height="14" rx="2" class="cell" fill-opacity="0.84" />
<rect x="47" y="221" width="14" height="14" rx="2" class="cell" fill-opacity="0.35" />
<rect x="63" y="221" width="14" height="14" rx="2" class="cell" fill-opacity="0.94" />
<rect x="79" y="221" width="14" height="14" rx="2" class="cell" fill-opacity="0.18" />
<rect x="95" y="221" width="14" height="14" rx="2" class="cell" fill-opacity="0.44" />
<rect x="127" y="221" width="14" height="14" rx="2" class="cell" fill-opacity="0.66" />
<rect x="143" y="221" width="14" height="14" rx="2" class="cell" fill-opacity="0.64" />
<rect x="175" y="221" width="14" height="14" rx="2" class="cell" fill-opacity="0.84" />
<rect x="47" y="237" width="14" height="14" rx="2" class="cell" fill-opacity="0.12" />
<rect x="63" y="237" width="14" height="14" rx="2" class="cell" fill-opacity="0.56" />
<rect x="79" y="237" width="14" height="14" rx="2" class="cell" fill-opacity="0.06" />
<rect x="95" y="237" width="14" height="14" rx="2" class="cell" fill-opacity="0.16" />
<rect x="127" y="237" width="14" height="14" rx="2" class="cell" fill-opacity="0.39" />
<rect x="143" y="237" width="14" height="14" rx="2" class="cell" fill-opacity="0.32" />
<rect x="175" y="237" width="14" height="14" rx="2" class="cell" fill-opacity="0.50" />
<rect x="63" y="253" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="95" y="253" width="14" height="14" rx="2" class="cell" fill-opacity="0.04" />
<rect x="127" y="253" width="14" height="14" rx="2" class="cell" fill-opacity="0.15" />
<rect x="143" y="253" width="14" height="14" rx="2" class="cell" fill-opacity="0.11" />
<rect x="175" y="253" width="14" height="14" rx="2" class="cell" fill-opacity="0.20" />
<text x="110" y="28" text-anchor="middle" class="label">Traffic</text>
<text x="110" y="290" text-anchor="middle">2,302 roads</text>
<text transform="translate(18 156) rotate(-90)" text-anchor="middle">8,760 hours</text>
<text x="228" y="162" text-anchor="middle" class="sign">≈</text>
<rect x="270" y="44" width="48" height="224" class="frame" />
<rect x="271" y="45" width="14" height="14" rx="2" class="cell" fill-opacity="0.06" />
<rect x="303" y="45" width="14" height="14" rx="2" class="cell" fill-opacity="0.15" />
<rect x="271" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.29" />
<rect x="303" y="61" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="271" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.73" />
<rect x="303" y="77" width="14" height="14" rx="2" class="cell" fill-opacity="0.56" />
<rect x="271" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="1.00" />
<rect x="303" y="93" width="14" height="14" rx="2" class="cell" fill-opacity="0.94" />
<rect x="271" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.73" />
<rect x="303" y="109" width="14" height="14" rx="2" class="cell" fill-opacity="0.94" />
<rect x="271" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.29" />
<rect x="287" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.04" />
<rect x="303" y="125" width="14" height="14" rx="2" class="cell" fill-opacity="0.56" />
<rect x="271" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.06" />
<rect x="287" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.16" />
<rect x="303" y="141" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="287" y="157" width="14" height="14" rx="2" class="cell" fill-opacity="0.44" />
<rect x="303" y="157" width="14" height="14" rx="2" class="cell" fill-opacity="0.15" />
<rect x="287" y="173" width="14" height="14" rx="2" class="cell" fill-opacity="0.81" />
<rect x="303" y="173" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<rect x="287" y="189" width="14" height="14" rx="2" class="cell" fill-opacity="1.00" />
<rect x="303" y="189" width="14" height="14" rx="2" class="cell" fill-opacity="0.56" />
<rect x="287" y="205" width="14" height="14" rx="2" class="cell" fill-opacity="0.81" />
<rect x="303" y="205" width="14" height="14" rx="2" class="cell" fill-opacity="0.94" />
<rect x="287" y="221" width="14" height="14" rx="2" class="cell" fill-opacity="0.44" />
<rect x="303" y="221" width="14" height="14" rx="2" class="cell" fill-opacity="0.94" />
<rect x="287" y="237" width="14" height="14" rx="2" class="cell" fill-opacity="0.16" />
<rect x="303" y="237" width="14" height="14" rx="2" class="cell" fill-opacity="0.56" />
<rect x="287" y="253" width="14" height="14" rx="2" class="cell" fill-opacity="0.04" />
<rect x="303" y="253" width="14" height="14" rx="2" class="cell" fill-opacity="0.22" />
<text x="294" y="28" text-anchor="middle" class="label">Signatures</text>
<text x="294" y="290" text-anchor="middle">50 patterns</text>
<text x="352" y="162" text-anchor="middle" class="sign">×</text>
<rect x="400" y="132" width="160" height="48" class="frame" />
<rect x="401" y="133" width="14" height="14" rx="2" class="cell" fill-opacity="0.90" />
<rect x="449" y="133" width="14" height="14" rx="2" class="cell" fill-opacity="0.50" />
<rect x="481" y="133" width="14" height="14" rx="2" class="cell" fill-opacity="1.00" />
<rect x="529" y="133" width="14" height="14" rx="2" class="cell" fill-opacity="0.30" />
<rect x="417" y="149" width="14" height="14" rx="2" class="cell" fill-opacity="0.80" />
<rect x="449" y="149" width="14" height="14" rx="2" class="cell" fill-opacity="0.40" />
<rect x="465" y="149" width="14" height="14" rx="2" class="cell" fill-opacity="1.00" />
<rect x="513" y="149" width="14" height="14" rx="2" class="cell" fill-opacity="0.60" />
<rect x="433" y="165" width="14" height="14" rx="2" class="cell" fill-opacity="1.00" />
<rect x="497" y="165" width="14" height="14" rx="2" class="cell" fill-opacity="0.70" />
<rect x="513" y="165" width="14" height="14" rx="2" class="cell" fill-opacity="0.40" />
<rect x="545" y="165" width="14" height="14" rx="2" class="cell" fill-opacity="0.90" />
<text x="480" y="116" text-anchor="middle" class="label">Mix for each road</text>
<text x="480" y="204" text-anchor="middle">2,302 roads</text>
</svg>
<figcaption>The idea, drawn with made-up numbers. Stronger color means a larger value.</figcaption>
</figure>
```

# What we found

- **Traffic repeats every week.** The signatures have a period of roughly seven days,
  though the method was never told what a week is.
- **Breaks in the pattern are real events.** One signature nearly drops to zero on
  August 27, 2011, when Hurricane Irene approached the city. Christmas Day traffic was
  about half its usual level.
- **Some seasons are more orderly.** The same number of signatures describes spring and
  winter traffic better than the yearly average, and summer and fall traffic worse.

# Why it matters

The method turns a year of raw counts into something a city planner can look at. It
gives a baseline for a normal week, so it can point out the days that were not normal.
It uses no facts about New York, so it could be tried on other cities too.

# Collaborators

- Richard Sowers
- Daniel B.  Work
- Derrek Yager
- Marzieh Abolhelm
