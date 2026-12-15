
#!/bin/bash

# Declare the Unit Ontology (UO) terms used for variant allele-frequency
# values and harmonized phenotype magnitude/unit values.
#
# UO ships as one file (ontologies/uo.owl) that encodes every SI-prefixed
# unit as an owl:equivalentClass intersection with obo:has_prefix, densely
# cross-linking almost every unit class to every other. A BOT module on the
# root class (obo:UO_0000000) pulls in the entire ontology (~530 classes);
# a STAR module on even two leaf terms pulls in ~340 unrelated classes.
# Nothing is extracted from UO via robot anymore — every UO term MVIKG uses
# is hand-declared instead in ../extracted/uo_unit_stub.ttl — see that file
# for the reasoning and the handful of triples actually needed. (Formerly
# QUDT served this role — see NOTES.md #20 for why UO replaced it.)

echo "Annotating..."
robot annotate \
  --input ../extracted/uo_unit_stub.ttl \
  --ontology-iri "http://purl.obolibrary.org/obo/uo.owl" \
  --annotation dc:title "Unit Ontology (UO) (Extracted)" \
  --annotation dc:description "Hand-declared subset of the Unit Ontology (UO) used for sequence-variant frequency units and harmonized phenotype magnitude/unit values" \
  --annotation dc:license "https://creativecommons.org/licenses/by/4.0/" \
  --output ../extracted/uo_star.owl


# Generate a report to see what we got.
echo "Creating a report..."
robot report \
  --input ../extracted/uo_star.owl \
  --output ../reports/uo-extraction-report.txt \
  --fail-on none

echo "Check ../reports/uo-extraction-report.txt for details"
