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
- The **Sigarra API**
- The **Google Maps SDK**
- The **Google Routes API**
- The **Googke Places API**




### User Stories (ESTA PARTE NÃO VAI FICAR, AS USER STORIES TÊM DE IR PARA O PROJECT BOARD)

As a young student, I want to be able to hitch rides so that i don't have to spend too much money on gas.

As a young student, I want to be able to hitch rides so that i can reduce my carbon footprint.

As a young student, I want to be able to hitch rides so that i can reduce my travel time.

As a driver, i want to be able to provide rides so that i can make others happy.

As a new student, i want to be able to share rides with others so that i can meet new people at FEUP.

As a user, i want to be able to see the student information of people i might give rides to, so that i can know them better.

As a user, i want to be able to see the student information of people i might hitch rides from, so that i can know them better.
 
As a user, i want to have the rides to be sorted by 'going to FEUP' and 'comming from FEUP', so that i don't confuse them and I can choose the right one for me easily.

As a user, i want to be able to define the time/date of the rides i'm requesting, so that i can plan in advance.

As a user I want to be able to see all rides currently being offered so that I can see if someone is going where I want to go.

As a user I want to be able to see how far the rides offered start so I can choose the one closest to me.

As a user I want to be able to text everyone I could enjoy a ride to somewhere so that someone can see it and take me there if they're going in the same direction.

As a user I want to be able to message the person offering the ride so I can ask if they could make small adjustements to their route.

As a user I want to message the student offering the ride so I can tell him I'm not going anymore.

As a ride offerer I want to warn my passengers I am not going to take them with me anymore so they don't think the opposite and wait for me forever.

As a user I want to search for people so theat I can have a private chat with them.

As a user I want to cancel my place in the ride, so that I can let the driver know I am not going anymore.

As a passenger I want to message the driver so I can ask for more information about him and the ride.

As a user I want to see the entire ride in a map like interface so I can have a different vision to it.

As a ride offerer I want to cancel the ride so that all my passangers know I am not taking them with me anymore.

As a passenger I want to see the who are the other passengers of my ride so that I know who am I taking the ride with.

As a user I want to see what is the ocupation and what is the model of the vehicle that will taking me.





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

To better understand the context of the software system, it is very useful to have a simple UML class diagram with all the key concepts (names, attributes) and relationships involved of the problem domain addressed by your module. 
Also provide a short textual description of each concept (domain class). 

Example:
 <p align="center" justify="center">
  <img src="https://github.com/FEUP-LEIC-ES-2022-23/templates/blob/main/images/DomainModel.png"/>
</p>


## Architecture and Design
The architecture of a software system encompasses the set of key decisions about its overall organization. 

A well written architecture document is brief but reduces the amount of time it takes new programmers to a project to understand the code to feel able to make modifications and enhancements.

To document the architecture requires describing the decomposition of the system in their parts (high-level components) and the key behaviors and collaborations between them. 

In this section you should start by briefly describing the overall components of the project and their interrelations. You should also describe how you solved typical problems you may have encountered, pointing to well-known architectural and design patterns, if applicable.

### Logical architecture
The purpose of this subsection is to document the high-level logical structure of the code (Logical View), using a UML diagram with logical packages, without the worry of allocating to components, processes or machines.

It can be beneficial to present the system in a horizontal decomposition, defining layers and implementation concepts, such as the user interface, business logic and concepts.

Example of _UML package diagram_ showing a _logical view_ of the Eletronic Ticketing System (to be accompanied by a short description of each package):

![LogicalView](https://user-images.githubusercontent.com/9655877/160585416-b1278ad7-18d7-463c-b8c6-afa4f7ac7639.png)

### Physical architecture
The goal of this subsection is to document the high-level physical structure of the software system (machines, connections, software components installed, and their dependencies) using UML deployment diagrams (Deployment View) or component diagrams (Implementation View), separate or integrated, showing the physical structure of the system.

It should describe also the technologies considered and justify the selections made. Examples of technologies relevant for ESOF are, for example, frameworks for mobile applications (such as Flutter).

Example of _UML deployment diagram_ showing a _deployment view_ of the Eletronic Ticketing System (please notice that, instead of software components, one should represent their physical/executable manifestations for deployment, called artifacts in UML; the diagram should be accompanied by a short description of each node and artifact):

![DeploymentView](https://user-images.githubusercontent.com/9655877/160592491-20e85af9-0758-4e1e-a704-0db1be3ee65d.png)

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
 
