## Aims

1. Preserve all history for legal and technical purposes.
2. Move primary repo from DamonHD to opentrv.
3. Separate bulky docs (esp presentations) from code.
4. Optional: create grown-up new repo for TRV2.0 CE-stampable product.

## People

Bruno and Damon

## Initial Plan

1. Rename the `DamonHD/OpenTRV` repository to `DamonHD/OpenTRV-Archive-20160813`
2. Copy `DamonHD/OpenTRV-Archive-20160813` to `opentrv/OpenTRV-Archive-20160813`
3. Copy folders in `opentrv/OpenTRV-Archive-20160813` to individual repositories in `opentrv` as per the mapping below
4. Update the `README` in `DamonHD/OpenTrv-Archive-20160813` to notify of the change and point users to `opentrv`

## Mapping

Archive folder | Target repository
---------------|------------------
opentrv/OpenTRV-Archive-20160813/docs | opentrv/OpenTRV-docs
opentrv/OpenTRV-Archive-20160813/javasrc + /java | opentrv/OpenTRV-javasrc
opentrv/OpenTRV-Archive-20160813/Arduino + /3rdParty + /certs + /util | opentrv/OpenTRV-Arduino-V0p2
opentrv/OpenTRV-Archive-20160813/PICAXE | opentrv/OpenTRV-PICAXE-V0p09
opentrv/OpenTRV-Archive-20160813/mechanics | opentrv/OpenTRV-mechanics
opentrv/OpenTRV-Archive-20160813/standards | opentrv/OpenTRV-standards
opentrv/OpenTRV-Archive-20160813/<everythingelse> | opentrv/OpenTRV-misc

All top-level dirs containing > 1MB files:

* 3rdParty (1 file)
* Arduino 
* certs
* docs
* java
* javasrc
* mechanics
* PICAXE
* util (1 file)

## Log

### Copy `DamonHD/OpenTRV-Archive-20160813` to `opentrv/OpenTRV-Archive-20160813`

- Created `opentrv/OpenTRV-Archive-20160813`
- Doing manual fork as per [the Atlassian documentation](http://blogs.atlassian.com/2013/07/git-upstreams-forks/):

```
git clone git@github.com:opentrv/OpenTRV-Archive-20160813.git
cd OpenTRV-Archive-20160813/
git remote add upstream git@github.com:DamonHD/OpenTRV-Archive-20160813.git
git fetch upstream
git checkout master
git merge upstream/master
git push origin
```

### Copy archive folder to individual repositories

Folders will be copied while preserving history according to [this Pulse blog post](http://gbayer.com/development/moving-files-from-one-git-repository-to-another-preserving-history/)

#### docs

```
git clone git@github.com:opentrv/docs.git
cp -r OpenTRV-Archive-20160813/ OpenTRV-Archive-20160813-docs
cd OpenTRV-Archive-20160813-docs/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter docs -- --all
mkdir docs
mv !(docs) docs
git add .
git commit -m "Filtered docs subdirectory"
cd ../docs
git remote add temp ../OpenTRV-Archive-20160813-docs/
git pull temp master
git remote rm temp
git push
```

#### javasrc

```
git clone git@github.com:opentrv/javasrc.git
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-javasrc
cd OpenTRV-Archive-20160813-javasrc/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter javasrc -- --all
mkdir javasrc
mv !(javasrc) javasrc
git add .
git status
git commit -m "Filtered javasrc subdirectory"
cd ../javasrc
git remote add temp ../OpenTRV-Archive-20160813-javasrc/
git pull temp master
git remote rm temp
cd ..
cp -rf OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-java
cd OpenTRV-Archive-20160813-java
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter java -- --all
mkdir java
mv !(java) java
git add .
git commit -m "Filtered java subdirectory"
cd ../javasrc
git remote add temp ../OpenTRV-Archive-20160813-java
git pull temp master
git remote rm temp
git push
```
