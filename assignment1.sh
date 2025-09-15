#!/bin/bash
set -e  


SECONDS=0
export PGPASSWORD="postgres"
DB_HOST="localhost"
DB_PORT="5432"
DB_NAME="postgres"
DB_USER="postgres"
CONTAINER="mypostgres"

echo "Step1"
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f ~/Desktop/DPS_assignment1/create_tables.sql

echo "Step 2: Load data"
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f ~/Desktop/DPS_assignment1/create_relations.sql


echo "Step3"
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME <<EOF
\timing on
\copy submissions FROM './submissions.csv' CSV HEADER;
\copy authors FROM './authors.csv' CSV HEADER;
\copy subreddits FROM './subreddits.csv' CSV HEADER;
\copy comments FROM './comments.csv' CSV HEADER;
EOF

echo "Step 4"
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f ~/Desktop/DPS_assignment1/queries.sql

# End timer
duration=$SECONDS

echo $duration
