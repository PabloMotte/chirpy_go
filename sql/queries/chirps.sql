-- name: CreateChirp :one
INSERT INTO chirps (id, created_at, updated_at, body, user_id)
VALUES (
    gen_random_uuid(),
    NOW(),
    NOW(),
    $1,
    $2
)
RETURNING *;

-- name: GetAllChirps :many
SELECT id, created_at, updated_at, body, user_id
FROM chirps
ORDER BY (case when sqlc.arg(sort_order)::text = 'ASC' then created_at end) ASC,
 (case when sqlc.arg(sort_order)::text = 'DESC' then created_at end) DESC
;

-- name: GetChirpsByAuthor :many
SELECT * FROM chirps
WHERE user_id = $1
ORDER BY (case when sqlc.arg(sort_order)::text = 'ASC' then created_at end) ASC,
 (case when sqlc.arg(sort_order)::text = 'DESC' then created_at end) DESC
;

-- name: GetChirp :one
SELECT id, created_at, updated_at, body, user_id
FROM chirps
WHERE id IN ($1)
;

-- name: GetChirpsByUserID :one
SELECT id, created_at, updated_at, body, user_id
FROM chirps
WHERE user_id IN ($1)
ORDER BY created_at
;

-- name: DeleteAllChirps :exec
DELETE
FROM chirps
;

-- name: DeleteChirpByID :exec
DELETE
FROM chirps
WHERE id IN ($1)
;

-- name: DeleteAllChirpsByUserID :exec
DELETE
FROM chirps
WHERE user_id IN ($1)
;
