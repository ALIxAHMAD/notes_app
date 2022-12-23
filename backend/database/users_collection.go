package database

import (
	"context"
	"notes/api/models"

	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/bson/primitive"
	"go.mongodb.org/mongo-driver/mongo"
)

func FindUserByEmail(email string) (exists bool, user models.User, err error) {
	exists = false
	result := userCollection.FindOne(context.Background(), bson.M{"email": email})

	if result.Err() != nil {
		if result.Err() == mongo.ErrNoDocuments {
			return
		}
		err = result.Err()
		return
	}
	err = result.Decode(&user)

	if err != nil {
		return
	}
	exists = true
	return
}

func InsertUser(user models.User) (id string, err error) {

	result, err := userCollection.InsertOne(context.Background(), user)
	if err != nil {
		return
	}
	id = result.InsertedID.(primitive.ObjectID).Hex()
	notesRepo := models.NoteRepo{UserId: result.InsertedID.(primitive.ObjectID), NoteList: make([]models.Note, 0)}
	_, err = notesCollection.InsertOne(context.Background(), notesRepo)
	if err != nil {
		return
	}
	return
}

func UpdateToken(token string, userId string) (err error) {
	id, err := primitive.ObjectIDFromHex(userId)
	if err != nil {
		return
	}

	filter := bson.M{"_id": id}
	result, err := userCollection.UpdateOne(
		context.Background(),
		filter,

		bson.D{{Key: "$set", Value: bson.D{{Key: "token", Value: token}}}},
	)
	if err != nil {
		return
	}
	if result.ModifiedCount == 0 {
		err = mongo.ErrNoDocuments
	}
	return
}
