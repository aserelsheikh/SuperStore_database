# Design Document

By YOUR NAME HERE
Asser Elsheikh
Video overview: <[URL](https://youtu.be/UKVNZ843evw) HERE>

## Scope

In this section you should answer the following questions:

* What is the purpose of your database? to help the company that I work for and it's the reason to join this course as I am the analyst of teh company and my task is the stock control. so I designed this data base to fit my working style.
* Which people, places, things, etc. are you including in the scope of your database? Accountants and financial Analysts in big supermarkets can use this to store data for further analysis and integrating POS with customer data and stocks in the inventory.
* Which people, places, things, etc. are *outside* the scope of your database? may be we can change categories and this will be applicable for other POS systems like cars industries and pharmacies as it works on the basic idea which is again to control stocks and POS.

## Functional Requirements

In this section you should answer the following questions:

* What should a user be able to do with your database? stock control on the whole POS system and store the data of the organization for further use for example customer data for futher call if you want to share an offer with him or a discount
* What's beyond the scope of what a user should be able to do with your database? analyze them giving sharable insights to stakeholder with details required

## Representation

### Entities

In this section you should answer the following questions:

* Which entities will you choose to represent in your database?
   I will recommend any thing else than food if you want accuracy in the stock control because the humidity can reduce the weight of some vegetables and fruits and it's accepted logically but hard to determine while analysis in addition to if you work as a preparation company for food or even as a restaurant.
* What attributes will those entities have?
   average , sum and count I used many attributes in my design to manage my data base these entities will describe our company statues so that we must take care of the attributes as could.
* Why did you choose the types you did?
   it's a technical part to conserve some space in the storage for example I used int in ids , enumerate in categories, varchar for any text like name , address and phone number to just store the required length.
* Why did you choose the constraints you did?
   I used unique constraint to prevent redundancy in customers name and prevent it form being repetitve for good analysis and used NOT NULL to prevent NUll values in the key entries required by Accountant which will facilitates his role.

### Relationships

In this section you should include your entity relationship diagram and describe the relationships between the entities in your database.
![relations](my_final_project.JPG)

## Optimizations

In this section you should answer the following questions:

* Which optimizations (e.g., indexes, views) did you create? Why?
   I used both views and indexes
   first, Views
      I created a view for each category of stock to be easy for the accountant and stakeholder know "How much they spend for each category? " sothat they can stop purchasing the losing category
      I created another special view for the stakeholder's receipts because this might be interesting info for financial analyst
   second, Indexes
      I created indexes on all the ids and datetime columns making the search on them fast and optimized
## Limitations

In this section you should answer the following questions:

* What are the limitations of your design?
   may be poor security in this design i.e any user can access any table
* What might your database not be able to represent very well?
   the name of the cashier in this time interval that need to know which cashier is there in the given date and time

