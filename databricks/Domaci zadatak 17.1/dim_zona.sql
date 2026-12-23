SELECT location_id AS zona_key, zone, region
FROM {{ ref('refined_zone_dostave') }}
