package helpers

import (
	"log"
	"os"

	"github.com/joho/godotenv"
)

func GetEnv(key string) string {
	err := godotenv.Load()

	if err != nil {
		log.Fatal("error loading environment file: ", err)
	}

	return os.Getenv(key)
}
