import sqlite3
import pandas as pd

# 1. Connect with the SQLite Database
database = 'database.sqlite'
conn = sqlite3.connect(database)
print("Opened database successfully")

---

### Step 1: Explore the Database Structure

# 2. Print all the tables present inside the database
tables_query = """
SELECT * FROM sqlite_master
WHERE type='table';
"""
tables = pd.read_sql(tables_query, conn)
print("\n--- Tables in Database ---")
print(tables)

# 3. Display the Team table and find the Team_Id for Mumbai Indians
teams_query = """
SELECT *
FROM Team;
"""
teams = pd.read_sql(teams_query, conn)
print("\n--- Teams Table ---")
print(teams)

---

### Step 2: Analyze Match Details

# 4. Check details of all the matches won by Mumbai Indians (Team_Id = 7)
mi_wins_query = """
SELECT *
FROM Match
WHERE Match_Winner == 7;
"""
mi_wins = pd.read_sql(mi_wins_query, conn)
print("\n--- Matches Won by Mumbai Indians ---")
print(mi_wins.head())  # Showing first few rows for brevity

# 5. Check details of MI wins specifically in Season 8 and 9
mi_seasons_query = """
SELECT *
FROM Match
WHERE Match_Winner == 7 AND Season_Id IN (8, 9);
"""
mi_seasons_wins = pd.read_sql(mi_seasons_query, conn)
print("\n--- MI Wins in Seasons 8 & 9 ---")
print(mi_seasons_wins)

---

### Step 3: Pattern Matching & Aggregations

# 6. Check which teams have names beginning with 'De'
de_teams_query = """
SELECT *
FROM Team
WHERE Team_Name LIKE 'De%';
"""
de_teams = pd.read_sql(de_teams_query, conn)
print("\n--- Teams starting with 'De' ---")
print(de_teams)

# 7. Check the minimum and maximum win_margin from all matches
min_max_query = """
SELECT MIN(Win_Margin) AS Minimum_Win_Margin, MAX(Win_Margin) AS Maximum_Win_Margin
FROM Match;
"""
min_max_margin = pd.read_sql(min_max_query, conn)
print("\n--- Min and Max Win Margins ---")
print(min_max_margin)

# Close the connection when done
conn.close()
