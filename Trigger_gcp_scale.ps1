# This command tells GCP to spin up 1 instance immediately
gcloud compute instance-groups managed resize instance-group-1 --size=1 --zone=us-central1-a