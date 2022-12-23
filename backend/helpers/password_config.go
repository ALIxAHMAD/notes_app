package helpers

import (
	"fmt"

	"golang.org/x/crypto/bcrypt"
)

func HashPassword(password string) (hash string, err error) {
	bytehash, err := bcrypt.GenerateFromPassword([]byte(password), 4)
	if err != nil {
		return
	}
	hash = string(bytehash)
	return
}

func VerifyPassword(hashedPassword string, providedPassword string) (valid bool, err error) {
	err = bcrypt.CompareHashAndPassword([]byte(hashedPassword), []byte(providedPassword))
	valid = false
	if err != nil {
		err = fmt.Errorf("password is not valid")
	}
	valid = true
	return
}
