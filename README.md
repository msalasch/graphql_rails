# GraphQL Rails

Example API built with **Ruby on Rails** and **GraphQL** (using the [`graphql-ruby`](https://graphql-ruby.org/) gem). It exposes a single GraphQL endpoint for managing users, posts and comments, with session-based authentication and role-based permissions.

## Features

- **Users**: query, create, update and delete users. Each user has personal details, an address and a role.
- **Posts**: each user can have many posts.
- **Comments**: each post can have many comments.
- **Authentication**: login with email and password (`has_secure_password` / bcrypt). Logging in generates a session key that identifies the current user.
- **Roles**: `admin`, `super_admin` and `member`.
  - Only a `super_admin` can create users (`create_user`).
  - Only a `member` can create comments (`create_comment`).
- **GraphiQL**: in-browser IDE to explore the schema and try out queries (development only).

### Data model

```
User 1 ──< Post 1 ──< Comment
User 1 ──< Session
```

## Requirements

| Tool        | Version                              |
|-------------|--------------------------------------|
| Ruby        | 2.7.2                                |
| Rails       | 6.1.x                                |
| Bundler     | 2.x                                  |
| PostgreSQL  | 9.3 or later                         |
| Node.js     | 12 or later (required by Webpacker)  |
| Yarn        | 1.x                                  |

A Ruby version manager such as [rbenv](https://github.com/rbenv/rbenv) or [RVM](https://rvm.io/) is recommended; the project includes a `.ruby-version` file.

## Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd graphql_rails
   ```

2. **Install dependencies**

   ```bash
   bundle install
   yarn install
   ```

3. **Configure environment variables**

   The project uses [`dotenv-rails`](https://github.com/bkeepers/dotenv). Create a `.env` file in the project root:

   ```env
   DATABASE=your_dev_db
   TEST_DATABASE=your_test_db
   DATABASE_USERNAME=your_db_user
   DATABASE_PASSWORD=your_db_password
   ```

4. **Create the database and run migrations**

   ```bash
   bin/rails db:create
   bin/rails db:migrate
   ```

5. **Create an initial user**

   Since only a `super_admin` can create users through GraphQL, create the first one from the Rails console:

   ```bash
   bin/rails console
   ```

   ```ruby
   User.create!(
     email: "<email>",
     password: "<password>",
     role: :super_admin,
     first_name: "<first_name>",
     last_name: "<last_name>",
     street: "<street>",
     number: <street_number>,
     city: "<city>",
     postcode: <postcode>,
     country: "<country>"
   )
   ```

   Replace each `<...>` with your own values. `number` and `postcode` must be integers; keep `role: :super_admin`.

## Running the app

Start the server:

```bash
bin/rails server
```

- **GraphQL endpoint**: `POST http://localhost:3000/graphql`
- **GraphiQL** (development only): http://localhost:3000/graphiql

### Authentication

1. Log in with the `login` mutation to get a session key:

   ```graphql
   mutation {
     login(email: "<email>", password: "<password>") {
       key
       user { id role }
     }
   }
   ```

2. To end the session, use the `logout` mutation.

### Examples

List users:

```graphql
query {
  users {
    id
    full_name
    role
    posts { id body }
  }
}
```

Create a user (requires the `super_admin` role):

```graphql
mutation {
  create_user(user: {
    email: "bob@example.com"
    password: "password"
    role: 2
    first_name: "Bob"
    last_name: "Test"
    street: "Second St"
    number: 10
    city: "San Jose"
    postcode: 10102
    country: "CR"
  }) {
    id
    email
    role
  }
}
```

### Available operations

| Type     | Fields |
|----------|--------|
| Query    | `users`, `user(id)`, `post(id)`, `comment(id)`, `current_user` |
| Mutation | `login`, `logout`, `create_user`, `update_user`, `delete_user`, `create_post`, `update_post`, `delete_post`, `create_comment`, `update_comment`, `delete_comment` |

Browse the full schema and field documentation in GraphiQL.

## Tests

```bash
bin/rails test
```
