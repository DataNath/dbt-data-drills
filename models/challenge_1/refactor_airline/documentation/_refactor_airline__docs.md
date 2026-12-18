# Refactor Airline

{% docs refactor_airline__bookings %}
Contains booking records and associated flight information.
{% enddocs %}

{% docs refactor_airline__booking_id %}
A **unique** identifier for bookings. (PK for bookings tabel)
{% enddocs %}

{% docs refactor_airline__flight_ids %}
IDs given to flights. Can have multiple flight IDs for one booking ID.
{% enddocs %}

{% docs refactor_airline__frequent_flier_id %}
ID associated with customer if frequent flier. Duplicates for different booking IDs.
{% enddocs %}

{% docs refactor_airline__booking_price %}
Price for one booking.
{% enddocs %}

{% docs refactor_airline__customers %}
Refactor Airline's customers.
{% enddocs %}

{% docs refactor_airline__customer_id %}
Unique customer ID.
{% enddocs %}

{% docs refactor_airline__frequent_flier_id %}
ID associated with customer if frequent flier. Unique in the customers table.
{% enddocs %}

{% docs refactor_airline__customer_name %}
'Customer' appended to customer ID with an underscore delimiter. 'Customer_1'
{% enddocs %}

{% docs refactor_airline__flights %}
Individual flight information.
{% enddocs %}

{% docs refactor_airline__flight_id %}
Unique flight ID.
{% enddocs %}

{% docs refactor_airline__flight_date %}
Date of flight. Changed to MM/DD/YYYY format
{% enddocs %}

{% docs refactor_airline__loyalty_year %}
The year a frequent flier flew.
{% enddocs %}

{% docs refactor_airline__mileage %}
How much a flight traveled.
{% enddocs %}
