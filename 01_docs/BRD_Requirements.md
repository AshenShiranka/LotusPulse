# Business Requirements Document (BRD)
## Project: LotusPulse — Landmark Venue Visitor & Event Operations Analytics

### 1. Purpose & Context
LotusPulse is an independent Business Analysis and Data Analytics portfolio project modeling visitor footfall, ticketing/queue dynamics, and event hall utilization in a high-footfall landmark venue environment.
*(Note: Uses simulated data for demonstration and portfolio purposes; no proprietary or confidential organizational data is used.)*

### 2. Business Objectives
1. **Crowd & Queue Optimization:** Identify peak hours and days for visitor entries and queue wait times to improve slot scheduling and counter/elevator staffing.
2. **Revenue & Segment Analysis:** Compare revenue contribution across visitor segments (Local vs. Foreign), ticket tiers (Standard vs. VIP/Fast-Track), and booking channels (Online, Counter, Tour Operator).
3. **Event Hall Utilization:** Measure hall occupancy, booking conversion/cancellation rates, and revenue across weekdays vs. weekends and event types.
4. **Actionable Decision Support:** Deliver a clean executive dashboard and recommendations for operational efficiency.

### 3. Key Stakeholders
* **Venue Operations Manager:** Interested in peak traffic, queue delays, and daily floor/crowd readiness.
* **Commercial & Events Manager:** Interested in hall utilization, event revenue, and off-peak weekday promotion opportunities.
* **Business / Data Analyst (Ashen Shiranka):** Responsible for requirements definition, data modeling, SQL analysis, dashboarding, and insight synthesis.

### 4. Key Performance Indicators (KPIs)
* **Total Ticket Revenue (LKR)** & **Average Revenue per Ticket**
* **Total Visitor Footfall** & **Peak Hour Footfall Share (%)**
* **Average Queue Wait Time (mins)** by hour and booking channel
* **Event Hall Booking Count**, **Cancellation Rate (%)**, and **Event Revenue (LKR)**

### 5. Core User Stories
* *As an Operations Manager*, I want to see visitor footfall and wait times by hour of day so I can allocate staff before peak rush hours.
* *As a Commercial Manager*, I want to compare weekday vs. weekend hall bookings and revenue so I can target corporate events on slower days.
* *As a Business Analyst*, I want clean, relational PostgreSQL tables so I can run repeatable analytical queries and feed an Excel dashboard.