package responses

import "notes/api/models"

type SignUpResponse struct {
	Name  string `json:"name"`
	Email string `json:"email"`
	Token string `json:"token"`
}

type SignInResponse struct {
	Name  string `json:"name"`
	Email string `json:"email"`
	Token string `json:"token"`
}

type GetAllNotesResponse struct {
	Result []models.Note `json:"result"`
}

type InsertNoteResponse struct {
	InsertedID string `json:"inserted_id"`
}

type DeleteNoteResponse struct {
	Id string `json:"id"`
}

type DeleteAllNotesResponse struct {
	Count int `json:"count"`
}
