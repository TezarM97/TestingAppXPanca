package entity

type Dataproducts struct { //Tabel Name
	// gorm.Model

	Id         int    `json:"id,omitempty" validate:"required" `
	Nama       string `json:"nama,omitempty" gorm:"column:nama" validate:"required"`
	Images     string `json:"images,omitempty" validate:"required"`
	CategoryId int    `json:"category_id,omitempty"  gorm:"column:category_id" validate:"required"`
	Harga      int    `json:"harga,omitempty" validate:"required"`
	Diskon     int    `json:"diskon,omitempty" validate:"required" `
	TotalHarga int    `json:"total_harga,omitempty" validate:"required" `
	Deskripsi  string `json:"deskripsi,omitempty" validate:"required" `
	CatName    string `json:"name_cat,omitempty" gorm:"column:name_cat" validate:"required" `

	// gorm.Model // ini created_at ama updated at
	// DeletedAt gorm.DeletedAt // ini ed_at
}
