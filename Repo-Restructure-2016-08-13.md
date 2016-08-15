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
opentrv/OpenTRV-Archive-20160813/docs | [opentrv/OpenTRV-docs](https://github.com/opentrv/OpenTRV-docs)
opentrv/OpenTRV-Archive-20160813/javasrc + /java | [opentrv/OpenTRV-java](https://github.com/opentrv/OpenTRV-Java)
opentrv/OpenTRV-Archive-20160813/Arduino + /3rdParty + /certs + /util | [opentrv/OpenTRV-Arduino-V0p2](https://github.com/opentrv/OpenTRV-Arduino-V0p2)
opentrv/OpenTRV-Archive-20160813/PICAXE | [opentrv/OpenTRV-PICAXE-V0p09](https://github.com/opentrv/OpenTRV-PICAXE-V0p09)
opentrv/OpenTRV-Archive-20160813/mechanics | [opentrv/OpenTRV-mechanics](https://github.com/opentrv/OpenTRV-mechanics)
opentrv/OpenTRV-Archive-20160813/standards | [opentrv/OpenTRV-standards](https://github.com/opentrv/OpenTRV-standards)
opentrv/OpenTRV-Archive-20160813/_everythingelse_ | [opentrv/OpenTRV-misc](https://github.com/opentrv/OpenTRV-misc)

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

#### OpenTRV-docs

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

#### OpenTRV-java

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

DHD note: BG copied in .project (etc) files, DHD had to edit project name therein to avoid checking out under the wrong name.  Eclipse still shows a red ! on the project so will need some more TLC.

#### OpenTRV-Arduino-V0p2

```
git clone git@github.com:opentrv/opentrv-OpenTRV-Arduino-V0p2.git
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-arduino
cd OpenTRV-Archive-20160813-arduino/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter Arduino -- --all
mkdir Arduino
mv !(Arduino) Arduino
git add .
git commit -m "Filtered Arduino subdirectory"
ls ..
cd ../opentrv-OpenTRV-Arduino-V0p2/
git remote add temp ../OpenTRV-Archive-20160813-arduino/
git pull temp master
git remote rm temp
cd ..
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-3rdparty
cd OpenTRV-Archive-20160813-3rdparty/
git remote rm upstrea
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter 3rdParty -- --all
mkdir 3rdParty
mv !(3rdParty) 3rdParty
git add .
git commit -m "Filtered 3rdParty subdirectory"
cd ../opentrv-OpenTRV-Arduino-V0p2/
git remote add temp ../OpenTRV-Archive-20160813-3rdparty/
git pull temp master
git remote rm temp
cd ..
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-certs
cd OpenTRV-Archive-20160813-certs/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter certs -- --all
mkdir certs
mv !(certs) certs
git add .
git commit -m "Filtered certs subdirectory"
cd ../opentrv-OpenTRV-Arduino-V0p2/
git remote add temp ../OpenTRV-Archive-20160813-certs/
git pull temp master
git remote rm temp
cd ..
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-util
cd OpenTRV-Archive-20160813-util
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter util -- --all
mkdir util
mv !(util) util
git add .
git commit -m "Filtered util subdirectory"
cd ../opentrv-OpenTRV-Arduino-V0p2/
git remote add temp ../OpenTRV-Archive-20160813-util/
git pull temp master
git remote tm temp
git remote rm temp
git push
```

#### OpenTRV-PICAXE-V0p09

```
git clone git@github.com:opentrv/OpenTRV-PICAXE-V0p09.git
cp OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-picaxe
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-picaxe
cd OpenTRV-Archive-20160813-picaxe/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory PICAXE -- --all
git filter-branch --subdirectory-filter PICAXE -- --all
mkdir PICAXE
mv !(PICAXE) PICAXE
git add .
git commit -m "Filtered PICAXE subdirectory"
cd ../OpenTRV-PICAXE-V0p09/
git remote add temp ../OpenTRV-Archive-20160813-picaxe/
git pull temp master
git remote rm temp
git push
```

#### OpenTRV-mechanics

```
git clone git@github.com:opentrv/OpenTRV-mechanics.git
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-mecanics
cd OpenTRV-Archive-20160813-mecanics/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter mechanics -- --all
mkdir mechanics
mv !(mechanics) mechanics
git add .
git commit -m "Filtered mecanics subdirectory"
cd ../OpenTRV-mechanics/
git remote add temp ../OpenTRV-Archive-20160813-mecanics/
git pull temp master
git remote rm temp
git push
```

#### OpenTRV-standards

```
git clone git@github.com:opentrv/OpenTRV-standards.git
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-standards
cd OpenTRV-Archive-20160813-standards/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter standards -- --all
mkdir standards
mv !(standards) standards
git add .
git commit -m "Filtered standards subdirectory"
cd ../OpenTRV-standards/
git remote add temp ../OpenTRV-Archive-20160813-standards/
git pull temp master
git remote rm temp
git push
```

#### OpenTRV-misc

```
git clone git@github.com:opentrv/OpenTRV-misc.git
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-3d
cd OpenTRV-Archive-20160813-3d
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter 3D -- --all
mkdir 3D
mv !(3D) 3D
git add .
git commit -m "Filtered 3D subdirectory"
cd ../OpenTRV-misc/
git remote add temp ../OpenTRV-Archive-20160813-3d
git pull temp master
git remote rm temp
cd ..
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-mqtt
cd OpenTRV-Archive-20160813-mqtt/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter MQTT -- --all
mkdir MQTT
mv !(MQTT) MQTT
git add .
git commit -m "Filtered MQTT subdirectory"
cd ../OpenTRV-misc/
git remote add temp ../OpenTRV-Archive-20160813-mqtt/
git pull temp master
git remote rm temp
cd ..
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-interop
cd OpenTRV-Archive-20160813-interop/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter interop -- --all
mkdir interop
mv !(interop) interop
git add .
git commit -m "Filtered interop subdirectory"
cd ../OpenTRV-misc/
git remote add temp ../OpenTRV-Archive-20160813-interop/
git pull temp master
git remote rm temp
cd ..
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-testout
cd OpenTRV-Archive-20160813-testout/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter testout -- --all
mkdir testout
mv !(testout) testout
git add .
git commit -m "Filtered testout subdirectory"
cd ../OpenTRV-misc/
git add temp ../OpenTRV-Archive-20160813-testout/
git remote add temp ../OpenTRV-Archive-20160813-testout/
git pull temp master
git remote rm temp
cd ..
cp -r OpenTRV-Archive-20160813 OpenTRV-Archive-20160813-testscripts
cd OpenTRV-Archive-20160813-testscripts/
git remote rm upstream
git remote rm origin
git filter-branch --subdirectory-filter testscripts -- --all
mkdir testscripts
mv !(testscripts) testscripts
git add .
git commit -m "Filtered testscripts subdirectory"
cd ../OpenTRV-misc/
git remote add temp ../OpenTRV-Archive-20160813-testscripts/
git pull temp master
git remote rm temp
git push
```

## README and LICENCEs

Top-level README.txt copied from archive to all new projects.

Top-level LICENSE file (Apache 2.0) copied from OTRadioLink to all new projects.

## TODO

Fix .project file for OpenTRV-Java.