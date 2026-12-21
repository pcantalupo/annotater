# Annotater example

A small, self-contained run: one query sequence searched against a BLAST database of three viruses. Set your `PATH` and `PERL5LIB` first (see Installation in the main README).

```
cd example
Reann.pl -file e7.fa -config config.txt -folder annotater
cut -f 1,4,5,7,8 annotater/ann.wTax.BE.report.txt
```

Expected output:

```
seqID	pid	coverage	accession	desc
e7	100.000	100	NC_001526.4	Human papillomavirus type 16, complete genome
```

To add taxonomy (virus type, family, species and genome) from NCBI, delete the previous results and run again with `-tax -remotetax`. This needs an internet connection.

```
rm -r annotater
Reann.pl -file e7.fa -config config.txt -folder annotater -tax -remotetax
cut -f 1,7,9-12 annotater/ann.wTax.BE.report.txt
```

Expected output:

```
seqID	accession	type	family	species	genome
e7	NC_001526.4	virus	Papillomaviridae	Human papillomavirus 16	dsDNA,circular,nonsegmented
```

## Files

- `e7.fa` - the query: the E7 gene from human papillomavirus 16 (HPV16)
- `config.txt` - the searches to run
- `db/viruses.fa` - the genomes in the database: HPV16 (NC_001526.4), SV40 (NC_001669.1) and phage phiX174 (NC_001422.1)
- `db/viruses.n*` - the BLAST database, built from `db/viruses.fa` with:

```
makeblastdb -in db/viruses.fa -dbtype nucl -parse_seqids -blastdb_version 4 -title "Annotater example viruses" -out db/viruses
```
