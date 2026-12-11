# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Which Uniform Matrix Product States Have Expected Dimension?

## Original statement

    Classify the positive integer triples $(D,d,N)$ for which uniform matrix product states have expected dimension.
    
    Given $d$ matrices $M_0,\ldots,M_{d-1}$ in $\operatorname{Mat}_D(\mathbb C)$, the coordinate of the trace map indexed by $w=(i_1,\ldots,i_N)$ is
    $$T_{D,d,N}(M)_w=\operatorname{tr}(M_{i_1}\cdots M_{i_N}).$$
    Let $X_{D,d,N}$ be the Zariski closure of the image of this map. Let $\operatorname{Cyc}^N(\mathbb C^d)$ be the complex subspace of tensors fixed by cyclic rotation of the $N$ factors. The expected dimension is
    $$r=\min\!\left\{(d-1)D^2+1,\dim_{\mathbb C}\operatorname{Cyc}^N(\mathbb C^d)\right\}.$$
    Determine exactly when the Krull dimension of $X_{D,d,N}$ is $r$.
    
    For the Lean target, establish the following explicit arithmetic criterion. Compute $r$ using the cyclic dimension formula
    $\dim_{\mathbb C}\operatorname{Cyc}^N(\mathbb C^d)=\frac{1}{N}\sum_{k\mid N}\varphi(k)d^{N/k},$
    where $\varphi$ is Euler’s totient function. Put $m=dD^2$ and $L=r(N-1)$. Treat the $m$ matrix entries as independent indeterminates and form the Jacobian $J$ of the trace coordinates with respect to these entries. At each of the integer points $x\in\{0,1,\ldots,L\}^m$, sum the squares of the determinants of the $r\times r$ matrices obtained from all ordered choices of $r$ rows and $r$ columns of $J(x)$. Choices may repeat an index, in which case the determinant is zero. Add these sums over the grid. A triple attains the expected dimension exactly when the resulting integer is positive. The criterion uses all positive triples with a grid bound given directly by the parameters.

## Source or original work

    Adam Czapliński, Mateusz Michałek and Tim Seynnaeve, Uniform matrix product states from an algebraic geometer’s point of view, first arXiv version, 2019. Section Two, the paragraph immediately after Definition Two dot Twelve, beginning on printed page six.

## Definitions and assumptions

    Work over $\mathbb C$. The bond dimension $D$, physical dimension $d$ and number of sites $N$ are arbitrary positive integers. The matrix tuple is shared by all sites, and the trace of the ordered product gives each coordinate.
