package database

import (
	"context"
	"fmt"
	"notes/api/models"

	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/bson/primitive"
)

func getNoteRepo(userId primitive.ObjectID) (noteRepo models.NoteRepo, err error) {
	result := notesCollection.
		FindOne(context.Background(), bson.D{{Key: "userid", Value: userId}})
	err = result.Err()
	if err != nil {
		return
	}

	result.Decode(&noteRepo)
	return
}

func GetAllNotes(userId primitive.ObjectID) (result []models.Note, err error) {
	noteRepo, err := getNoteRepo(userId)
	if err != nil {
		return nil, err
	}

	result = noteRepo.NoteList
	return
}

func InsertNote(userId primitive.ObjectID, note models.Note) (noteId string, err error) {
	noteRepo, err := getNoteRepo(userId)
	if err != nil {
		return
	}
	note.ID = primitive.NewObjectID()

	noteRepo.NoteList = append(noteRepo.NoteList, note)

	_, err = UpdateNoteRepo(noteRepo, userId)

	if err != nil {
		return
	}
	noteId = note.ID.Hex()
	return

}

func DeleteNote(userId primitive.ObjectID, noteId string) (id string, err error) {
	noteRepo, err := getNoteRepo(userId)
	if err != nil {
		return
	}

	obj, err := primitive.ObjectIDFromHex(noteId)
	if err != nil {
		return
	}
	success := false

	for i, n := range noteRepo.NoteList {
		if n.ID == obj {
			success = true
			noteRepo.NoteList = append(noteRepo.NoteList[:i], noteRepo.NoteList[i+1:]...)
			break
		}
	}

	if !success {
		err := fmt.Errorf("cant find note")
		return noteId, err
	}
	_, err = UpdateNoteRepo(noteRepo, userId)
	if err != nil {
		return
	}
	return noteId, nil

}

func DeleteAllNotes(userId primitive.ObjectID) (count int, err error) {
	noteRepo, err := getNoteRepo(userId)
	if err != nil {
		return
	}

	noteRepo.NoteList = make([]models.Note, 0)

	count, err = UpdateNoteRepo(noteRepo, userId)
	if err != nil {
		return
	}

	return
}

func UpdateNoteRepo(noteRepo models.NoteRepo, userId primitive.ObjectID) (counter int, err error) {
	result, err := notesCollection.ReplaceOne(context.Background(), bson.M{"userid": userId}, noteRepo)

	if err != nil {
		err = fmt.Errorf("error while modify doc")
		return
	}
	counter = int(result.ModifiedCount)
	return
}
