//
//  APIService.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-11.
//

import Foundation
import Alamofire


protocol ApiService {
/*
    *@POST("reset-password/")
    func enviarPass(emailResponse: EmailResponse, completion: @escaping (Result<EmailResponse, Error>) -> Void)

    @POST("registro")
    func enviarRegistro(registro: Registro, completion: @escaping (Result<RegistroResponse, Error>) -> Void)

    @POST("login")
    func enviarDatosLogin(login: Login, completion: @escaping (Result<LoginResponse, Error>) -> Void)
*/
    /*@DELETE("solicitudes/{id}")
    func eliminarSolicitud(id: Int, authorization: String, completion: @escaping (Result<SolicitudesResponse, Error>) -> Void)*/
}

struct ApiServiceImplementation {
    private let baseUrl = "http://192.168.16.90:3000/fantasy/api/"
    private let headers: HTTPHeaders = [ "Content-Type": "application/json", "Accept": "application/json"]
    private let session: Session = {
            let configuration = URLSessionConfiguration.af.default
            configuration.timeoutIntervalForRequest = 60
            configuration.timeoutIntervalForResource = 60
            return Session(configuration: configuration)
        }()
    
    func getJugadores(posicion: String, precio:String, completion: @escaping ([Jugadores]) -> Void) {
        AF.request(baseUrl+"jugadores/?" + posicion + precio,headers: headers).responseJSON { response in
            switch response.result {
            case .success(let data):
                do {
                    let jsonData = try JSONSerialization.data(withJSONObject: data, options: [])
                    let parsingData = try JSONDecoder().decode([Jugadores].self, from: jsonData)
                    completion(parsingData)
                } catch {
                    print("Parsing error: \(error)")
                }
            case .failure(let error):
                print("Error fetching data: \(error.localizedDescription)")
            }
        }
    }
    
    
//    func enviarPass(emailResponse: EmailResponse, completion: @escaping (Result<EmailResponse, Error>) -> Void) {
//        session.request(url+"login", method: .post, parameters: emailResponse, encoding: JSONEncoding.default, headers: headers)
//            .validate()
//            .responseDecodable(of: EmailResponse.self) { response in
//                switch response.result {
//                case .success(let result):
//                    completion(.success(result))
//                case .failure(let error):
//                    completion(.failure(error))
//                }
//            }
//    }
//
//    func enviarRegistro(registro: Registro, completion: @escaping (Result<RegistroResponse, Error>) -> Void) {
//        let url = baseUrl + "registro"
//        session.request(url, method: .post, parameters: registro, encoding: JSONEncoding.default, headers: headers)
//            .validate()
//            .responseDecodable(of: RegistroResponse.self) { response in
//                switch response.result {
//                case .success(let result):
//                    completion(.success(result))
//                case .failure(let error):
//                    completion(.failure(error))
//                }
//            }
//    }
//
//    func enviarDatosLogin(login: Login, completion: @escaping (Result<LoginResponse, Error>) -> Void) {
//        let url = baseUrl + "login"
//        session.request(url, method: .post, parameters: login, encoding: JSONEncoding.default, headers: headers)
//            .validate()
//            .responseDecodable(of: LoginResponse.self) { response in
//                switch response.result {
//                case .success(let result):
//                    completion(.success(result))
//                case .failure(let error):
//                    completion(.failure(error))
//                }
//            }
//    }
//
    /*func eliminarSolicitud(id: Int, authorization: String, completion: @escaping (Result<SolicitudesResponse, Error>) -> Void) {
        let url = baseUrl + "solicitudes/\(id)"
        let headersWithAuthorization: HTTPHeaders = ["Authorization": authorization]
        session.request(url, method: .delete, parameters: nil, encoding: JSONEncoding.default, headers: headersWithAuthorization)
            .validate()
            .responseDecodable(of: SolicitudesResponse.self) { response in
                switch response.result {
                case .success(let result):
                    completion(.success(result))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }*/
}

let apiService = ApiServiceImplementation()



