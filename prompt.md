# BabyHub to Book Store App

**Context:** I have this complete e-commerce application built in Flutter named 'BabyHub' which currently sells baby products. I need you to refactor and rename the entire project to become a 'Book Store Hub'

Basically for this current project we want to turn it into a book store app

---

## 1. Project Renaming and Identity

1. Project Name: Rename the project package (if necessary) and all relevant files/configurations (e.g., pubspec.yaml, Android and iOS configs) from anything related to BabyHub or baby_products to a simple, professional name like book_store_hub or bookstore.

2. App Identity:
    - Change the application title/name to "The Book Store" or "BookStore Hub".

    - Replace all existing baby-themed assets (icons, splash screens, logos) with a generic, professional book or library icon.

    - Adjust the global theme and color scheme to use a clean, modern palette (e.g., deep blue, cream, and a warm accent color) suitable for a bookstore.

---

## 2. Data Model and Content Changes
The core data model currently handles baby 'Products'. Refactor the data model to handle 'Books'.

1. Product Model Refactoring: Rename the main data class (Product, Item, etc.) to Book.

2. Field Mapping: Update the fields to represent a book catalog, ensuring the following properties are present, which align with the required catalog details:
title (or bookTitle)

    - author
    - genre (replace 'Category' field to specifically map to genres)
    - description
    - coverImageUrl (or bookCoverUrl)
    - price
    - New Fields (Must Add): Add fields for releaseDate and popularityRating (to support sorting/filtering requirements).

3. Placeholder Data: Replace all existing hardcoded or mock baby product data with mock data for at least 20 different books (including titles, authors, genres, prices, and descriptions).

---

## 3. User Interface (UI) and Feature Adjustments

Update the UI to reflect the book-selling context and meet the specific functional requirements.
- Replace all references to "product details" with "book details".
- Search the entire codebase and replace all instances of terminology related to baby items (e.g., "diapers," "stroller," "baby food," "size") with book-related terms (e.g., "novel," "paperback," "chapter," "genre").

--- 

Basically for this current project we want to turn it into a book store app