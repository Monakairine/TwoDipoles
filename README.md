# Near-field spatial coherence of dipole sources

A numerical study of how the spatial coherence of light behaves close to a nanoscale source.
It shows how measurements in the near field can recover correlation lengths below the diffraction limit.

This is research from my PhD in Physics at the Federal University of Minas Gerais (UFMG), Brazil, written up as my qualification project in 2020.

**Tools:** Python (NumPy, SciPy, Matplotlib), Jupyter and Mathematica.

## Key result

![Field correlation length versus source correlation length at seven heights](docs/images/field-vs-source-correlation-length.png)

*Field correlation length σµ, the distance at which the cross-spectral density drops to 1/e, against the source correlation length δ. Both axes are in units of the wavelength λ. Each series is a plane at a height z above the source, from 0.02λ to 2λ.*

- For δ ≥ λ/2, every height gives the same curve.
- For δ < λ/2, measuring closer than λ/2 to the sample gives field correlation lengths below λ/2. That is beyond the diffraction limit.
- Measuring at several heights z then makes it possible to recover a source correlation length δ below λ/2 from σµ.

## The question

Every optical field fluctuates.
Coherence theory describes how those fluctuations are correlated between two points in space.

Excitations in a material, such as optical phonons, are correlated over tens of nanometres.
That is about ten times smaller than the wavelength of visible light.
A conventional microscope cannot resolve details below roughly λ/2, the diffraction limit that Abbe described in 1873.
Near-field optical microscopy (SNOM) gets around this limit by probing the field a few nanometres above the sample.

This project asks two things:

- How does the correlation length of the source, δ, show up in the correlations of the field above it?
- How close to the sample do we need to measure to read it?

## The model

The source is an infinite, flat sheet of dipoles at $z = 0$.
The dipoles have a Gaussian correlation of length $\delta$:

```math
\langle p_m^*(\mathbf{r}_1')\, p_n(\mathbf{r}_2') \rangle = \tilde p_m^* \tilde p_n \, \frac{e^{-|\mathbf{r}_1' - \mathbf{r}_2'|^2/\delta^2}}{\pi \delta^2}
```

The field comes from the dyadic Green's function.
The Weyl expansion writes the spherical wave as a sum of plane waves:

```math
\frac{e^{ik|\mathbf{r}-\mathbf{r}'|}}{|\mathbf{r}-\mathbf{r}'|} = \frac{ik}{2\pi}\iint_{-\infty}^{\infty} \frac{dp\,dq}{m}\, e^{ik[p(x-x') + q(y-y') + m|z-z'|]}
```

where

```math
m = \begin{cases} \sqrt{1-p^2-q^2} & p^2+q^2 \le 1 \\ i\sqrt{p^2+q^2-1} & p^2+q^2 > 1 \end{cases}
```

This splits the field into two parts:

- **Propagating waves** ($p^2 + q^2 \le 1$) reach the far field. Their contribution does not depend on the height $z$.
- **Evanescent waves** ($p^2 + q^2 > 1$) carry the fine detail of the source. Their contribution decays as $e^{-2kz\sqrt{p^2+q^2-1}}$, so they matter only close to the sample.

Coherence is measured with the cross-spectral density matrix, $`W_{ij}(\mathbf{r}_1,\mathbf{r}_2,\omega) = \langle E_i^*(\mathbf{r}_1,\omega)\, E_j(\mathbf{r}_2,\omega) \rangle`$, and the spectral degree of coherence:

```math
\eta(\mathbf{r}_1,\mathbf{r}_2,\omega) = \frac{\mathrm{Tr}\,\mathbf{W}(\mathbf{r}_1,\mathbf{r}_2,\omega)}{\sqrt{\mathrm{Tr}\,\mathbf{W}(\mathbf{r}_1,\mathbf{r}_1,\omega)}\,\sqrt{\mathrm{Tr}\,\mathbf{W}(\mathbf{r}_2,\mathbf{r}_2,\omega)}}
```

$|\eta| = 1$ means the field at the two points is fully coherent, and $|\eta| = 0$ means it is incoherent.
For dipoles along $z$, the trace of $\mathbf{W}$ reduces to one-dimensional integrals over the Bessel function $J_0$.
They have no closed form, so they are solved numerically with $\lambda = 500$ nm.

## Coherence against distance

![Normalized cross-spectral density versus distance for five source correlation lengths](docs/images/coherence-vs-distance.png)

*Normalized cross-spectral density of the field between two points at a distance ρ (horizontal axis, nm), in a plane at height z (legend, nm). Each panel is one source correlation length δ, from 10 nm to 500 nm. λ = 500 nm.*

- At ρ = 0 the two points coincide, and η = 1.
- As ρ grows, η oscillates and can turn negative. The field at the two points then oscillates out of phase.
- For a small δ, the curves depend strongly on z. At z = 10 nm and δ = 10 nm, the coherence drops within a few tens of nanometres.
- As δ grows, the curves move together. At δ = 250 nm they collapse into one.

## What is in this repository

The figures above come from the qualification text, which models a flat source of dipoles along z.
This repository holds the numerical work that followed, from November 2020 to January 2021.

| Path | What it does |
| --- | --- |
| `Calculo_numerico_v1.ipynb` | Computes the field components for a two-dipole configuration (separation d, θ = π/4), their Fourier transforms with a Gaussian filter of width δ, and the trace of **W** as a function of z |
| `Ler arquivos - Traco em funcao de z.ipynb` | Reads the saved results and plots the trace of **W** against z for several values of d and δ |
| `Dois dipolos v1.0.nb` to `v3.0.nb` | Mathematica derivations of the field components that the notebooks use |
| `Sobre TF/` | Notebooks that study the discrete Fourier transform (FFT) with simple examples |
| `2021-01-*/` | Saved results (`.txt`, `.dat`, `.npy`) and plots for each run |

The sibling repository [modelo_gaussiano_radial_axial](https://github.com/Monakairine/modelo_gaussiano_radial_axial) extends the model to infinite lattices of dipoles oriented radially and axially.

Notebooks, comments and file names are in Portuguese.
The code is kept as it was written in 2020 and 2021.
The notebooks run in Jupyter with NumPy, SciPy and Matplotlib, and the `.nb` files need Mathematica.

## References

- L. Novotny and B. Hecht, *Principles of Nano-Optics*, Cambridge University Press, 2012.
- E. Wolf, *Introduction to the Theory of Coherence and Polarization of Light*, Cambridge University Press, 2007.
- A. Apostol and A. Dogariu, "Spatial correlations in the near field of random media", *Physical Review Letters* 91, 093901, 2003.
- L. G. Cançado, R. Beams, A. Jorio and L. Novotny, "Theory of spatial coherence in near-field Raman scattering", *Physical Review X* 4, 031054, 2014.
