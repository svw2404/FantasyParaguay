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
    private let headers_dict: HTTPHeaders = [ "Content-Type": "application/json", "Accept": "application/json"]
    private let headers = [ "Content-Type": "application/json", "Accept": "application/json"]
    private let session: Session = {
        let configuration = URLSessionConfiguration.af.default
        configuration.timeoutIntervalForRequest = 60
        configuration.timeoutIntervalForResource = 60
        return Session(configuration: configuration)
    }()
    
    func getJugadores(posicion: String, precio:String, completion: @escaping ([Jugadores]) -> Void) {
        AF.request(baseUrl+"jugadores/?" + posicion + precio,headers: headers_dict).responseJSON { response in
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

///ASDASDASDASDASDASDASDASDASDASD

    func getPartidos(completion: @escaping ([Partidos]) -> Void) {
        AF.request(baseUrl+"partidos",headers: headers_dict).responseJSON { response in
            switch response.result {
            case .success(let data):
                do {
                    let jsonData = try JSONSerialization.data(withJSONObject: data, options: [])
                    let parsingData = try JSONDecoder().decode([Partidos].self, from: jsonData)
                    completion(parsingData)
                } catch {
                    print("Parsing error: \(error)")
                }
            case .failure(let error):
                print("Error fetching data: \(error.localizedDescription)")
            }
        }
    }

    func getInfoPartido(completion: @escaping ([Info]) -> Void) {
        AF.request(baseUrl+"estasdisticas",headers: headers_dict).responseJSON { response in
            switch response.result {
            case .success(let data):
                do {
                    let jsonData = try JSONSerialization.data(withJSONObject: data, options: [])
                    let parsingData = try JSONDecoder().decode([Info].self, from: jsonData)
                    completion(parsingData)
                } catch {
                    print("Parsing error: \(error)")
                }
            case .failure(let error):
                print("Error fetching data: \(error.localizedDescription)")
            }
        }
    }
    
    
    
///FIN ASDASDASDASDASDASDASDASDADASDDAS
    
    func enviarPass(emailResponse: Registro, completion: @escaping (Result<EmailResponse, Error>) -> Void) {
            let url = URL(string: baseUrl+"")!
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.allHTTPHeaderFields = headers
            let jsonData = try! JSONEncoder().encode(emailResponse)
            request.httpBody = jsonData

            URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    completion(.failure(error))
                    return
                }
                let httpResponse = response as! HTTPURLResponse
                let statusCode = httpResponse.statusCode
                if (200...299).contains(statusCode) {
                    let data = data!
                    let decodedResponse = try! JSONDecoder().decode(EmailResponse.self, from: data)
                    completion(.success(decodedResponse))
                } else {
                    let error = NSError(domain: "", code: statusCode, userInfo: [NSLocalizedDescriptionKey: "HTTP error"])
                    print(error)
                    completion(.failure(error))
                }
            }.resume()
        }
    
    
    
    func enviarRegistro(registro: Registro, completion: @escaping (Result<RegistroResponse, Error>) -> Void) {
            let url = URL(string: baseUrl+"auth/registro/")!
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.allHTTPHeaderFields = headers
            let jsonData = try! JSONEncoder().encode(registro)
            request.httpBody = jsonData

            URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    completion(.failure(error))
                    return
                }
                let httpResponse = response as! HTTPURLResponse
                let statusCode = httpResponse.statusCode
                if (200...299).contains(statusCode) {
                    let data = data!
                    let decodedResponse = try! JSONDecoder().decode(RegistroResponse.self, from: data)
                    completion(.success(decodedResponse))
                } else {
                    let error = NSError(domain: "", code: statusCode, userInfo: [NSLocalizedDescriptionKey: "HTTP error"])
                    print(error)
                    completion(.failure(error))
                }
            }.resume()
        }
    
    
    
    func enviarDatosLogin(login: Login, completion: @escaping (Result<LoginResponse, Error>) -> Void) {
            let url = URL(string: baseUrl+"auth/login/")!
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.allHTTPHeaderFields = headers
            let jsonData = try! JSONEncoder().encode(login)
            request.httpBody = jsonData

            URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    completion(.failure(error))
                    return
                }
                let httpResponse = response as! HTTPURLResponse
                let statusCode = httpResponse.statusCode
                if (200...299).contains(statusCode) {
                    let data = data!
                    let decodedResponse = try! JSONDecoder().decode(LoginResponse.self, from: data)
                    completion(.success(decodedResponse))
                } else {
                    let error = NSError(domain: "", code: statusCode, userInfo: [NSLocalizedDescriptionKey: "HTTP error"])
                    print(error)
                    completion(.failure(error))
                }
            }.resume()
        }
    
    
    
    
    func postCambiarPass(password: Password, token: String?, completion: @escaping (Result<Status, Error>) -> Void) {
            let url = URL(string: baseUrl+"")!
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            var header_token = headers
        if token != nil{
            header_token["Authorization"] = "Token " + token!
            request.allHTTPHeaderFields = header_token
            //request.addValue(token, forHTTPHeaderField: "Authorization")
        }
            let jsonData = try! JSONEncoder().encode(password)
            request.httpBody = jsonData

            URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    completion(.failure(error))
                    return
                }
                let httpResponse = response as! HTTPURLResponse
                let statusCode = httpResponse.statusCode
                if (200...299).contains(statusCode) {
                    let data = data!
                    let decodedResponse = try! JSONDecoder().decode(Status.self, from: data)
                    completion(.success(decodedResponse))
                } else {
                    let error = NSError(domain: "", code: statusCode, userInfo: [NSLocalizedDescriptionKey: "HTTP error"])
                    print(error)
                    completion(.failure(error))
                }
            }.resume()
        }
    
    
    
    
    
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



