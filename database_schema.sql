
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(30),
    username VARCHAR(80) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    role_name VARCHAR(80) UNIQUE NOT NULL 
);

CREATE TABLE privileges (
    id SERIAL PRIMARY KEY,
    privilege_name VARCHAR(120) UNIQUE NOT NULL 
);

CREATE TABLE role_privileges (
    role_id INTEGER REFERENCES roles(id) ON DELETE CASCADE,
    privilege_id INTEGER REFERENCES privileges(id) ON DELETE CASCADE,
    PRIMARY KEY (role_id, privilege_id)
);

CREATE TABLE user_roles (
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    role_id INTEGER REFERENCES roles(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, role_id)
);


CREATE TABLE businesses (
    id SERIAL PRIMARY KEY,
    business_name VARCHAR(150) NOT NULL,
    owner_user_id UUID REFERENCES users(id)
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    business_id INTEGER NOT NULL REFERENCES businesses(id) ON DELETE CASCADE,
    department_name VARCHAR(120) NOT NULL
);

CREATE TABLE employee_types (
    id SERIAL PRIMARY KEY,
    type_name VARCHAR(80) UNIQUE NOT NULL 
);

CREATE TABLE positions (
    id SERIAL PRIMARY KEY,
    position_name VARCHAR(80) UNIQUE NOT NULL 
);


CREATE TABLE employees (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL UNIQUE REFERENCES users(id) ON DELETE CASCADE,
    employee_number VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(120),
    employee_type_id INTEGER NOT NULL REFERENCES employee_types(id),
    position_id INTEGER NOT NULL REFERENCES positions(id),
    department_id INTEGER NOT NULL REFERENCES departments(id),
    manager_id UUID REFERENCES employees(id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE clients (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL UNIQUE REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE service_types (
    id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE services (
    id SERIAL PRIMARY KEY,
    service_type_id INTEGER NOT NULL REFERENCES service_types(id),
    service_name VARCHAR(150) NOT NULL,
    managing_employee_id UUID NOT NULL REFERENCES employees(id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE client_services (
    client_id UUID REFERENCES clients(id) ON DELETE CASCADE,
    service_id INTEGER REFERENCES services(id) ON DELETE CASCADE,
    PRIMARY KEY (client_id, service_id)
);


CREATE TABLE document_types (
    id SERIAL PRIMARY KEY,
    type_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE document_access_groups (
    id SERIAL PRIMARY KEY,
    group_name VARCHAR(80) UNIQUE NOT NULL
);

CREATE TABLE documents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    document_name VARCHAR(180) NOT NULL,
    document_type_id INTEGER NOT NULL REFERENCES document_types(id),
    document_access_group_id INTEGER NOT NULL REFERENCES document_access_groups(id),
    uploaded_by_employee_id UUID NOT NULL REFERENCES employees(id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE document_clients (
    document_id UUID REFERENCES documents(id) ON DELETE CASCADE,
    client_id UUID REFERENCES clients(id) ON DELETE CASCADE,
    PRIMARY KEY (document_id, client_id)
);

CREATE TABLE document_employees (
    document_id UUID REFERENCES documents(id) ON DELETE CASCADE,
    employee_id UUID REFERENCES employees(id) ON DELETE CASCADE,
    PRIMARY KEY (document_id, employee_id)
);