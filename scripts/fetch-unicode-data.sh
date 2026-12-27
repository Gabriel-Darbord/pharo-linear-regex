#!/bin/sh
# Downloads the files of Unicode that this repository keeps, for one version
# of Unicode, into data/<version>/. Only a change of that version needs it.
#
#   scripts/fetch-unicode-data.sh 18.0.0
#
# Then write the tables again, in an image that has the group Generator:
#
#   (LinearRegexUnicodeGenerator on: 'data/18.0.0' asFileReference) generate
set -eu

version=${1:?"usage: $0 <Unicode version, such as 18.0.0>"}
cd "$(dirname "$0")/.."

mkdir -p "data/$version"
for file in \
	CaseFolding.txt \
	PropertyValueAliases.txt \
	Scripts.txt \
	extracted/DerivedGeneralCategory.txt
do
	curl --fail --silent --show-error --location \
		--output "data/$version/$(basename "$file")" \
		"https://www.unicode.org/Public/$version/ucd/$file"
done
curl --fail --silent --show-error --location \
	--output data/LICENSE.txt https://www.unicode.org/license.txt
