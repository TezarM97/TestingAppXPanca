package controllers

import (
	"testingappxpanca/src/apps/crud/services"
	"testingappxpanca/src/common/lib"

	"github.com/gin-gonic/gin"
)

type ControllersCrud struct{}

func (self ControllersCrud) Index(c *gin.Context) {

	code, data, message, errorresp := services.ServicesCrud{}.Index()
	if errorresp != nil {
		lib.HandlerResponseHttp(c, code, data, message, errorresp.Error())
		return
	}

	lib.HandlerResponseHttp(c, code, data, message, nil)
	return

}

func (self ControllersCrud) GetDataById(c *gin.Context) {
	id := c.Param("id")

	code, data, message, errorresp := services.ServicesCrud{}.GetDataById(id)
	if errorresp != nil {
		lib.HandlerResponseHttp(c, code, data, message, errorresp.Error())
		return
	}

	lib.HandlerResponseHttp(c, code, data, message, nil)
	return
}
