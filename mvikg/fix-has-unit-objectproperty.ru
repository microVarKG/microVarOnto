PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX biolink: <https://w3id.org/biolink/vocab/>

# biolink:has_unit comes out of the source biolink-model.owl.ttl mistyped as
# owl:DatatypeProperty, with rdfs:range obo:UO_0000000 — a class, not an XSD
# datatype. Both MVIKG templates use has_unit with an IRI object
# (sub:qty biolink:has_unit sub:unitTerm, where sub:unitTerm is a UO term
# IRI), which is only legal for an owl:ObjectProperty, and
# owl:ObjectProperty/owl:DatatypeProperty are OWL 2 DL disjoint, so leaving
# the DatatypeProperty declaration as-is is an inconsistency, not just an
# odd choice. Retype it; domain/range are left untouched.
DELETE {
  biolink:has_unit rdf:type owl:DatatypeProperty .
}
INSERT {
  biolink:has_unit rdf:type owl:ObjectProperty .
}
WHERE {
  biolink:has_unit rdf:type owl:DatatypeProperty .
}
