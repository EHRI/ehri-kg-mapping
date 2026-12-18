cat shexmlOutputFm/*.ttl > fm.ttl
sed -i 's/@prefix.*//g' fm.ttl

sed -i "1i\@prefix rdfs:  <http://www.w3.org/2000/01/rdf-schema#> ." fm.ttl
sed -i "1i\@prefix ehri: <http://lod.ehri-project-test.eu/ontology#> ." fm.ttl
sed -i "1i\@prefix ehri_units: <http://lod.ehri-project-test.eu/units/> ." fm.ttl
sed -i "1i\@prefix ehri_cb: <http://lod.ehri-project-test.eu/vocabularies/ehri-fm/> ." fm.ttl
sed -i "1i\@prefix ehri_other_name: <http://lod.ehri-project-test.eu/otherNames/> ." fm.ttl
sed -i "1i\@prefix ehri_parallel_name: <http://lod.ehri-project-test.eu/parallelNames/> ." fm.ttl
sed -i "1i\@prefix ehri_dates: <http://lod.ehri-project-test.eu/dates/> ." fm.ttl
sed -i "1i\@prefix ehri_legal_status: <http://lod.ehri-project-test.eu/legalStatuses/> ." fm.ttl
sed -i "1i\@prefix ehri_mandate: <http://lod.ehri-project-test.eu/mandates/> ." fm.ttl
sed -i "1i\@prefix ehri_activity: <http://lod.ehri-project-test.eu/activities/> ." fm.ttl
sed -i "1i\@prefix ehri_fm: <http://lod.ehri-project-test.eu/vocabularies/ehri-fm/> ." fm.ttl
sed -i "1i\@prefix ehri_vocabularies: <http://lod.ehri-project-test.eu/vocabularies/> ." fm.ttl
sed -i "1i\@prefix rico: <https://www.ica.org/standards/RiC/ontology#> ." fm.ttl
sed -i "1i\@prefix loc: <http://id.loc.gov/datatypes/> ." fm.ttl
