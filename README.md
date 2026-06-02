# Universe Database Project

## Overview

This project is a PostgreSQL relational database that models a simplified universe. It includes galaxies, stars, planets, moons, and habitable places with structured relationships between each entity.

## Database Structure

The database contains the following tables:

* **galaxy** – stores galaxy data such as name, type, and mass
* **star** – stores stars linked to galaxies
* **planet** – stores planets linked to stars, including composition and habitability
* **moon** – stores moons linked to planets with composition constraints
* **habitable_place** – stores selected locations with population and life indicators

## Relationships

* Each **galaxy** can contain multiple **stars**
* Each **star** can have multiple **planets**
* Each **planet** can have multiple **moons**
* Each **habitable_place** links to a galaxy, star, planet, and moon

Foreign key constraints enforce referential integrity across all relationships.

## Constraints

* Primary keys exist on all main entities
* Unique constraints enforce unique names for galaxies, stars, planets, and moons
* `habitable_place` enforces unique moon assignment
* NOT NULL constraints ensure population and life status are always defined
* CHECK constraints restrict valid planet and moon compositions

## Sample Data

The dataset includes:

* Milky Way and neighboring galaxies
* Solar System planets including Earth, Mars, and gas giants
* Major moons such as Europa, Titan, and Ganymede
* One defined habitable location (Earth) with population and life status

## Purpose

This project demonstrates:

* Relational database design
* Normalization across multiple entity types
* Use of primary keys, foreign keys, and constraints
* Realistic hierarchical data modeling

## Conclusion

The database successfully represents a structured model of a universe with enforced relationships and constraints ensuring data integrity across all celestial entities.
