package database

import (
	"context"
	"fmt"
	"log"
	"notes/api/helpers"
	"time"

	"go.mongodb.org/mongo-driver/mongo"
	"go.mongodb.org/mongo-driver/mongo/options"
)

var notesCollection *mongo.Collection
var userCollection *mongo.Collection
var client *mongo.Client

func init() {

	serverAPIOptions := options.ServerAPI(options.ServerAPIVersion1)

	clientOptions := options.Client().
		ApplyURI(helpers.GetEnv("CONNECTION_STRING")).
		SetServerAPIOptions(serverAPIOptions)

	var err error

	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()

	client, err = mongo.Connect(ctx, clientOptions)

	checkErr(err)

	err = client.Ping(context.TODO(), nil)

	checkErr(err)

	fmt.Println("connected to database successfully")

	notesCollection = openCollection("notes_collection")

	userCollection = openCollection("user_collection")

}

func openCollection(collectionName string) *mongo.Collection {

	fmt.Println(helpers.GetEnv("DB_NAME"), collectionName)

	collection := client.Database(helpers.GetEnv("DB_NAME")).Collection(collectionName)
	if collection == nil {
		fmt.Println("No collection")
	}
	return collection
}

func checkErr(err error) {

	if err != nil {
		log.Fatal(err)
	}
}
