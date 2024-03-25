# FEUP Ridesharing Development Report

Welcome to the documentation pages of the FEUP Ridesharing app!

You can find here details about the FEUP Ridesharing, from a high-level vision to low-level implementation decisions, a kind of Software Development Report, organized by type of activities: 

* [Business modeling](#Business-Modelling) 
  * [Product Vision](#Product-Vision)
  * [Features and Assumptions](#Features-and-Assumptions)
  * [Elevator Pitch](#Elevator-pitch)
* [Requirements](#Requirements)
  * [User stories](#User-stories)
  * [Domain model](#Domain-model)
* [Architecture and Design](#Architecture-And-Design)
  * [Logical architecture](#Logical-Architecture)
  * [Physical architecture](#Physical-Architecture)
  * [Vertical prototype](#Vertical-Prototype)
* [Project management](#Project-Management)

Contributions are expected to be made exclusively by the initial team, but we may open them to the community, after the course, in all areas and topics: requirements, technologies, development, experimentation, testing, etc.

Please contact us!

Thank you!

- *Alexandre Teixeira Chouzende* (up202207429@edu.fe.up.pt);
- *Hugo Barbosa* (up202205774@edu.fe.up.pt);
- *Carlos Ferreira Marta Carreira da Costa* (up202205908@edu.fe.up.pt);
- *Miguel Freitas de Oliveira* (up202208340@edu.fe.up.pt);
- *Rafael Filipe Barbosa da Costa* (up202205013@edu.fe.up.pt).



## Business Modelling

### Product Vision

For the students of FEUP, who need a ride to go home or to the university, the FEUP RideSharing app is a Taxi-like platform that allows students to share their travels with other coleagues, without having to spend any money.

Unlike other Taxi-like apps like Uber, our travels are completly free and help the environment, as there isn't much extra gas used when giving a ride, since both the driver and the passangers would be going in the same direction.


### Features and Assumptions

With this app, you can:
- **Offer** rides to other UP students that might be going the same way. 
- **Take** rides offered by other UP students.
- **Visualize** which rides are closest to you.
- **Check** the student page of the students offering rides.
- **Talk** to other users.

Our app makes use of the following **APIs**:
- **Google OAuth**
- **Google Maps**
- **Google Routes**
- **Googke Places**




### User Stories (ESTA PARTE NÃO VAI FICAR, AS USER STORIES TÊM DE IR PARA O PROJECT BOARD)


As a young student, I want to be able to hitch rides so that i can reduce my carbon footprint.

As a driver, i want to be able to provide rides so that i can help the environment.

As a user, i want to be able to see the student information of other users, so that i can know them better.
 
As a user, i want to have the rides to be sorted by 'going to FEUP' and 'comming from FEUP', so that i don't confuse them and I can choose the right one for me easily.

As a user I want to be able to see all rides currently being offered so that I can see if someone is going where I want to go.

As a user I want to be able to see how far the rides offered start so that I can choose the one closest to me.

As a user I want to be able to text everyone I could enjoy a ride to somewhere so that someone can see it and take me there if they're going in the same direction.

As a user I want to be able to have private chats with other users so that I can comunicate with them if needed.

As a user I want to search for people so that I can have a private chat with them.

As a user I want to cancel my place in the ride, so that I can let the driver know I am not going anymore.

As a user I want to see the entire ride in a map like interface so I can have a different vision to it.

As a driver I want to cancel the ride so that all my passangers know I am not taking them with me anymore.

As a user I want to see what is the ocupation and what is the model of the vehicle that will taking me so that I don't get in the wrong car.

### ACEPTANCE TESTS (TAMBÉM NÃO VAI FICAR)

Feature: Hitch a ride

As a student, 
I want to be able to hitch rides
so that i don't have to spend too much money on gas.


Scenario: Hitching a ride already available
Given that there is a ride available
and I am logged in
When I accept the ride
Then the other user will be notified



Feature: Check users student information

As a user,
I want to be able to see the student information of other users,
so that I can know them better.

Background:
Given I am logged in

Scenario: Checking the student information of the driver
Given I have accepted a ride
When I select the profile of the driver
Then I can see all his student information

Scenario: Checking the student information of the passenger as the driver
Given I have offered a ride
and another user accepted my ride
When I select the profile of that user
Then I can see all his student information

Scenario: Checking the student information of the other passengers as a passenger
Given I have accepted a ride
and other users have accepted the same ride
When I select the profiles of the other users
I can see all their student information



Feature: Providing rides

As a driver, 
i want to be able to provide rides so that 
I can help the environment.


Scenario: Creating a ride
Given I am logged in
When I create a new ride
Then all other users will be able so see the ride offered


Feature:Checking all available rides
As a user
I want to be able to see all rides currently being offered
so that I can see if someone is going where I want to go.

Scenario:Checking all available rides
Given I am logged in
When I select “See all offered rides”
Then I will be able to see a screen with all rides currently being offered


Feature:Sorting offered rides

As a user,
i want to have the rides to be sorted by 'going to FEUP' and 'coming from FEUP',
so that I don't confuse them and I can choose the right one for me easily.


Background:
Given there are rides being offered

Scenario: Sorting by ‘going to FEUP’
When I choose to sort by ‘going to FEUP’
Then only the rides that go to FEUP show on my screen

Scenario: Sorting by ‘coming from FEUP’
When I choose to sort by ‘coming from FEUP’
Then only the rides that start in FEUP show on my screen

Feature: Global chat

As a user,
I want to be able to text everyone I could enjoy a ride to somewhere
so that someone can see it and take me there if they're going in the same direction.


Scenario: Sending a message to the global chat.
Given that I am logged in
and I have selected the global chat
When I send a message
Then all other users will be notified and will be able to see the message


Feature: Check distance to the ride’s starting point
As a user
I want to be able to see how far the rides offered start
so that I can choose the one closest to me.

Scenario:Checking the distance to the ride’s starting point
Given I am logged in
and there is at least one ride being offered
When I select that ride
Then I can see how far it starts 
and how long it would take me to get there


Feature: Private chat
As a user
I want to be able to have private chats with other users
so that I can communicate with them if needed.

Background:
Given that I am logged in

Scenario: Starting a private chat with the driver as a passenger
Given that I have accepted a ride
When I select my drivers profile
Then I can send him private messages

Scenario: Starting a private chat with a passenger as a driver
Given that I am offering a ride
and another user accepted that ride
When I select that users profile
Then I can start a private chat with them



Feature: Cancel place in ride
As a user 
I want to cancel my place in the ride, 
so that I can let the driver know I am not going anymore.


Scenario: Canceling my place in a ride
Given that I am logged in
and I have previously accepted a ride
When I select that ride offer
Then I can cancel my place in it
and the driver will be notified




Feature: Cancel ride offer
As a driver
I want to cancel the ride 
so that all my passengers know I am not taking them with me anymore.


Scenario: Canceling ride offer
Given that I am logged in
and I have a currently active ride offer
When I select that ride offer
Then I can cancel that ride
and the ride will be removed
and the passengers will be notified.



Feature: Ride map
As a user 
I want to see the entire ride in a map like interface 
so that I can have a different vision to it.

Background:
Given that I am logged in

Scenario: Map of all rides
When I select the map
Then I should be able to see the starting place of all rides offered

Scenario: Map of one ride
When I select a specific ride
and select the map
Then I can see the path of that ride on the map



Feature: Ride vehicle information
As a user 
I want to see what is the occupation and what is the model of the vehicle that will take me so that I don’t get in the wrong car

Scenario: Checking the details of the car
Given that I am logged in
and I have accepted a ride
When I select that ride
Then I can see the details of the car and it’s occupation




# FALTA FAZER O RESTO



### Elevator Pitch
Draft a small text to help you quickly introduce and describe your product in a short time (lift travel time ~90 seconds) and a few words (~800 characters), a technique usually known as elevator pitch.

Take a look at the following links to learn some techniques:
* [Crafting an Elevator Pitch](https://www.mindtools.com/pages/article/elevator-pitch.htm)
* [The Best Elevator Pitch Examples, Templates, and Tactics - A Guide to Writing an Unforgettable Elevator Speech, by strategypeak.com](https://strategypeak.com/elevator-pitch-examples/)
* [Top 7 Killer Elevator Pitch Examples, by toggl.com](https://blog.toggl.com/elevator-pitch-examples/)


## Requirements

In this section, you should describe all kinds of requirements for your module: functional and non-functional requirements.

### User stories
> [!Caution] This section will *not* exist in your report, it is here only to explain how you should describe the requirements of the product as **user stories**.

The user stories should be created as GitHub items in the Project board. 

A user story is a description of desired functionality told from the perspective of the user or customer. A starting template for the description of a user story is *As a < user role >, I want < goal > so that < reason >.*

User stories should be created and described as items in your GitHub Project with the label "user story".

You should name the item with either the full text of the user story or a shorter name, up to you, and, in the "comments" field, add all relevant notes, the image(s) of the user interface mockup(s) (see below) and the acceptance test scenarios (see below), linking to its acceptance test in Gherkin, whenever available.

**INVEST in good user stories**. 
You may add more details after, but the shorter and complete, the better. In order to decide if the user story is good, please follow the [INVEST guidelines](https://xp123.com/articles/invest-in-good-stories-and-smart-tasks/).

**User interface mockups**.
After the user story text, you should add a draft of the corresponding user interfaces, a simple mockup or draft, if applicable.

**Acceptance tests**.
For each user story you should write also the acceptance tests (textually in [Gherkin](https://cucumber.io/docs/gherkin/reference/)), i.e., a description of scenarios (situations) that will help to confirm that the system satisfies the requirements addressed by the user story.

**Value and effort**.
At the end, it is good to add a rough indication of the value of the user story to the customers (e.g. [MoSCoW](https://en.wikipedia.org/wiki/MoSCoW_method) method) and the team should add an estimation of the effort to implement it, for example, using points in a kind-of-a Fibonnacci scale (1,2,3,5,8,13,20,40, no idea).

### Domain model

Every user can be either a driver or a passenger, meaning they can both enjoy or offer rides. The rides have information about the time and locations of the ride. The locations are associated with their decimal 
degree coordinates. Each user can chat with other users using either private or global chats.

 <p align="center" justify="center">
  <img src="./images/domainUML.png"/>
</p>


## Architecture and Design
The architecture of a software system encompasses the set of key decisions about its overall organization. 

A well written architecture document is brief but reduces the amount of time it takes new programmers to a project to understand the code to feel able to make modifications and enhancements.

To document the architecture requires describing the decomposition of the system in their parts (high-level components) and the key behaviors and collaborations between them. 

In this section you should start by briefly describing the overall components of the project and their interrelations. You should also describe how you solved typical problems you may have encountered, pointing to well-known architectural and design patterns, if applicable.

### Logical architecture

 <p align="center" justify="center">
  <img src="./images/logical.png"/>
</p>

### Physical architecture
We used the framework flutter to make the app, because it makes it making it more easy, since it allows to code ina simpler an easier way. This results in quicker app launch and is cost effective, and it also reduces the development time by a bunch.

We used SQL to implement the databases, since we are used to it, making it faster to implement and understand what we are doing. It also enures high performance, security.

We used Java to program the application beacuse it is a language that we are used to utilize, and we also already have some experience building stable and safe software using Java, so it is less painfull to think on solutions to make the software as best as it can be.

We choose the Google OAuth API to make the Login system, because it is very trivial to use. We also used other Google APIs such as Google Maps, Google Routes and Google Places in order to create the Ride management system, since it seemed a very obvioius application of those APIs in the context of our objectives.

 <p align="center" justify="center">
  <img src="./images/deployment.png"/>
</p>

### Vertical prototype
To help on validating all the architectural, design and technological decisions made, we usually implement a vertical prototype, a thin vertical slice of the system integrating as much technologies we can.

In this subsection please describe which feature, or part of it, you have implemented, and how, together with a snapshot of the user interface, if applicable.

At this phase, instead of a complete user story, you can simply implement a small part of a feature that demonstrates thay you can use the technology, for example, show a screen with the app credits (name and authors).


## Project management
Software project management is the art and science of planning and leading software projects, in which software projects are planned, implemented, monitored and controlled.

In the context of ESOF, we recommend each team to adopt a set of project management practices and tools capable of registering tasks, assigning tasks to team members, adding estimations to tasks, monitor tasks progress, and therefore being able to track their projects.

Common practices of managing iterative software development are: backlog management, release management, estimation, iteration planning, iteration development, acceptance tests, and retrospectives.

You can find below information and references related with the project management in our team: 

* Backlog management: Product backlog and Sprint backlog in a [Github Projects board](https://github.com/orgs/FEUP-LEIC-ES-2023-24/projects/64);
* Release management: [v0](#), v1, v2, v3, ...;
* Sprint planning and retrospectives: 
  * plans: screenshots of Github Projects board at begin and end of each iteration;
  * retrospectives: meeting notes in a document in the repository;
 
