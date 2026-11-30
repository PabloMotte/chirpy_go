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
WHERE (user_id = $1 or $1 is null)
ORDER BY created_at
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
