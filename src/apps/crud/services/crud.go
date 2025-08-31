package services // services adalah nama folder
import (
	"net/http"
	"testingappxpanca/src/apps/crud/repositories"
	"testingappxpanca/src/common/entity"
)

type ServicesCrud struct{}

func (self ServicesCrud) Index() (int, []entity.Dataproducts, string, error) {

	code, data, message, errorresp := repositories.RepositoriesCrud{}.GetAllData()
	if errorresp != nil {
		return code, []entity.Dataproducts{}, message, errorresp
	}

	return http.StatusOK, data, "success", nil
}

func (self ServicesCrud) GetDataById(id string) (int, entity.Dataproducts, string, error) {

	code, data, message, errorresp := repositories.RepositoriesCrud{}.FindOne("s.id", id)
	if errorresp != nil {
		return code, data, message, errorresp
	}

	return http.StatusOK, data, "success", nil
}
