-- +goose Up
-- +goose StatementBegin

CREATE TABLE IF NOT EXISTS allocation (
    entity_id uuid,
    api_gw_id uuid NOT NULL,
    status varchar(50) NOT NULL,
    cluster_gw_request jsonb NOT NULL,
    revision int NOT NULL,
    tasks jsonb NOT NULL,
    instance_type_id uuid NOT NULL,
    created_at timestamp NOT NULL,
    updated_at timestamp NOT NULL
);

-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin

drop table if exists allocation;

-- +goose StatementEnd