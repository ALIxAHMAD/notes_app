package models

import "go.mongodb.org/mongo-driver/bson/primitive"

type User struct {
	ID       primitive.ObjectID `bson:"_id,omitempty"`
	Password string             `json:"password" validate:"required,min=6"`
	Name     string             `json:"username" validate:"required,min=2"`
	Email    string             `json:"email" validate:"email,required"`
	Token    string             `json:"token"`
}

type NoteRepo struct {
	ID       primitive.ObjectID `bson:"_id,omitempty"`
	UserId   primitive.ObjectID `json:"user_id"`
	NoteList []Note             `json:"note_list"`
}

type Note struct {
	ID   primitive.ObjectID `bson:"_id,omitempty"`
	Body string             `json:"body"`
}
