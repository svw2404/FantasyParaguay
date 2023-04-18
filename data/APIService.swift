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
    
    func getJugadores(posicion: String, precio:String, equipo__nombre: String, completion: @escaping ([Jugadores]) -> Void) {
            AF.request(baseUrl+"jugadores/?" + posicion + precio + equipo__nombre,headers: headers_dict).responseJSON { response in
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
    
    func getLigas(completion: @escaping ([InfoLigas]) -> Void) {
        AF.request(baseUrl+"ligas",headers: headers_dict).responseJSON { response in
            switch response.result {
            case .success(let data):
                do {
                    let jsonData = try JSONSerialization.data(withJSONObject: data, options: [])
                    let parsingData = try JSONDecoder().decode([InfoLigas].self, from: jsonData)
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
        let url = baseUrl + "auth/registro/"
        let parameters : Parameters = ["email": registro.email, "password": registro.password, "genero": registro.genero,
                                         "fecha_nacimiento": registro.fecha_nacimiento, "nro_telefono": registro.nro_telefono,
                                         "full_name": registro.full_name]
        
        
        
        AF.request(url, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: headers_dict).validate(statusCode: 200..<300).responseJSON { response in
            switch response.result {
            case .success:
                guard let data = response.data else {
                    let error = NSError(domain: "", code: response.response?.statusCode ?? 0, userInfo: [NSLocalizedDescriptionKey: "Data could not be retrieved"])
                    completion(.failure(error))
                    return
                }
                do {
                    let decodedResponse = try JSONDecoder().decode(RegistroResponse.self, from: data)
                    completion(.success(decodedResponse))
                } catch {
                    completion(.failure(error))
                }
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func enviarLiga(liga: Liga, token: String?, completion: @escaping (Result<LigaPost, Error>) -> Void) {
            let url = URL(string: baseUrl+"ligas/create/")!
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            var headers_token = headers
            if token != "" {
                
                headers_token["Authorization"] = "Token " + token!
            }
            
            //capaz englobar toda la funcion al if token != nil, ya que el usuario no
            //va a poder crear ligas sin haber iniciado sesion
        
            request.allHTTPHeaderFields = headers_token
            let jsonData = try! JSONEncoder().encode(liga)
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
                    let decodedResponse = try! JSONDecoder().decode(LigaPost.self, from: data)
                    completion(.success(decodedResponse))
                } else {
                    let error = NSError(domain: "", code: statusCode, userInfo: [NSLocalizedDescriptionKey: "HTTP error"])
                    print(error)
                    completion(.failure(error))
                }
            }.resume()
        }
    
    func unirseLiga(liga: Unirse, token:String?, completion: @escaping (Result<UnirsePost, Error>) -> Void) {
            let url = URL(string: baseUrl+"ligas/unirme/")!
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            var headers_token = headers
            if token != "" {
            
            headers_token["Authorization"] = "Token " + token!
            }
            request.allHTTPHeaderFields = headers_token
            let jsonData = try! JSONEncoder().encode(liga)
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
                    let decodedResponse = try! JSONDecoder().decode(UnirsePost.self, from: data)
                    completion(.success(decodedResponse))
                } else {
                    let error = NSError(domain: "", code: statusCode, userInfo: [NSLocalizedDescriptionKey: "HTTP error"])
                    print(error)
                    completion(.failure(error))
                }
            }.resume()
        }
    
    
    
    func enviarDatosLogin(login: Login, completion: @escaping (Result<LoginResponse, Error>) -> Void) {
        let url = baseUrl + "auth/login/"
        let parameters: Parameters = ["username": login.username, "password": login.password]
        
        AF.request(url, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: headers_dict).validate(statusCode: 200..<300).responseJSON { response in
            switch response.result {
            case .success:
                guard let data = response.data else {
                    let error = NSError(domain: "", code: response.response?.statusCode ?? 0, userInfo: [NSLocalizedDescriptionKey: "Data could not be retrieved"])
                    completion(.failure(error))
                    return
                }
                do {
                    let decodedResponse = try JSONDecoder().decode(LoginResponse.self, from: data)
                    completion(.success(decodedResponse))
                } catch {
                    completion(.failure(error))
                }
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    
    
    
    func postCambiarPass(password: Password, token: String?, completion: @escaping (Result<Status, Error>) -> Void) {
        let url = URL(string: baseUrl)!
        var headers = self.headers_dict
        if let token = token {
            headers["Authorization"] = "Token \(token)"
        }

        AF.request(url, method: .post, parameters: password, encoder: JSONParameterEncoder.default, headers: headers_dict)
            .validate()
            .responseDecodable(of: Status.self) { response in
                switch response.result {
                case .success(let status):
                    completion(.success(status))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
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



