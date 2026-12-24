# Drops a spurious owl:ObjectProperty declaration for biolink:has_unit.
#
# biolink_bot.owl declares biolink:has_unit exactly once, as an
# owl:DatatypeProperty (domain biolink:QuantityValue, range obo:UO_0000000).
# The very next build step, `robot remove --select ontology`
# (scripts/build-mvikg.sh Step 1), round-trips the merged ontology through
# OWLAPI's RDF/XML parser/serializer to strip the owl:Ontology header. That
# round-trip is not semantically neutral for this property: OWLAPI's RDF
# parser guesses a property's type from the shape of its domain/range
# triples as it streams through, rather than solely from the explicit
# rdf:type triple. Because has_unit's domain/range point at classes (not an
# XSD datatype), the parser's heuristic fires and the serializer emits an
# *additional* owl:ObjectProperty declaration alongside the original
# owl:DatatypeProperty one — leaving two disjoint types asserted on the same
# IRI, an OWL 2 DL inconsistency. owl:ObjectProperty and owl:DatatypeProperty
# are disjoint, so the DatatypeProperty declaration (the one actually present
# in the source ontology) wins and the spurious ObjectProperty one is removed.
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX biolink: <https://w3id.org/biolink/vocab/>
DELETE DATA {
  biolink:has_unit rdf:type owl:ObjectProperty .
}
