---
ref: microrheometry
parent: research
lang: fr
permalink: /fr/recherche/microrheometrie/
title: Mesurer contraintes et rhéologie dans l'embryon
description: >-
  Des gouttes liquides injectées dans les tissus en développement comme
  senseurs de contrainte in situ, et des gouttes de ferrofluide pilotées par un
  champ magnétique pour mesurer rigidité, temps de relaxation et plasticité des
  tissus embryonnaires.
---
<!-- SYNC: research/microrheometry.md -->

<a class="back-link" href="{{ '/fr/recherche/' | relative_url }}">← {{ site.data.i18n[page.lang].back_to_research }}</a>

<h1>Mesurer contraintes et rhéologie dans l'embryon</h1>

<div class="prose">
  <p class="lead">Les tissus embryonnaires se façonnent sous des forces qu'aucun instrument extérieur n'atteint. L'alternative consiste à placer une sonde déformable dans le tissu et à lire sa forme : une goutte liquide est la plus simple, rendue sphérique par sa propre tension et déformée par les contraintes du tissu qui l'entoure.</p>
</div>

<section class="section">
  <h2 class="section-title">Des gouttes qui se fonctionnalisent seules</h2>
  <div class="prose">
    <p class="status-label">{{ site.data.i18n[page.lang].published }}</p>
    <p>Nous avons conçu des gouttes d'huile qui se recouvrent elles-mêmes une fois injectées. Chaque goutte contient une émulsion inverse dont les gouttelettes internes, à mesure que l'émulsion se déstabilise, fusionnent avec la surface et y déposent des molécules d'accroche, ou libèrent localement leur contenu. Le choix des tensioactifs rend les gouttes assez molles pour se déformer sous les contraintes du tissu, sans perdre cette auto-fonctionnalisation. Étalonnées dans des gels de rigidité connue, elles ont été testées dans des organoïdes cérébraux humains et dans l'embryon de poisson-zèbre.</p>
    <p>Une goutte passive a une limite : elle ne sait pas mesurer la rigidité du tissu qui l'entoure.</p>

    <div class="figure-grid" style="--cols: 1.25fr 1fr">
      <figure class="figure figure--light">
        {%- include picture.html name="droplet-schematic" widths="480,960" sizes="(max-width: 900px) 100vw, 450px" w=450 h=212 alt="Schéma en trois étapes : des gouttelettes d'eau portant des molécules d'accroche, enfermées dans une goutte d'huile, fusionnent avec sa surface et y laissent les molécules" -%}
        <figcaption>Auto-fonctionnalisation. Les gouttelettes d'eau enfermées dans l'huile portent des molécules d'accroche (en rouge) ; en fusionnant avec la surface, elles les y déposent. Il n'y a rien à ajouter une fois la goutte dans le tissu.</figcaption>
      </figure>
      <figure class="figure">
        {%- include picture.html name="droplet-embryo" widths="400,800" sizes="(max-width: 900px) 100vw, 360px" w=360 h=323 alt="Image confocale d'un embryon de poisson-zèbre : une goutte d'huile, en rouge, se trouve entre la rétine et la placode olfactive, dont les frontières apparaissent en vert" -%}
        <figcaption>Une goutte dans un embryon de poisson-zèbre, entre la rétine et la placode olfactive (OP). En rouge : les gouttelettes d'eau enfermées dans l'huile. En vert : les lames basales.</figcaption>
      </figure>
    </div>
    <p class="note">D'après Vasiljevic, Harmand <em>et al.</em>, <em>EPJ E</em> 2026 (CC BY 4.0).</p>
  </div>
</section>

<section class="section">
  <h2 class="section-title">Gouttes de ferrofluide : du senseur au rhéomètre</h2>
  <div class="prose">
    <p class="status-label">{{ site.data.i18n[page.lang].preprint }}</p>
    <p>Un champ magnétique peut en plus tirer sur une goutte de ferrofluide, ce qui transforme le senseur en rhéomètre. La méthode existe mais s'est peu diffusée, car elle demande un équipement dédié. Avec des collègues du Laboratoire Jean Perrin et de l'équipe de Marie-Anne Breau, nous en avons conçu une version que tout laboratoire peut reproduire : un module d'aimants permanents motorisés, imprimé en 3D, qui se pose sur un microscope standard et s'en retire, et des gouttes faites d'un ferrofluide commercial.</p>

    <figure class="figure figure--narrow">
      {%- include picture.html name="field-module" widths="560,1120" sizes="(max-width: 900px) 100vw, 560px" w=560 h=452 alt="Vue 3D du module sur la platine d'un microscope : une plaque portant deux anneaux d'aimants concentriques sous l'objectif, entraînés par deux moteurs" -%}
      <figcaption>Le module sur la platine d'un microscope. Deux anneaux d'aimants permanents emboîtés (réseaux de Halbach), chacun entraîné par un moteur : les tourner ensemble règle la direction du champ, les tourner en sens inverse règle son intensité.</figcaption>
    </figure>

    <p>Une même goutte donne quatre lectures. Sa forme au repos donne la contrainte résiduelle ; sa réponse au champ donne la rigidité, les temps de relaxation et la plasticité du tissu. La rigidité est la moins sûre des quatre, car la tension propre de la goutte résiste au champ à peu près autant qu'un tissu mou.</p>
    <p>Dans l'embryon de poisson-zèbre, l'œil et la placode olfactive répondent de la même manière. À la frontière entre les deux, la sollicitation déforme durablement la goutte : une piste que reprend mon <a href="{{ '/fr/recherche/heterogeneite/' | relative_url }}">projet de recherche</a>. Plus en arrière, dans le mésoderme présomitique, le tissu relaxe selon deux temps distincts.</p>

    <figure class="figure figure--light">
      {%- include video.html name="ferrofluid-droplet" w=1280 h=720 label="Vidéo accélérée d'une goutte de ferrofluide dans un embryon de poisson-zèbre, étirée verticalement par le champ magnétique, relâchée, puis étirée horizontalement, à côté du graphe de sa déformation" -%}
      <figcaption>Une goutte de ferrofluide dans le mésoderme présomitique d'un embryon de poisson-zèbre, une heure en douze secondes. Le champ est appliqué verticalement (bleu), coupé, appliqué horizontalement (rouge), puis coupé de nouveau. À droite : la déformation de la goutte, négative quand elle est étirée verticalement.</figcaption>
    </figure>
    <p class="note">Module et mesures : Harmand <em>et al.</em>, <em>bioRxiv</em> 2026 (CC BY 4.0).</p>
  </div>
</section>

<section class="section">
  <h2 class="section-title">{{ site.data.i18n[page.lang].collaborations }}</h2>
  <ul class="bullet-list">
    {%- for c in site.data.people.microrheometry %}
    <li><strong>{{ c.group[page.lang] }} :</strong> {{ c.people }}</li>
    {%- endfor %}
  </ul>
</section>

<section class="section">
  <h2 class="section-title">{{ site.data.i18n[page.lang].related_publications }}</h2>
  {%- assign related = site.data.publications.preprints | concat: site.data.publications.articles | where: "topic", "microrheometry" -%}
  {% include pub-list.html items=related show_images=true %}
</section>
