#!/bin/bash

shexml_version="v0.7.1"

if [ ! -f shexml.jar ]; then
    echo "Downloading ShExML..."
    curl -L https://github.com/herminiogg/ShExML/releases/download/${shexml_version}/ShExML-${shexml_version}.jar -o shexml.jar
fi

echo "Creating working folders..."
sh createWorkingFolders.sh

set -e # Prevents the script to continue if one of the commands returns an error

echo "Downloading contents from the EHRI portal"
python downloader.py

echo "Converting countries..."
java -Dfile.encoding=UTF8 -jar shexml.jar -m Countries.shexml -o countries.ttl -id -nu

echo "Converting institutions..."
python createShExMLFilesForInstitutions.py institutions

echo "Converting holdings..."
python createShExMLFilesForHoldings.py holdings

echo "Converting terms..."
python createShExMLFilesForTerms.py terms

echo "Converting people..."
python createShExMLFilesForPeople.py people

echo "Converting corporate bodies..."
python createShExMLFilesForCb.py cb

echo "Converting families..."
python createShExMLFilesForCb.py fm

echo "Converting camps..."
python createShExMLFilesForCamps.py camps

echo "Converting ghettos..."
python createShExMLFilesForGhettos.py ghettos

echo "Converting ghettos..."
python createShExMLFilesForLinks.py links

echo "Mixing all the institutions in a single big Turtle file..."
sh createSingleInstitutionsFile.sh

echo "Mixing all the holdings in a single big Turtle file..."
sh createSingleHoldingsFile.sh

echo "Mixing all the terms in a single big Turtle file..."
sh createSingleTermsFile.sh

echo "Mixing all the people in a single big Turtle file..."
sh createSinglePeopleFile.sh

echo "Mixing all the corporate bodies in a single big Turtle file..."
sh createSingleCbFile.sh

echo "Mixing all the families bodies in a single big Turtle file..."
sh createSingleFmFile.sh

echo "Mixing all the camps in a single big Turtle file..."
sh createSingleCampsFile.sh

echo "Mixing all the ghettos in a single big Turtle file..."
sh createSingleGhettosFile.sh

echo "Mixing all the links in a single big Turtle file..."
sh createSingleLinksFile.sh

echo "Creating a single file with all the data..."
sh createSingleFileForDocker.sh
