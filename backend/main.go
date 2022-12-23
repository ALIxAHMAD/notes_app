package main

import (
	"log"
	"notes/api/helpers"
	"notes/api/router"
)

func main() {
	router := router.Router()
	log.Fatal(router.Run(helpers.GetEnv("PORT")))
}
