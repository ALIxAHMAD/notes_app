package router

import (
	"notes/api/controllers"
	"notes/api/middleware"

	"github.com/gin-gonic/gin"
)

func Router() *gin.Engine {
	router := gin.Default()
	router.GET("/api/authvalid", middleware.RequireAuth)
	router.GET("/api/notes", middleware.RequireAuth, controllers.GetAllNotes)
	router.POST("/api/notes", middleware.RequireAuth, controllers.InsertNote)
	router.DELETE("/api/deleteNote/:id", middleware.RequireAuth, controllers.DeleteNote)
	router.DELETE("/api/deleteNote", middleware.RequireAuth, controllers.DeleteAllNotes)
	router.POST("/api/signup", controllers.SignUpUser)
	router.POST("/api/signin", controllers.SignInUser)
	return router
}
