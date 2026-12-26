---
ref: microrheometry
parent: research
lang: en
permalink: /research/microrheometry/
title: Measuring stresses and rheology inside embryos
description: >-
  Liquid droplets injected into developing tissues as in situ stress sensors,
  and ferrofluid droplets driven by a magnetic field to measure the stiffness,
  relaxation times and plasticity of embryonic tissues.
---

<a class="back-link" href="{{ '/research/' | relative_url }}">← {{ site.data.i18n[page.lang].back_to_research }}</a>

<h1>Measuring stresses and rheology inside embryos</h1>

<div class="prose">
  <p class="lead">Embryonic tissues shape themselves under forces that no external instrument can reach. The alternative is to place a deformable probe inside the tissue and read its shape: a liquid droplet is the simplest one, made spherical by its own tension and deformed by the stresses of the tissue around it.</p>
</div>

<section class="section">
  <h2 class="section-title">Droplets that functionalise themselves</h2>
  <div class="prose">
    <p class="status-label">{{ site.data.i18n[page.lang].published }}</p>
    <p>We designed oil droplets that coat themselves once injected. Each droplet carries an inverse emulsion whose inner droplets, as the emulsion destabilises, fuse with the surface and deliver binding molecules to it, or release their content locally. Tuning the surfactants makes the droplets soft enough to deform under tissue stresses while keeping this self-functionalisation. Calibrated in gels of known stiffness, they were tested in human brain organoids and in zebrafish embryos.</p>
    <p>A passive droplet has one limit: it cannot measure the stiffness of the tissue around it.</p>

    <div class="figure-grid" style="--cols: 1.25fr 1fr">
      <figure class="figure figure--light">
        {%- include picture.html name="droplet-schematic" widths="480,960" sizes="(max-width: 900px) 100vw, 450px" w=450 h=212 alt="Schematic in three steps: inner water droplets carrying binding molecules sit inside an oil droplet, fuse with its surface, and leave the molecules on it" -%}
        <figcaption>Self-functionalisation. The water droplets enclosed in the oil carry binding molecules (red); as they fuse with the surface, they leave the molecules on it. Nothing has to be added once the droplet is in the tissue.</figcaption>
      </figure>
      <figure class="figure">
        {%- include picture.html name="droplet-embryo" widths="400,800" sizes="(max-width: 900px) 100vw, 360px" w=360 h=323 alt="Confocal image of a zebrafish embryo: an oil droplet, in red, sits between the retina and the olfactory placode, whose boundaries appear in green" -%}
        <figcaption>A droplet in a zebrafish embryo, between the retina and the olfactory placode (OP). Red: water droplets enclosed in the oil. Green: basement membranes.</figcaption>
      </figure>
    </div>
    <p class="note">Adapted from Vasiljevic, Harmand <em>et al.</em>, <em>EPJ E</em> 2026 (CC BY 4.0).</p>
  </div>
</section>

<section class="section">
  <h2 class="section-title">Ferrofluid droplets: from sensor to rheometer</h2>
  <div class="prose">
    <p class="status-label">{{ site.data.i18n[page.lang].preprint }}</p>
    <p>A ferrofluid droplet can also be pulled by a magnetic field, which turns the sensor into a rheometer. The method exists but has spread little, because it requires dedicated equipment. With colleagues at the Laboratoire Jean Perrin and in Marie-Anne Breau's group, we designed a version any lab can reproduce: a 3D-printed module of motorised permanent magnets that sits on a standard microscope and comes off again, with droplets made from a commercial ferrofluid.</p>

    <figure class="figure figure--narrow">
      {%- include picture.html name="field-module" widths="560,1120" sizes="(max-width: 900px) 100vw, 560px" w=560 h=452 alt="3D view of the module on a microscope stage: a plate carrying two concentric rings of magnets under the objective, driven by two motors" -%}
      <figcaption>The module on a microscope stage. Two nested rings of permanent magnets (Halbach arrays), each turned by a motor: rotating them together sets the direction of the field, rotating them against each other sets its strength.</figcaption>
    </figure>

    <p>A single droplet gives four readings. Its shape at rest gives the residual stress; its response to the field gives the stiffness, the relaxation times and the plasticity of the tissue. Stiffness is the least certain of the four, because the droplet's own tension resists the field about as much as a soft tissue does.</p>
    <p>In the zebrafish embryo, the eye and the olfactory placode respond alike. At the boundary between them the loading reshapes the droplet durably, a lead my <a href="{{ '/research/heterogeneity/' | relative_url }}">research project</a> takes up. Further back, in the presomitic mesoderm, the tissue relaxes over two distinct times.</p>

    <figure class="figure figure--light">
      {%- include video.html name="ferrofluid-droplet" w=1280 h=720 label="Time-lapse of a ferrofluid droplet in a zebrafish embryo, stretched vertically by the magnetic field, relaxing, then stretched horizontally, next to a graph of its deformation" -%}
      <figcaption>A ferrofluid droplet in the presomitic mesoderm of a zebrafish embryo, one hour in twelve seconds. The field is applied vertically (blue), switched off, applied horizontally (red), then switched off again. Right: deformation of the droplet, negative when it is stretched vertically.</figcaption>
    </figure>
    <p class="note">Module and measurements: Harmand <em>et al.</em>, <em>bioRxiv</em> 2026 (CC BY 4.0).</p>
  </div>
</section>

<section class="section">
  <h2 class="section-title">{{ site.data.i18n[page.lang].collaborations }}</h2>
  <ul class="bullet-list">
    {%- for c in site.data.people.microrheometry %}
    <li><strong>{{ c.group[page.lang] }}:</strong> {{ c.people }}</li>
    {%- endfor %}
  </ul>
</section>

<section class="section">
  <h2 class="section-title">{{ site.data.i18n[page.lang].related_publications }}</h2>
  {%- assign related = site.data.publications.preprints | concat: site.data.publications.articles | where: "topic", "microrheometry" -%}
  {% include pub-list.html items=related show_images=true %}
</section>
