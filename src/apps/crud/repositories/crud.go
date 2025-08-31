package repositories

import (
	"errors"

	"net/http"
	"testingappxpanca/src/common/entity"

	"testingappxpanca/src/config"

	"gorm.io/gorm"
)

type RepositoriesCrud struct{}

func (self RepositoriesCrud) FindOne(fild string, find any) (int, entity.Dataproducts, string, error) {

	var dbexec entity.Dataproducts
	db_conn := config.DBClientMysql.
		Unscoped().
		Where(fild, find).
		Table("services s").
		Select("s.*, c.name as name_cat").
		Joins("LEFT JOIN category c ON s.category_id = c.id").
		Find(&dbexec)
	err := db_conn.Error

	if dbexec.Nama == "" {
		return http.StatusNotFound, entity.Dataproducts{}, "Data Tidak Ditemukan", gorm.ErrRecordNotFound
	} else if err != nil {
		return http.StatusInternalServerError, entity.Dataproducts{}, "Error, Internal Server", err
	}

	return http.StatusOK, dbexec, "Success", nil
}

func (self RepositoriesCrud) GetAllData() (int, []entity.Dataproducts, string, error) {
	var dbexec []entity.Dataproducts

	db_conn := config.DBClientMysql.
		Order("s.id asc").
		Table("services s").
		Select("s.*, c.name as name_cat").
		Joins("LEFT JOIN category c ON s.category_id = c.id").
		Find(&dbexec)
	err := db_conn.Error

	if errors.Is(err, gorm.ErrRecordNotFound) {
		return http.StatusNotFound, []entity.Dataproducts{}, "Data Tidak Ditemukan", err
	} else if err != nil {
		return http.StatusNotFound, []entity.Dataproducts{}, "Server Internal Error", err
	}

	return http.StatusOK, dbexec, "Success", nil
}
