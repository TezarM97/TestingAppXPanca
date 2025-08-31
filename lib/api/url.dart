// ignore_for_file: non_constant_identifier_names

const isProduction = false;

const ver1 = "1.0";
const v1 = "v1";

//dev port 4001, prod port 4000//per 190721
var BASE_URL =
    isProduction ? "https://goxpanca.com:7443" : "http://192.168.1.4:8001";

const GETDATAALL = "/testingappxpanca/$v1/getdataall";
const GETDATABYID = "/testingappxpanca/$v1/getdatabyid";