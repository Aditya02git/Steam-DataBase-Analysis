# Steam Games SQL Analysis

A SQL-based exploration and analysis of a Steam games dataset, covering data cleaning, exploratory queries, and business-focused analytical questions using window functions, aggregations, and conditional logic.

## Dataset

The dataset is loaded into a single table, `steam_games`, with the following schema:

| Column | Type | Description |
|---|---|---|
| `appid` | INTEGER (PK) | Unique Steam application ID |
| `name` | VARCHAR(150) | Game title |
| `release_date` | VARCHAR(10) | Release date |
| `english` | INTEGER | Whether the game supports English (1/0) |
| `developer` | VARCHAR(255) | Developer name |
| `publisher` | VARCHAR(150) | Publisher name |
| `platforms` | VARCHAR(30) | Supported platforms |
| `required_age` | INTEGER | Minimum required age |
| `categories` | VARCHAR(300) | Steam categories (e.g. Co-op, Single-player) |
| `genres` | VARCHAR(255) | Genres (e.g. Indie, Action) |
| `steamspy_tags` | VARCHAR(100) | Community tags |
| `achievements` | INTEGER | Number of achievements |
| `positive_ratings` | INTEGER | Count of positive reviews |
| `negative_ratings` | INTEGER | Count of negative reviews |
| `average_playtime` | INTEGER | Average playtime (minutes) |
| `median_playtime` | INTEGER | Median playtime (minutes) |
| `owners` | VARCHAR(25) | Estimated owner range |
| `price` | DECIMAL(6,2) | Price in USD |

## What's in `analysis.sql`

1. **Table setup** — drops and recreates `steam_games`.
2. **Data cleaning** — checks every column for `NULL` values (none found, so no rows are removed).
3. **Data exploration** — basic counts: total games, developers, unique developers, unique publishers, unique genres.
4. **Business analysis** — 10 queries answering concrete questions:

   | # | Question |
   |---|---|
   | 1 | Top 10 highest-priced games (name, developer, price) |
   | 2 | Number of games released per year |
   | 3 | Free-to-play games published by Valve |
   | 4 | Average price split by English-language support |
   | 5 | Top 10 most positively-reviewed games (≥1,000 total ratings), by positivity ratio |
   | 6 | Developers with more than 20 released games |
   | 7 | Games bucketed into price tiers (Free / Budget / Mid / Premium) with average positive ratings |
   | 8 | Most common platform combinations and their average price |
   | 9 | Games tagged both "Indie" (genre) and "Co-op" (category) |
   | 10 | Each publisher's flagship (top-rated) title, for publishers with 5+ games |

## Techniques Used

- Aggregate functions (`COUNT`, `AVG`, `ROUND`)
- `GROUP BY` / `HAVING`
- `CASE` expressions for tiering/bucketing
- String pattern matching (`LIKE`)
- Window functions (`RANK() OVER`, `COUNT() OVER ... PARTITION BY`) with a CTE
- Derived metrics (positivity ratio)

## How to Run

1. Load the Steam games dataset into a table matching the schema above (e.g. via `.csv` import).
2. Run `analysis.sql` against a SQLite, PostgreSQL, or MySQL instance (minor syntax tweaks may be needed depending on engine — the queries as written target SQLite/PostgreSQL-style `SUBSTR` and window function syntax).
3. Review each numbered query's output for the corresponding business question.

## Requirements

- Any SQL engine supporting window functions and CTEs (SQLite 3.25+, PostgreSQL, MySQL 8+, etc.)
