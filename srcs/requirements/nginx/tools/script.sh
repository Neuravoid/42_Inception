#!/bin/sh

set -e


#config degisimleri copy ile degiscen 80 den 443  index.php ve domain_name 
openssl s_client -connect ualkan.42.fr:443 -tls1_1  
