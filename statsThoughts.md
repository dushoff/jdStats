
I'm very opinionated and it's hard to find simple sources that I mostly agree with. Here are some basic principles, useful sources, and comments.

__Assume the null hypothesis is always false!__ If you don't falsify it, it means that you don't have enough data to falsify it. That is not good evidence that the effect is small: use confidence intervals to evaluate what you think about the effect. See [Dushoff, Kain and Bolker 2019](https://doi.org/10.1111/2041-210X.13159), which argues that “significance” is really about clarity, and usually means you can see the _direction_ of an effect clearly. It's short, and I obviously agree with it, but it's written for working scientists, so it assumes you already know the standard vocabulary it's arguing against. See also [Gelman and Stern 2006, “The difference between ‘significant’ and ‘not significant’ is not itself statistically significant”](https://sites.stat.columbia.edu/gelman/research/published/signif4.pdf).

__Avoid P values when possible:__ confidence intervals usually provide better information

__Use a simple frequentist approach for straightforward questions.__ This means that you should pick an error threshold (α=0.05 is the common one) and use methods that get a wrong answer that often or less.

* Bedrock frequentism means that under the _counterfactual hypothesis_ that the null is really true, you should conclude you haven't seen anything clear 1-α (typically 95%) of the time
* Practical frequentism means constructing _confidence intervals_ that contain the correct answer 1-α (95%) of the time

These criteria evaluate statistical methods that are based on assumptions about the data -- not reality.

__Keep a statistical journal.__ Before you look at your data, write down your question, the main model you plan to fit, and the comparisons you care about. Then record everything you look at and every decision you make: exclusions, variable definitions, scales, model terms, comparisons. Note which decisions you made after looking at the data, and which ones could change your conclusion. Changing your plan is fine, as long as you say so. The main point is to keep _yourself_ honest, and to keep track of which results are confirmatory and which are exploratory (both are valuable; the problem is mixing them up). It doesn't need to be tidy. For why this matters, see [Simmons, Nelson and Simonsohn 2011, “False-positive psychology”](https://doi.org/10.1177/0956797611417632), which used ordinary-looking analysis choices to “show” that listening to “When I'm Sixty-Four” made people younger; it's short and fun to read. [Gelman and Loken 2014, “The statistical crisis in science”](https://sites.stat.columbia.edu/gelman/research/published/ForkingPaths.pdf) (_American Scientist_) makes the subtler point that you can get into trouble even without deliberately fishing for results: decisions that _would have_ been different with different data (a “garden of forking paths”) cause problems too.

Your goal is to keep your error rate at level α in a way that you understand. If it's 5% per test and you do a whole bunch of tests, the probability of getting something wrong can get very high very quickly. This topic can also get quite deep: at what _level_ do we count when we're deciding our error rate?

__Most familiar tests are in the big linear model family__. See [Lindeløv, “Common statistical tests are linear models”](https://lindeloev.github.io/tests-as-linear/) -- this is an overview aimed at _teachers_, but still very readable. 

* Anova, ancova, regression and classic t-tests are just linear models. So are many classic non-parametric tests.
* When the response variable is not continuous, we use _generalized_ linear models (the common ones are logistic regression for true/false and Poisson regression for counts)
* We can accommodate different kinds of predictor variables pretty easily.
* Predictors where we think of the values as randomly sampled from a population are called “random effects”; models with both regular (“fixed”) and random effects are called “mixed-effect” models.

For a gentle walk from linear models to mixed models, try [Bodo Winter's two tutorials](https://arxiv.org/abs/1308.5499): very friendly, with toy examples in R. They lean too much on P values, though. [Michael Clark's _Mixed Models with R_](https://m-clark.github.io/mixed-models-with-R/) is a good, practical next step. [Ben Bolker's GLMM FAQ](https://bbolker.github.io/mixedmodels-misc/glmmFAQ.html) is the reference I trust for practical questions (How many levels do I need for a random effect? What does a singular fit mean?), but much of it is advanced; save it for when you have your own data.

Assumptions are never exactly true, so __don't test them with P values__: with small samples you'll rarely reject, and with large samples you'll often reject (just when the concerns are getting smaller). Instead, look for patterns in diagnostic plots (`plot()` on a model object, or `check_model()` from the `performance` package) and think about your options. Also ask whether a single point has a very large influence on your conclusions; try the analysis without it to see. For what the standard plots show and what problems look like, see the short [UVA StatLab guide to diagnostic plots](https://library.virginia.edu/data/articles/diagnostic-plots); the [`check_model()` vignette](https://easystats.github.io/performance/articles/check_model.html) does the same for its plots, and also recommends looking at plots rather than relying on formal tests. For a fuller discussion of which assumptions matter most (normality is last), see Chapter 11 (“Assumptions, diagnostics, and model evaluation”) of _Regression and Other Stories_ (below).

__Don't drop predictors because they don't look important.__ Removing terms because they aren't significant, or because an information criterion like AIC says so, makes your remaining P values and confidence intervals look more certain than they should. Decide what goes in the model based on your scientific question, ideally before you look at the data.

[Navarro, _Learning Statistics with R_](https://learningstatisticswithr.com) is a gentle, beginner-friendly book, and its chapter showing anova as regression is good. But it's more traditional than I am about hypothesis tests, and it recommends testing assumptions (e.g., for normality) with P values, which I think is a bad idea (see above).

More advanced things I like include: 

* [Gelman, Hill and Vehtari, _Regression and Other Stories_](https://avehtari.github.io/ROS-Examples/) is close to my thinking about estimation and assumptions, but I think more Bayesian than is ideal for beginners.
* [Harrell's _Regression Modeling Strategies_ notes](https://hbiostat.org/rmsc/).

_Disclaimer: written with assistance from Claude code_
