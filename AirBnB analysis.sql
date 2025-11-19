---*****High level view of table listings*****
SELECT TOP 1000 *
FROM AirBnB.dbo.listings

-- record counts
SELECT 
 COUNT(*) 'Count of rows'
FROM AirBnB.dbo.listings

--unique record counts
SELECT DISTINCT
	COUNT(*) 'Unique_number_of_rows'
FROM AirBnB.dbo.listings

--sanity check
SELECT DISTINCT 
	COUNT(ID)
FROM AirBnB.dbo.listings

---*****High level view of table reviews*****

SELECT TOP 10 *
FROM AirBnB.dbo.reviews

-- record counts
SELECT 
 COUNT(*) 'Count of rows'
FROM AirBnB.dbo.reviews

--unique record counts
SELECT DISTINCT
	COUNT(*) 'Unique_number_of_rows'
FROM AirBnB.dbo.reviews

--sanity check
SELECT DISTINCT 
	COUNT(ID)
FROM AirBnB.dbo.reviews


--*****DATA EXPLORATION*****

SELECT
	neighbourhood_cleansed 'ZIP_CODE'
	,COUNT(*) 'Number_of_Listings'
FROM AirBnB.dbo.listings
GROUP BY neighbourhood_cleansed
ORDER BY Number_of_Listings DESC


---Host acceptance rate when compared to tenure. Host names appear for X number of listings. Only select distinct. 

SELECT DISTINCT
	host_name,
	host_since,
	host_acceptance_rate,
	host_response_rate,
	host_response_time,
	host_url
FROM AirBnB.dbo.listings
ORDER BY host_since ASC

--number of listings per zone in Austin, TX

SELECT
	host_neighbourhood,
	COUNT(id) AS 'Number_Of_Listings'
FROM AirBnB.dbo.listings
GROUP BY host_neighbourhood
ORDER BY Number_Of_Listings DESC, host_neighbourhood

--AVG price per neighbourhood in Austin


--First convert price to type float. Remove dollar signs to allow conversion. Only need to run once. 

UPDATE AirBnB.dbo.listings
SET price = REPLACE(REPLACE(price, '$', ''), ',', '');

ALTER TABLE AirBnB.dbo.listings
ALTER COLUMN Price FLOAT;

SELECT
	host_neighbourhood,
	AVG(Price) 'Average Price'
FROM AirBnB.dbo.listings
GROUP BY host_neighbourhood
ORDER BY [Average Price] DESC


--Check average price for gateway district. 40K is very steep

SELECT
  listing_url,
  price
FROM AirBnB.dbo.listings
WHERE host_neighbourhood IN ('Gateway District')


-- I see a listing in Anaheim resort. Double check this is only for Austin
SELECT *
FROM AirBnB.dbo.listings
WHERE host_neighbourhood = 'South Lake Tahoe'

--consider removing neighborhood column and basing listings on zip codde
SELECT
  neighbourhood_cleansed,
  AVG(price)
FROM AirBnB.dbo.listings
GROUP BY neighbourhood_cleansed
ORDER BY AVG(price) DESC



-- wrtie a query summing number of nulls per column
SELECT
  SUM(CASE
      WHEN [id] IS NULL THEN 1
      ELSE 0
  END
    ) AS id_nulls,
  SUM(CASE
      WHEN [listing_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS listing_url_nulls,
  SUM(CASE
      WHEN [scrape_id] IS NULL THEN 1
      ELSE 0
  END
    ) AS scrape_id_nulls,
  SUM(CASE
      WHEN [last_scraped] IS NULL THEN 1
      ELSE 0
  END
    ) AS last_scraped_nulls,
  SUM(CASE
      WHEN [SOURCE] IS NULL THEN 1
      ELSE 0
  END
    ) AS source_nulls,
  SUM(CASE
      WHEN [name] IS NULL THEN 1
      ELSE 0
  END
    ) AS name_nulls,
  SUM(CASE
      WHEN [description] IS NULL THEN 1
      ELSE 0
  END
    ) AS description_nulls,
  SUM(CASE
      WHEN [neighborhood_overview] IS NULL THEN 1
      ELSE 0
  END
    ) AS neighborhood_overview_nulls,
  SUM(CASE
      WHEN [picture_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS picture_url_nulls,
  SUM(CASE
      WHEN [host_id] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_id_nulls,
  SUM(CASE
      WHEN [host_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_url_nulls,
  SUM(CASE
      WHEN [host_name] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_name_nulls,
  SUM(CASE
      WHEN [host_since] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_since_nulls,
  SUM(CASE
      WHEN [host_location] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_location_nulls,
  SUM(CASE
      WHEN [host_about] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_about_nulls,
  SUM(CASE
      WHEN [host_response_time] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_response_time_nulls,
  SUM(CASE
      WHEN [host_response_rate] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_response_rate_nulls,
  SUM(CASE
      WHEN [host_acceptance_rate] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_acceptance_rate_nulls,
  SUM(CASE
      WHEN [host_is_superhost] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_is_superhost_nulls,
  SUM(CASE
      WHEN [host_thumbnail_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_thumbnail_url_nulls,
  SUM(CASE
      WHEN [host_picture_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_picture_url_nulls,
  SUM(CASE
      WHEN [host_neighbourhood] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_neighbourhood_nulls,
  SUM(CASE
      WHEN [host_listings_count] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_listings_count_nulls,
  SUM(CASE
      WHEN [host_total_listings_count] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_total_listings_count_nulls,
  SUM(CASE
      WHEN [host_verifications] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_verifications_nulls,
  SUM(CASE
      WHEN [host_has_profile_pic] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_has_profile_pic_nulls,
  SUM(CASE
      WHEN [host_identity_verified] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_identity_verified_nulls,
  SUM(CASE
      WHEN [neighbourhood] IS NULL THEN 1
      ELSE 0
  END
    ) AS neighbourhood_nulls,
  SUM(CASE
      WHEN [neighbourhood_cleansed] IS NULL THEN 1
      ELSE 0
  END
    ) AS neighbourhood_cleansed_nulls,
  SUM(CASE
      WHEN [neighbourhood_group_cleansed] IS NULL THEN 1
      ELSE 0
  END
    ) AS neighbourhood_group_cleansed_nulls,
  SUM(CASE
      WHEN [latitude] IS NULL THEN 1
      ELSE 0
  END
    ) AS latitude_nulls,
  SUM(CASE
      WHEN [longitude] IS NULL THEN 1
      ELSE 0
  END
    ) AS longitude_nulls,
  SUM(CASE
      WHEN [property_type] IS NULL THEN 1
      ELSE 0
  END
    ) AS property_type_nulls,
  SUM(CASE
      WHEN [room_type] IS NULL THEN 1
      ELSE 0
  END
    ) AS room_type_nulls,
  SUM(CASE
      WHEN [accommodates] IS NULL THEN 1
      ELSE 0
  END
    ) AS accommodates_nulls,
  SUM(CASE
      WHEN [bathrooms] IS NULL THEN 1
      ELSE 0
  END
    ) AS bathrooms_nulls,
  SUM(CASE
      WHEN [bathrooms_text] IS NULL THEN 1
      ELSE 0
  END
    ) AS bathrooms_text_nulls,
  SUM(CASE
      WHEN [bedrooms] IS NULL THEN 1
      ELSE 0
  END
    ) AS bedrooms_nulls,
  SUM(CASE
      WHEN [beds] IS NULL THEN 1
      ELSE 0
  END
    ) AS beds_nulls,
  SUM(CASE
      WHEN [amenities] IS NULL THEN 1
      ELSE 0
  END
    ) AS amenities_nulls,
  SUM(CASE
      WHEN [price] IS NULL THEN 1
      ELSE 0
  END
    ) AS price_nulls,
  SUM(CASE
      WHEN [minimum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS minimum_nights_nulls,
  SUM(CASE
      WHEN [maximum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS maximum_nights_nulls,
  SUM(CASE
      WHEN [minimum_minimum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS minimum_minimum_nights_nulls,
  SUM(CASE
      WHEN [maximum_minimum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS maximum_minimum_nights_nulls,
  SUM(CASE
      WHEN [minimum_maximum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS minimum_maximum_nights_nulls,
  SUM(CASE
      WHEN [maximum_maximum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS maximum_maximum_nights_nulls,
  SUM(CASE
      WHEN [minimum_nights_avg_ntm] IS NULL THEN 1
      ELSE 0
  END
    ) AS minimum_nights_avg_ntm_nulls,
  SUM(CASE
      WHEN [maximum_nights_avg_ntm] IS NULL THEN 1
      ELSE 0
  END
    ) AS maximum_nights_avg_ntm_nulls,
  SUM(CASE
      WHEN [calendar_updated] IS NULL THEN 1
      ELSE 0
  END
    ) AS calendar_updated_nulls,
  SUM(CASE
      WHEN [has_availability] IS NULL THEN 1
      ELSE 0
  END
    ) AS has_availability_nulls,
  SUM(CASE
      WHEN [availability_30] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_30_nulls,
  SUM(CASE
      WHEN [availability_60] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_60_nulls,
  SUM(CASE
      WHEN [availability_90] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_90_nulls,
  SUM(CASE
      WHEN [availability_365] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_365_nulls,
  SUM(CASE
      WHEN [calendar_last_scraped] IS NULL THEN 1
      ELSE 0
  END
    ) AS calendar_last_scraped_nulls,
  SUM(CASE
      WHEN [number_of_reviews] IS NULL THEN 1
      ELSE 0
  END
    ) AS number_of_reviews_nulls,
  SUM(CASE
      WHEN [number_of_reviews_ltm] IS NULL THEN 1
      ELSE 0
  END
    ) AS number_of_reviews_ltm_nulls,
  SUM(CASE
      WHEN [number_of_reviews_l30d] IS NULL THEN 1
      ELSE 0
  END
    ) AS number_of_reviews_l30d_nulls,
  SUM(CASE
      WHEN [availability_eoy] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_eoy_nulls,
  SUM(CASE
      WHEN [number_of_reviews_ly] IS NULL THEN 1
      ELSE 0
  END
    ) AS number_of_reviews_ly_nulls,
  SUM(CASE
      WHEN [estimated_occupancy_l365d] IS NULL THEN 1
      ELSE 0
  END
    ) AS estimated_occupancy_l365d_nulls,
  SUM(CASE
      WHEN [estimated_revenue_l365d] IS NULL THEN 1
      ELSE 0
  END
    ) AS estimated_revenue_l365d_nulls,
  SUM(CASE
      WHEN [first_review] IS NULL THEN 1
      ELSE 0
  END
    ) AS first_review_nulls,
  SUM(CASE
      WHEN [last_review] IS NULL THEN 1
      ELSE 0
  END
    ) AS last_review_nulls,
  SUM(CASE
      WHEN [review_scores_rating] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_rating_nulls,
  SUM(CASE
      WHEN [review_scores_accuracy] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_accuracy_nulls,
  SUM(CASE
      WHEN [review_scores_cleanliness] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_cleanliness_nulls,
  SUM(CASE
      WHEN [review_scores_checkin] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_checkin_nulls,
  SUM(CASE
      WHEN [review_scores_communication] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_communication_nulls,
  SUM(CASE
      WHEN [review_scores_location] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_location_nulls,
  SUM(CASE
      WHEN [review_scores_value] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_value_nulls,
  SUM(CASE
      WHEN [license] IS NULL THEN 1
      ELSE 0
  END
    ) AS license_nulls,
  SUM(CASE
      WHEN [instant_bookable] IS NULL THEN 1
      ELSE 0
  END
    ) AS instant_bookable_nulls,
  SUM(CASE
      WHEN [calculated_host_listings_count] IS NULL THEN 1
      ELSE 0
  END
    ) AS calculated_host_listings_count_nulls,
  SUM(CASE
      WHEN [calculated_host_listings_count_entire_homes] IS NULL THEN 1
      ELSE 0
  END
    ) AS calculated_host_listings_count_entire_homes_nulls,
  SUM(CASE
      WHEN [calculated_host_listings_count_private_rooms] IS NULL THEN 1
      ELSE 0
  END
    ) AS calculated_host_listings_count_private_rooms_nulls,
  SUM(CASE
      WHEN [calculated_host_listings_count_shared_rooms] IS NULL THEN 1
      ELSE 0
  END
    ) AS calculated_host_listings_count_shared_rooms_nulls,
  SUM(CASE
      WHEN [reviews_per_month] IS NULL THEN 1
      ELSE 0
  END
    ) AS reviews_per_month_nulls
FROM
  [AirBnB].[dbo].[listings];

---COLUMNS I dropped
  --Neighborhood_group_cleansed all blank
  --calendar_updated all blank
  --license_nulls all blank


-- sum number of 0s per column. If 15,187 (total number of rows) we need to also remove.
SELECT
  SUM(CASE
      WHEN [id] IS NULL THEN 1
      ELSE 0
  END
    ) AS id_nulls,
  SUM(CASE
      WHEN [listing_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS listing_url_nulls,
  SUM(CASE
      WHEN [scrape_id] IS NULL THEN 1
      ELSE 0
  END
    ) AS scrape_id_nulls,
  SUM(CASE
      WHEN [last_scraped] IS NULL THEN 1
      ELSE 0
  END
    ) AS last_scraped_nulls,
  SUM(CASE
      WHEN [SOURCE] IS NULL THEN 1
      ELSE 0
  END
    ) AS source_nulls,
  SUM(CASE
      WHEN [name] IS NULL THEN 1
      ELSE 0
  END
    ) AS name_nulls,
  SUM(CASE
      WHEN [description] IS NULL THEN 1
      ELSE 0
  END
    ) AS description_nulls,
  SUM(CASE
      WHEN [neighborhood_overview] IS NULL THEN 1
      ELSE 0
  END
    ) AS neighborhood_overview_nulls,
  SUM(CASE
      WHEN [picture_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS picture_url_nulls,
  SUM(CASE
      WHEN [host_id] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_id_nulls,
  SUM(CASE
      WHEN [host_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_url_nulls,
  SUM(CASE
      WHEN [host_name] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_name_nulls,
  SUM(CASE
      WHEN [host_since] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_since_nulls,
  SUM(CASE
      WHEN [host_location] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_location_nulls,
  SUM(CASE
      WHEN [host_about] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_about_nulls,
  SUM(CASE
      WHEN [host_response_time] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_response_time_nulls,
  SUM(CASE
      WHEN [host_response_rate] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_response_rate_nulls,
  SUM(CASE
      WHEN [host_acceptance_rate] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_acceptance_rate_nulls,
  SUM(CASE
      WHEN [host_is_superhost] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_is_superhost_nulls,
  SUM(CASE
      WHEN [host_thumbnail_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_thumbnail_url_nulls,
  SUM(CASE
      WHEN [host_picture_url] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_picture_url_nulls,
  SUM(CASE
      WHEN [host_neighbourhood] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_neighbourhood_nulls,
  SUM(CASE
      WHEN [host_listings_count] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_listings_count_nulls,
  SUM(CASE
      WHEN [host_total_listings_count] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_total_listings_count_nulls,
  SUM(CASE
      WHEN [host_verifications] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_verifications_nulls,
  SUM(CASE
      WHEN [host_has_profile_pic] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_has_profile_pic_nulls,
  SUM(CASE
      WHEN [host_identity_verified] IS NULL THEN 1
      ELSE 0
  END
    ) AS host_identity_verified_nulls,
  SUM(CASE
      WHEN [neighbourhood] IS NULL THEN 1
      ELSE 0
  END
    ) AS neighbourhood_nulls,
  SUM(CASE
      WHEN [neighbourhood_cleansed] IS NULL THEN 1
      ELSE 0
  END
    ) AS neighbourhood_cleansed_nulls,
  SUM(CASE
      WHEN [latitude] IS NULL THEN 1
      ELSE 0
  END
    ) AS latitude_nulls,
  SUM(CASE
      WHEN [longitude] IS NULL THEN 1
      ELSE 0
  END
    ) AS longitude_nulls,
  SUM(CASE
      WHEN [property_type] IS NULL THEN 1
      ELSE 0
  END
    ) AS property_type_nulls,
  SUM(CASE
      WHEN [room_type] IS NULL THEN 1
      ELSE 0
  END
    ) AS room_type_nulls,
  SUM(CASE
      WHEN [accommodates] IS NULL THEN 1
      ELSE 0
  END
    ) AS accommodates_nulls,
  SUM(CASE
      WHEN [bathrooms] IS NULL THEN 1
      ELSE 0
  END
    ) AS bathrooms_nulls,
  SUM(CASE
      WHEN [bathrooms_text] IS NULL THEN 1
      ELSE 0
  END
    ) AS bathrooms_text_nulls,
  SUM(CASE
      WHEN [bedrooms] IS NULL THEN 1
      ELSE 0
  END
    ) AS bedrooms_nulls,
  SUM(CASE
      WHEN [beds] IS NULL THEN 1
      ELSE 0
  END
    ) AS beds_nulls,
  SUM(CASE
      WHEN [amenities] IS NULL THEN 1
      ELSE 0
  END
    ) AS amenities_nulls,
  SUM(CASE
      WHEN [price] IS NULL THEN 1
      ELSE 0
  END
    ) AS price_nulls,
  SUM(CASE
      WHEN [minimum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS minimum_nights_nulls,
  SUM(CASE
      WHEN [maximum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS maximum_nights_nulls,
  SUM(CASE
      WHEN [minimum_minimum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS minimum_minimum_nights_nulls,
  SUM(CASE
      WHEN [maximum_minimum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS maximum_minimum_nights_nulls,
  SUM(CASE
      WHEN [minimum_maximum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS minimum_maximum_nights_nulls,
  SUM(CASE
      WHEN [maximum_maximum_nights] IS NULL THEN 1
      ELSE 0
  END
    ) AS maximum_maximum_nights_nulls,
  SUM(CASE
      WHEN [minimum_nights_avg_ntm] IS NULL THEN 1
      ELSE 0
  END
    ) AS minimum_nights_avg_ntm_nulls,
  SUM(CASE
      WHEN [maximum_nights_avg_ntm] IS NULL THEN 1
      ELSE 0
  END
    ) AS maximum_nights_avg_ntm_nulls,
  SUM(CASE
      WHEN [has_availability] IS NULL THEN 1
      ELSE 0
  END
    ) AS has_availability_nulls,
  SUM(CASE
      WHEN [availability_30] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_30_nulls,
  SUM(CASE
      WHEN [availability_60] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_60_nulls,
  SUM(CASE
      WHEN [availability_90] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_90_nulls,
  SUM(CASE
      WHEN [availability_365] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_365_nulls,
  SUM(CASE
      WHEN [calendar_last_scraped] IS NULL THEN 1
      ELSE 0
  END
    ) AS calendar_last_scraped_nulls,
  SUM(CASE
      WHEN [number_of_reviews] IS NULL THEN 1
      ELSE 0
  END
    ) AS number_of_reviews_nulls,
  SUM(CASE
      WHEN [number_of_reviews_ltm] IS NULL THEN 1
      ELSE 0
  END
    ) AS number_of_reviews_ltm_nulls,
  SUM(CASE
      WHEN [number_of_reviews_l30d] IS NULL THEN 1
      ELSE 0
  END
    ) AS number_of_reviews_l30d_nulls,
  SUM(CASE
      WHEN [availability_eoy] IS NULL THEN 1
      ELSE 0
  END
    ) AS availability_eoy_nulls,
  SUM(CASE
      WHEN [number_of_reviews_ly] IS NULL THEN 1
      ELSE 0
  END
    ) AS number_of_reviews_ly_nulls,
  SUM(CASE
      WHEN [estimated_occupancy_l365d] IS NULL THEN 1
      ELSE 0
  END
    ) AS estimated_occupancy_l365d_nulls,
  SUM(CASE
      WHEN [estimated_revenue_l365d] IS NULL THEN 1
      ELSE 0
  END
    ) AS estimated_revenue_l365d_nulls,
  SUM(CASE
      WHEN [first_review] IS NULL THEN 1
      ELSE 0
  END
    ) AS first_review_nulls,
  SUM(CASE
      WHEN [last_review] IS NULL THEN 1
      ELSE 0
  END
    ) AS last_review_nulls,
  SUM(CASE
      WHEN [review_scores_rating] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_rating_nulls,
  SUM(CASE
      WHEN [review_scores_accuracy] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_accuracy_nulls,
  SUM(CASE
      WHEN [review_scores_cleanliness] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_cleanliness_nulls,
  SUM(CASE
      WHEN [review_scores_checkin] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_checkin_nulls,
  SUM(CASE
      WHEN [review_scores_communication] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_communication_nulls,
  SUM(CASE
      WHEN [review_scores_location] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_location_nulls,
  SUM(CASE
      WHEN [review_scores_value] IS NULL THEN 1
      ELSE 0
  END
    ) AS review_scores_value_nulls,
  SUM(CASE
      WHEN [instant_bookable] IS NULL THEN 1
      ELSE 0
  END
    ) AS instant_bookable_nulls,
  SUM(CASE
      WHEN [calculated_host_listings_count] IS NULL THEN 1
      ELSE 0
  END
    ) AS calculated_host_listings_count_nulls,
  SUM(CASE
      WHEN [calculated_host_listings_count_entire_homes] IS NULL THEN 1
      ELSE 0
  END
    ) AS calculated_host_listings_count_entire_homes_nulls,
  SUM(CASE
      WHEN [calculated_host_listings_count_private_rooms] IS NULL THEN 1
      ELSE 0
  END
    ) AS calculated_host_listings_count_private_rooms_nulls,
  SUM(CASE
      WHEN [calculated_host_listings_count_shared_rooms] IS NULL THEN 1
      ELSE 0
  END
    ) AS calculated_host_listings_count_shared_rooms_nulls,
  SUM(CASE
      WHEN [reviews_per_month] IS NULL THEN 1
      ELSE 0
  END
    ) AS reviews_per_month_nulls
FROM
  [dbo].[listings];


---COLUMNS TO REMOVE as we don't need/are inaccurate/noise
--ALTER TABLE AirBnB.dbo.listings
--DROP COLUMN Neighbourhood_group_cleansed;
--DROP COLUMN calendar_updated;
--DROP COLUMN license;


--Per documentation, calculated_host_listings_count represents number of listings per host in Austin. Rename for clarity.
--EXEC sp_rename 'dbo.listings.calculated_host_listings_count', 'calculated_host_austin_listings_count', 'COLUMN';

SELECT TOP 1000 *
FROM AirBnB.dbo.listings
--Consider removing scrape_id. 20250613040113 is the only unique value. last_scraped column more helpful
--Consider removing picture_url. Picture_url not of interest for analysis
--Consider removing host_thumbnail_url. Profile photo not of interest for analysis
--Consider removing host_total_listings_counts. If keeping one, keep the former. 
--Consider removing host_verifications,
--host_has_profile_pic,host_identity_verified. Not necessary.

--ALTER TABLE AirBnB.dbo.listings
--DROP COLUMN scrape_id;
--DROP COLUMN picture_url;
--DROP COLUMN host_thumbnail_url;
--DROP COLUMN host_total_listings_count;
--DROP COLUMN host_verifications;
--DROP COLUMN host_has_profile_pic;
--DROP COLUMN host_identity_verified

