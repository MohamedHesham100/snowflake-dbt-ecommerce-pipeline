E-commerce Data Transformation Project (dbt + Snowflake)
📌 Project Overview

This project demonstrates an End-to-End Data Transformation Pipeline built with dbt (Data Build Tool) and Snowflake. The goal was to transform raw e-commerce data (Customers, Orders, Products) into a clean, structured Star Schema ready for Business Intelligence (BI) and analytics.
🛠️ Tech Stack

    Data Warehouse: Snowflake

    Transformation Tool: dbt-core

    Language: SQL (Advanced CTEs & Modular Modeling)

    Environment: Python Virtual Environment (dbt-env)

🏗️ Data Architecture & Lineage

The project follows the Medallion Architecture (simplified) to ensure data modularity and reusability:

    Sources: Raw data ingested into Snowflake.

    Staging Layer: Cleaning, renaming, and basic casting of raw fields.

    Marts Layer: Building the final Fact (fct_orders) and Dimension (dim_customers) tables.

    [REQUIRED]: حط هنا صورة الـ Lineage Graph اللي أنت بعتها (image_d3b362.png).
    ![Lineage Graph](path/to/your/image_d3b362.png)

🧪 Data Quality & Testing

Data integrity is a priority in this project. I implemented automated tests to ensure:

    Uniqueness: No duplicate IDs in primary keys.

    Non-nullity: Crucial fields like customer_id and order_id are never empty.

    Relationships: Ensuring all orders link correctly to existing customers.

    ![Lineage Graph](images/lineage_graph.png)

🚀 Key Achievements

    Successfully orchestrated 6+ interdependent models.

    Automated documentation and catalog generation using dbt docs.

    Handled complex joins between multiple staging tables to produce a consolidated Fact table.

📈 How to Run

    Clone the repo.

    Set up your profiles.yml with Snowflake credentials.

    Install dependencies: dbt deps

    Run the models: dbt run

    Run the tests: dbt test

    Generate docs: dbt docs generate & dbt docs serve

### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices
