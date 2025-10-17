# README

# # SSH Brute Force Detection Using Elastic Stack

# ## Overview

This project demonstrates setting up Filebeat, Elasticsearch, and Kibana to detect SSH brute force attacks by harvesting systemd journal logs.

## ## Prerequisites

·Linux VM

·Docker & Docker Compose (optional)

·Filebeat 8.19.5

·Elasticsearch and Kibana 8.x

## ## Filebeat Configuration

Filebeat is configured to read journald logs filtered by _SYSTEMD_UJNIT=ssh.service using:filebeat.inputs:

type: journald

id: ssh-journald

include_matches.match:

_SYSTEMD_UNIT=sshd.service

_SYSTEMD_UNIT=sshd-session@.service

enabled: true

output.elasticsearch:

hosts: ["localhost:9200"]

setup.kibana:

host: "localhost:5601"

<!-- README -->

## processors:

add_host_metadata:~

add_cloud_metadata: ~

## ## Setup Steps

1. Create a filebeat user and assign journald read permissions.

2. Place and enable the filebeat.yml config.

3. Restart Filebeat with systemd.

4. Generate failed SSH login attempts:

for i in {1..8}; do ssh fakeuser@localhost; done

5. Verify data in Elasticsearch indices starting with .ds-filebeat-.

6. In Kibana, create an index pattern filebeat-* with @timestamp.

7. Search in Discover:_SYSTEMD_UNIT:"ssh.service" and message: "Failed password"

8. Optionally configure alerts on threshold hits.

## ## Troubleshooting

·Permission issues reading journald: Add Filebeat user to systemd-journal group.

·Filebeat keystore permission fixes.

·Registry reset to reprocess older logs.

## ## License

**MIT**

<!-- README 2 -->

