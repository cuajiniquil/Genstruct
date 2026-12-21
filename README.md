# Structural Genomics Project

This is the workflow we devised for Structural Genomics' annotation project

---
## Usage

### Setup

Make sure to run one of the options below at least once, as this will create the necessary directory structure to run the annotation pipeline and check/install its requirements. It will also set up the default files used for the analysis. 

First, to enable the setup:

```
chmod +x init.sh
```

Then, to install tools and set up:

```
./init.sh     
``` 

Or, to check tool requirements and set up:

```
./init.sh --no-install

```


### Annotation

This is the main annotation pipeline. 

```
./genstruct.sh
```

---

## Requirements
    - Artemis
    - Augustus
    - bash
    - BLAST+
    - bedtools
    - dotmatcher

---
## Directory Structure
#### TEdb
**This is where the databases used for TE annotation should be.**

#### Sequences
**This is where the files you want to analyze should be.

