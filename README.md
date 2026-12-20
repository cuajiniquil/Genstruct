# Structural Genomics Project

This is the workflow we devised for Structural Genomics' annotation project

---
## Usage

### Setup

Make sure to run one of the options below at least one, as this will create the necessary directory structure to run gencstruct and check/install requirements.
```
chmod +x init.sh
```
To install tools and set up:
```
./init.sh     
``` 

To check tools and set up:
```
./init.sh --no-install
```


### Annotation

\>./genstruct.sh

---
## Requirements
    - Artemis
    - Augustus
    - bash
    - BLAST+
    - bedtools
    - dotmatcher
