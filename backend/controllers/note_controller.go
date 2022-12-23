package controllers

import (
	"notes/api/database"
	"notes/api/middleware"
	"notes/api/models"
	"notes/api/responses"

	"github.com/gin-gonic/gin"
)

func GetAllNotes(ctx *gin.Context) {
	user, _ := ctx.Get("user")
	userId := user.(models.User).ID

	notes, err := database.GetAllNotes(userId)
	if err != nil {
		middleware.ResponseWithError(ctx, 500, err.Error())

	}

	ctx.IndentedJSON(200, responses.
		GetAllNotesResponse{
		Result: notes,
	})
}

func InsertNote(ctx *gin.Context) {
	user, _ := ctx.Get("user")
	userId := user.(models.User).ID

	var note models.Note

	err := ctx.BindJSON(&note)
	if err != nil {
		middleware.ResponseWithError(ctx, 406, err.Error())
		return
	}

	noteId, err := database.InsertNote(userId, note)
	if err != nil {
		middleware.ResponseWithError(ctx, 500, err.Error())
	}

	ctx.IndentedJSON(200, responses.
		InsertNoteResponse{
		InsertedID: noteId,
	})
}

func DeleteNote(ctx *gin.Context) {
	user, _ := ctx.Get("user")
	userId := user.(models.User).ID

	id, err := database.DeleteNote(userId, ctx.Param("id"))
	if err != nil {
		middleware.ResponseWithError(ctx, 500, err.Error())
		return
	}

	ctx.IndentedJSON(200, responses.DeleteNoteResponse{Id: id})
}

func DeleteAllNotes(ctx *gin.Context) {
	user, _ := ctx.Get("user")
	userId := user.(models.User).ID

	count, err := database.DeleteAllNotes(userId)
	if err != nil {
		middleware.ResponseWithError(ctx, 500, err.Error())
		return
	}

	ctx.IndentedJSON(200, responses.DeleteAllNotesResponse{Count: count})
}
