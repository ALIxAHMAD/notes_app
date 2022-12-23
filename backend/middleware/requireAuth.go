package middleware

import (
	"fmt"
	"net/http"
	"notes/api/database"
	"notes/api/helpers"

	"github.com/gin-gonic/gin"
)

func RequireAuth(ctx *gin.Context) {

	tokenString := ctx.GetHeader("token")
	if tokenString == "" {
		ResponseWithError(ctx, http.StatusUnauthorized, "Authentication error")
		return
	}

	valid, email, err := helpers.ValidateToken(tokenString)
	if !valid || err != nil {
		ResponseWithError(ctx, 401, err.Error())
		return
	}

	exist, user, err := database.FindUserByEmail(email)
	if !exist || err != nil {
		fmt.Println(err.Error(), 2)
		ResponseWithError(ctx, 401, err.Error())
		return
	}

	token, err := helpers.GenerateToken(email)
	if err != nil {
		ResponseWithError(ctx, 500, err.Error())
		return
	}

	err = database.UpdateToken(token, user.ID.Hex())
	if err != nil {
		ResponseWithError(ctx, 500, err.Error())
		return
	}

	ctx.Header("token", token)

	ctx.Set("user", user)

	ctx.Next()
}
