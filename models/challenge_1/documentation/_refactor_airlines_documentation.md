{% docs customers_table%}
Customers of refactor airlines
{% enddocs %}


{% docs customer_id%}
Unique customer id associated with each airlines customer
{% enddocs %}


{% docs frequent_flyer_id %}
Unique id associated with each airlines customer
{% enddocs %}

{% docs customer_name %}
Customer's name as recorded in the Refactor Airlines customer source.
{% enddocs %}


{% docs bookings_table %}
Contains all the flights booked by customers. Associated with a customer by 'frequent_flyer_id'
{% enddocs %}

{% docs booking_id %}
Unique id for each customer booking
{% enddocs %}

{% docs booking_price %}
Price charged for a flight (this is the same across all flights for a given customer frequent_flyer_id)
{% enddocs %}


{% docs flight_ids%}
Array of flight_ids for each frequent_flyer_id
{% enddocs %}

{% docs flights_table %}
All flights provided by the airlines
{% enddocs %}

{% docs flight_id %}
Unique id associated with each flight
{% enddocs %}

{% docs mileage %}
Mileage of the flight
{% enddocs %}

{% docs flight_date %}
Date of the flight
{% enddocs %}

{% docs intermediate_customer_flights_table%}
Intermediate table on the customer-flight grain. Contains information related to loyalty spend and flight mileage
{% enddocs %}

{% docs loyalty_spend %}
Price of the first flight 
{% enddocs %}

{% docs year_of_flight %}
 Year the flight occured (for each flight_id)
{% enddocs %}

{% docs intermediate_agg_customer_flights_table  %}
 Loyalty aggregations for each customer-frequent_flyer_id
{% enddocs %}

{% docs current_status %}
 Customer tiering based on total_mileage,total_loyalty_spend and total_flights. Tiers include:
|Tier|total_mileage|total_loyalty_spend|total_flights|
:----|:---|:--|:---|
|Platinum|>=10000|>=5000>=|5|
|Gold|>=5000|>=3000|>=3|
|Silver|>=1000|>=1000|>=1|
|Bronze|<1000|<1000|>=1|
{% enddocs %}

{% docs total_loyalty_spend %}
Sum of loyalty_spend for each customer
{% enddocs %}


{% docs total_flights %}
Total flights for each customer
{% enddocs %}


{% docs total_mileage %}
Total miles traveled for each customer
{% enddocs %}