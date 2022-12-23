package middleware

import "github.com/gin-gonic/gin"

func ResponseWithError(ctx *gin.Context, code int, message string) {
	ctx.AbortWithStatusJSON(code, gin.H{"error": message})
}
