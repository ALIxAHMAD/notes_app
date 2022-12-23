package controllers

import (
	"net/http"
	"notes/api/database"
	"notes/api/helpers"
	"notes/api/middleware"
	"notes/api/models"
	"notes/api/responses"

	"github.com/gin-gonic/gin"
	"github.com/go-playground/validator/v10"
)

var validate = validator.New()

func SignUpUser(ctx *gin.Context) {
	var user models.User

	err := ctx.BindJSON(&user)
	if err != nil {
		middleware.ResponseWithError(ctx, 406, err.Error())
		return
	}

	validationErr := validate.Struct(user)
	if validationErr != nil {
		middleware.ResponseWithError(ctx, 406, "Invalid email and password combination")
		return
	}

	exist, _, err := database.FindUserByEmail(user.Email)
	if err != nil {
		middleware.ResponseWithError(ctx, 406, err.Error())
		return
	}
	if exist {
		middleware.ResponseWithError(ctx, 400, "this email is already in use")
		return
	}

	hash, err := helpers.HashPassword(user.Password)
	if err != nil {
		middleware.ResponseWithError(ctx, 500, err.Error())
		return
	}
	user.Password = hash

	token, err := helpers.GenerateToken(user.Email)
	if err != nil {
		middleware.ResponseWithError(ctx, 500, "User was not signed")
		return
	}
	user.Token = token

	_, err = database.InsertUser(user)
	if err != nil {
		middleware.ResponseWithError(ctx, 500, err.Error())
		return
	}

	ctx.Header("token", token)
	ctx.IndentedJSON(200, responses.
		SignUpResponse{
		Name:  user.Name,
		Email: user.Email,
		Token: user.Token,
	})

}

func SignInUser(ctx *gin.Context) {
	var user models.User
	var foundUser models.User

	err := ctx.BindJSON(&user)
	if err != nil {
		middleware.ResponseWithError(ctx, http.StatusBadRequest, err.Error())
		return
	}

	exist, foundUser, _ := database.FindUserByEmail(user.Email)
	if !exist {
		middleware.ResponseWithError(ctx, 400, "wrongs credentials")
		return
	}

	isValidPassword, err := helpers.VerifyPassword(foundUser.Password, user.Password)
	if !isValidPassword || err != nil {
		middleware.ResponseWithError(ctx, 400, "wrong credentials")
		return
	}

	token, err := helpers.GenerateToken(foundUser.Email)
	if err != nil {
		middleware.ResponseWithError(ctx, 500, err.Error())
	}

	err = database.UpdateToken(token, foundUser.ID.Hex())
	if err != nil {
		middleware.ResponseWithError(ctx, 500, err.Error())
		return
	}
	foundUser.Token = token

	ctx.Header("token", token)
	ctx.IndentedJSON(200, responses.
		SignInResponse{
		Name:  foundUser.Name,
		Token: foundUser.Token,
		Email: foundUser.Email,
	})
}

func AuthValidate(ctx *gin.Context) {
	ctx.IndentedJSON(200, "true")
}
