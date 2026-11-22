-- name: CreateUser :one
INSERT INTO users (id, created_at, updated_at, email, hashed_password, is_chirpy_red)
VALUES (
    gen_random_uuid(),
    NOW(),
    NOW(),
    $1,
    $2,
    false
)
RETURNING *;

-- name: GetAllUsers :many
SELECT id, created_at, updated_at, email, hashed_password, is_chirpy_red
FROM users
;

-- name: GetUser :one
SELECT id, created_at, updated_at, email, hashed_password, is_chirpy_red
FROM users
WHERE email IN ($1)
;

-- name: GetUserByID :one
SELECT id, created_at, updated_at, email, hashed_password, is_chirpy_red
FROM users
WHERE id IN ($1)
;

-- name: DeleteAllUsers :exec
DELETE
FROM users
;

-- name: UpdateUserByID :exec
UPDATE users
SET (updated_at, email, hashed_password)=(Now(), $2, $3)
WHERE id IN ($1)
RETURNING *;

-- name: UpdateUserChirpyRed :exec
UPDATE users
SET (updated_at, is_chirpy_red)=(Now(), $2)
WHERE id IN ($1)
RETURNING *;

-- name: DeleteUserByID :exec
DELETE
FROM users
WHERE id IN ($1)
;

-- name: DeleteUser :exec
DELETE
FROM users
WHERE email IN ($1)
;
