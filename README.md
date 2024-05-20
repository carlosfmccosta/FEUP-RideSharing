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
- *Hugo Alexandre Almeida Barbosa* (up202205774@edu.fe.up.pt);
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



### Elevator Pitch
Draft a small text to help you quickly introduce and describe your product in a short time (lift travel time ~90 seconds) and a few words (~800 characters), a technique usually known as elevator pitch.

Take a look at the following links to learn some techniques:
* [Crafting an Elevator Pitch](https://www.mindtools.com/pages/article/elevator-pitch.htm)
* [The Best Elevator Pitch Examples, Templates, and Tactics - A Guide to Writing an Unforgettable Elevator Speech, by strategypeak.com](https://strategypeak.com/elevator-pitch-examples/)
* [Top 7 Killer Elevator Pitch Examples, by toggl.com](https://blog.toggl.com/elevator-pitch-examples/)


## Requirements

In this section, you should describe all kinds of requirements for your module: functional and non-functional requirements.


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
 
### Sprint 0
 
#### Retrospectives

- What went well?
  - We have been able to plan what we want to achieve with our application, having created mockups and UML models that give a good visual image of our goals;
  - We have been able to work as a team and we feel that there is a spirit that can allow us to evolve as a team;
  - We were also able to divide up the tasks in a balanced way;

- What didn’t go so well?
  - We didn't have time to create a vertical prototype of our application, or to create access to the APIs we're going to use.
  - There was not enough focus from all the team members.
  - Somethimes we felt that there was not sufficient organization between the team members.

- What have we learned?
  - We learned that brainstorming about the ideas and how we would do the app really puts us up to understand when something makes sense or if it is too complex to do, or even about the fit of functionalities.
  - We learned that good preparation leads to a better development.
  - We also learned that we allways need to be carefull with what we are turning in as a release.

- What still puzzles us?
  - How to best implement what we wanna do?
  - Is what we planned to do really doable until the final release date?

### Sprint 1

#### Planning

 <p align="center" justify="center">
  <img src="./images/SprintPlanning_1.png"/>
</p>

#### Closure

 <p align="center" justify="center">
  <img src="./images/sprint1_conclusion.png"/>
</p>

#### Retrospectives

- What went well?
  - We were able to connect the database to the application via an external server(firebase);
  - We were then able to carry out operations that fetch data from it and operations that display it on the user's screen;
  - Furthermore, we learned a little about how to use Flutter.

- What didn’t go so well?
  - We had a lot of trouble understanding how to connect the database to the app via firebase;
  - We had problems understanding how to use flutter;
  - We had problems making changes to the database from inside the app, particularly making it possible for a user to add new rides.
  - We didn't pay attention to what actually needed to be delivered in this sprint.
  
- What have we learned?
  - We have learned that it is extremely important to manage the time we have to solve our problems;
  - We also learned that "keeping quiet is useless", i.e. we should raise our doubts and problems related to the use of Flutter and the use of APIs in the project as soon as possible.

- What still puzzles us?
- How to use flutter?
- How to connect an external API to the application?
- How to use the functions of the added APIs?
- How to organize the code to avoid smelly code?
- How to make the application responsive?
- How to make code fluid and responsible?

- What now?
  - We're going to focus as much as possible on ensuring that all the APIs and the database connection work, so as to ensure that any problems we have are just flutter;
  - We'll be more careful about what we deliver at the end of the sprint.


### Sprint 2

#### Planning

 <p align="center" justify="center">
  <img src="./images/SprintPlanning_2.png"/>
</p>

#### Product Backlog Refinement

 <p align="center" justify="center">
  <img src="./images/SprintBacklogRefinement_2.png"/>
</p>

#### Closure

 <p align="center" justify="center">
  <img src="./images/sprint2_conclusion.png"/>
</p>

#### Retrospectives

- What went well?
  - We managed to make some unit tests, in order to test our code;
  - Google login is now working perfectly;
  - We finaly added a bunch of value incremented to the app in the sprint;
  - We worked properly as a team;
  - Furthermore, we have solved all our API related technical problems.

- What didn’t go so well?
  - We had trouble putting the unit tests to work properly;
  - We still have some difficulties in knowing how to use flutter;
  - We did less than we wanted and expected.
  
- What have we learned?
  - We have learned that it is extremely important to manage the time we have to solve our problems;
  - We also learned that "keeping quiet is useless", i.e. we should raise our doubts and problems related to the use of Flutter and the use of APIs in the project as soon as possible.

- What still puzzles us?
  - How to use flutter?
  - How to properly use the functions of the added APIs?
  - How to organize the code to avoid smelly code?
  - How to make the application responsive?
  - How to make code fluid and responsible?

- What now?
  - We're going to focus on making the unit tests to work.
  - we will also focus on increase the speed of our work.
  - We still need to work better as a team.

### Sprint 3

#### Planning

 <p align="center" justify="center">
  <img src="./images/SprintPlanning_3.png"/>
</p>

#### Product Backlog Refinement

 <p align="center" justify="center">
  <img src="./images/SprintBacklogRefinement_3.png"/>
</p>

#### Closure

 <p align="center" justify="center">
  <img src="./images/sprint2_conclusion.png"/>
</p>

#### Retrospectives

- What went well?
  - We were able to implement the map in a simple way;
  - Added unit tests;
  - We managed to dislay the user information;
  - We were able to display all the information of a ride;
  - We worked properly as a team;
 
- What didn’t go so well?
  - We couldn't find a way to edit the user information;
  - We had problems understanding how to use flutter;
  - We had problems filtering the rides that were in the database;
  - We could not implement the Global and private chats, has we had planned;
  - We couldn't implement all the features that we had planned.
  
- What have we learned?
  - We have learned that it is extremely important to manage the time we have to solve our problems;
  - We also learned that "keeping quiet is useless", i.e. we should raise our doubts and problems related to the use of Flutter and the use of APIs in the project as soon as possible;
  - We should be ready for unforeseen events.
  - In the end, We learned how to properly work in team.

- What still puzzles us?
  - How to properly use the functions of the maps API?
  - How to organize the code to avoid smelly code?
  - How to make the application responsive?
  - How to make code fluid and responsible?
  - How to send notifications to the user?

- What now?
  - Even tho we had more features that we aimed to implement, the team is very happy about how the app turned out and how the group was able to work together so well;
  - All members were important for the completion of the work, and the group is proud of the final result;
  - It was a nice journey!
  - We feel that we have plenty more capabilities then the ones we were able to show here, and we would enjoy to to this once again, but better, if the opportunity shows up. 

