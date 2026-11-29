const csv = require('csvtojson');
const fs = require('fs');

csv()
    .fromFile('input.csv')
    .then((jsonObj) => {
        const hosts = jsonObj.map((row) => {
            return {
                domain: 'sparks.codes',
                isLocalDomain: true,
                ...row
            };
        });

        let buffer = "";

        hosts.forEach(input => {
            const templateString = `resource "opnsense_dnsmasq_host" "${input.hostname.replace(/-/g, '_')}" {
                hostname           = "${input.hostname}"
                ip_addresses       = ["${input.ip_address}"]
                hardware_addresses = ["${input.hw_address}"]
                domain = "sparks.codes"
                is_local_domain = true
            }\n\n`;
            buffer += templateString;
        });

        fs.writeFileSync('output.tf', buffer);
    });
