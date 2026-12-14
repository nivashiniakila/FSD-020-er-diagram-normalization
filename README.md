
# FSD-020 – Draw an ER Diagram and Normalise the Data Model

## Objective
Create a relational database model for a service booking portal and reduce unnecessary data duplication using database normalization.

## 1. Entities and Attributes

### Roles
- role_id (Primary Key)
- role_name

### Users
- user_id (Primary Key)
- name
- email
- phone
- role_id (Foreign Key)

### Services
- service_id (Primary Key)
- service_name
- description
- price

### Bookings
- booking_id (Primary Key)
- user_id (Foreign Key)
- service_id (Foreign Key)
- booking_date
- booking_time
- booking_status

### Booking_Status_History
- history_id (Primary Key)
- booking_id (Foreign Key)
- status
- changed_at
- remarks

## 2. ER Diagram

```mermaid
erDiagram
    ROLES ||--o{ USERS : assigns
    USERS ||--o{ BOOKINGS : creates
    SERVICES ||--o{ BOOKINGS : includes
    BOOKINGS ||--o{ BOOKING_STATUS_HISTORY : has

    ROLES {
        int role_id PK
        varchar role_name
    }

    USERS {
        int user_id PK
        varchar name
        varchar email
        varchar phone
        int role_id FK
    }

    SERVICES {
        int service_id PK
        varchar service_name
        text description
        decimal price
    }

    BOOKINGS {
        int booking_id PK
        int user_id FK
        int service_id FK
        date booking_date
        time booking_time
        varchar booking_status
    }

    BOOKING_STATUS_HISTORY {
        int history_id PK
        int booking_id FK
        varchar status
        datetime changed_at
        varchar remarks
    }
```

## 3. Relationships, Cardinality and Optionality

1. Roles to Users:
   - One role can be assigned to many users.
   - Each user must have one role.
   - Relationship: One-to-Many.

2. Users to Bookings:
   - One user can create zero or many bookings.
   - Each booking must belong to one user.
   - Relationship: One-to-Many.

3. Services to Bookings:
   - One service can appear in zero or many bookings.
   - Each booking must refer to one service.
   - Relationship: One-to-Many.

4. Bookings to Booking_Status_History:
   - One booking can have zero or many status history records.
   - Each history record must belong to one booking.
   - Relationship: One-to-Many.

Foreign keys are mandatory for each child record. Parent records can exist without child records.

## 4. Database Normalisation

### First Normal Form (1NF)
- Each column contains a single atomic value.
- No multiple values are stored in one field.
- Each row represents one record.
- Repeating groups are stored in separate rows or tables.

### Second Normal Form (2NF)
- The database must satisfy 1NF.
- Every non-key attribute must depend on the complete primary key.
- Single-column primary keys are used in this model, avoiding partial dependencies.

### Third Normal Form (3NF)
- The database must satisfy 2NF.
- Non-key attributes depend only on the primary key.
- Role details are stored separately in Roles.
- Service details are stored separately in Services.
- User details are stored separately in Users.
- Booking status changes are stored in Booking_Status_History.

## 5. Booking Data Flow

1. A customer is identified using Users.user_id.
2. A booking is created in Bookings using the customer's user_id.
3. The booking references a service through service_id.
4. The booking's current status is stored in Bookings.
5. Status changes are recorded in Booking_Status_History using booking_id.

This structure allows the complete booking journey to be traced without duplicating customer or service details.

## 6. Benefits of Normalisation

- Reduces duplicate data.
- Improves data consistency.
- Makes updates easier.
- Maintains relationships using primary and foreign keys.
- Supports reliable booking history and reporting.

## Conclusion

The ER model uses five related tables and follows 1NF, 2NF and 3NF principles. It supports customer bookings, service details and booking status tracking with minimal data duplication.
