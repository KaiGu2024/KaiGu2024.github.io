# Panel inference

Choose an interval for the reported unit, group average, or event-study path. Count units, treated assignments, and usable pre- and post-treatment periods at the relevant horizon.

| Panel design | Inference method | Implementation |
|---|---|---|
| Many independent assignment clusters, including many treated clusters, and few periods | Cluster by assignment unit or bootstrap whole clusters. For group-time ATTs, use the estimator’s multiplier bootstrap. | [fixest](https://lrberge.github.io/fixest/reference/vcov_cluster.html), [sandwich](https://sandwich.r-forge.r-project.org/reference/vcovBS.html), [did](https://bcallaway11.github.io/did/reference/att_gt.html) |
| Few units, long series, stable and weakly dependent time-series contrast | HAC, time-block bootstrap, or time-block jackknife. Keep units together within each date. | [fixest](https://lrberge.github.io/fixest/reference/vcov_hac.html), [boot](https://stat.ethz.ch/R-manual/R-devel/library/boot/html/tsboot.html), [boodd](https://cran.r-project.org/web/packages/boodd/refman/boodd.html) |
| Many units and dates | Two-way clustering for dependence within unit or date. Driscoll–Kraay accommodates broader cross-unit dependence when date-level scores are weakly dependent over time. | [fixest](https://lrberge.github.io/fixest/reference/vcov_hac.html) |
| Few assignment clusters | Wild cluster bootstrap or CR2 with Satterthwaite degrees of freedom. Check treated-cluster count and leverage. | [fwildclusterboot](https://s3alfisc.github.io/fwildclusterboot/reference/boottest.html), [clubSandwich](https://jepusto.github.io/clubSandwich/reference/conf_int.html) |
| Few treated units, many comparable controls | Unit-level conformal inference with exchangeable prediction scores. Conley–Taber applies when control-group shocks represent treated-group shocks. | [fect development version](https://github.com/xuyiqing/fect/tree/081c4cc401e742ef22e4c5d19fef2a09ebfa03be), [Conley–Taber author code in Stata and MATLAB](https://users.ssc.wisc.edu/~taber2/DD/diffdiff.html) |
| Few treated units, long pre-treatment history | Time-based conformal inference with block permutations under stable, weakly dependent errors. | [scinference](https://github.com/kwuthrich/scinference) |
| Small panel with a known assignment mechanism | Test a sharp null using the eligible assignments and their probabilities. Invert the tests for a confidence set. | [ri2](https://search.r-project.org/CRAN/refmans/ri2/html/conduct_ri.html) |

Liu and Xu calibrate a unit’s effect at a given date against held-out controls. Compare pre-treatment prediction errors to assess exchangeability. Use full conformal inference for target-date DiD or synthetic control, Jackknife+ for full-path imputation with fixed tuning, and block Jackknife+ for an average across adopters with exchangeable blocks. Report the attainable coverage given the donor or block count. [Paper](https://arxiv.org/html/2611.19209v1) · [fect manual](https://yiqingxu.org/packages/fect/08-conformal)

**Example table note**

“Pointwise 95% confidence intervals use standard errors clustered by state (48 states, 21 treated).”
