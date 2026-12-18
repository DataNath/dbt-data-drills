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

{% docs intermediate_customer_flights_table %}
Starts from each booked flight and attaches customer details, flight mileage, and the booking price used to calculate loyalty spend.
{% enddocs %}

{% docs loyalty_spend %}
Booking price assigned to the earliest flight date within a booking. Flights tied at that date each receive the booking price; other rows have no loyalty spend assigned.
{% enddocs %}

{% docs year_of_flight %}
Calendar year of the flight date.
{% enddocs %}

{% docs intermediate_agg_customer_flights_table %}
Annual totals for loyalty spend, flight count, and mileage, grouped by customer ID, frequent flyer ID, and flight year.
{% enddocs %}

{% docs marts_customer_loyalty_table %}
Annual loyalty tier and the spend, mileage, and flight totals used to determine it, at the customer ID, frequent flyer ID, and loyalty year grain.
{% enddocs %}

{% docs current_status %}
Loyalty tier for the year. A customer must meet all three minimums for a tier and receives the highest tier they qualify for.

| Tier | Minimum mileage | Minimum loyalty spend | Minimum flights |
| --- | ---: | ---: | ---: |
| Platinum | 10,000 | 5,000 | 5 |
| Gold | 5,000 | 3,000 | 3 |
| Silver | 1,000 | 1,000 | 1 |

Bronze is assigned when none of the tiers above qualify.
{% enddocs %}

{% docs total_loyalty_spend %}
Sum of loyalty spend for the customer and frequent flyer ID in the flight year.
{% enddocs %}

{% docs total_flights %}
Count of booked flight rows with a non-null flight ID for the customer and frequent flyer ID in the flight year.
{% enddocs %}

{% docs total_mileage %}
Sum of booked flight mileage for the customer and frequent flyer ID in the flight year.
{% enddocs %}