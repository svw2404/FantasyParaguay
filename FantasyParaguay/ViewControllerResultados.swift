//
//  ViewControllerResultados.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-03-30.
//

import UIKit
import Alamofire

class matches {
   var fecha: String?
   var partidos: [Any]?
     
   init(fecha: String, partidos: [Any]) {
       self.fecha = fecha
       self.partidos = partidos
   }
}


class ViewControllerResultados: UIViewController {

    var data: ToDo? = nil
    @IBOutlet weak var tableResultados: UITableView!
    var lista_partidos = [matches?]()
    var dict_partidos = [Any]()
    var counter = 0
    var fechaDict_real: matches? = nil
    override func viewDidLoad() {
        super.viewDidLoad()
        var dict_partidos = [Any]()
        tableResultados.dataSource = self
        tableResultados.delegate = self
        tableResultados.register(UINib(nibName: "TableViewCellResultados", bundle: nil), forCellReuseIdentifier: "item")
        let header: HTTPHeaders = [
            "X-RapidAPI-Key": "e1c42450b7mshfccc731f01303b8p1c67fcjsn808c5f34eae9",
            "X-RapidAPI-Host": "api-football-beta.p.rapidapi.com"
        ]
        
        fetchingApiData(URL: "https://api-football-beta.p.rapidapi.com/fixtures?league=250&season=2023", headers: header){ Result in
            self.data = Result
            DispatchQueue.main.async {
                self.tableResultados.reloadData()
            }
        }
        
    
        
        
        
    }
    
    
    }
    
    
func fetchingApiData(URL url:String, headers: HTTPHeaders?, completion: @escaping (ToDo) -> Void) {
    AF.request(url, headers: headers).responseJSON { response in
        switch response.result {
        case .success(let data):
            do {
                let jsonData = try JSONSerialization.data(withJSONObject: data, options: [])
                let parsingData = try JSONDecoder().decode(ToDo.self, from: jsonData)
                completion(parsingData)
            } catch {
                print("Parsing error: \(error)")
            }
        case .failure(let error):
            print("Error fetching data: \(error.localizedDescription)")
        }
    }
}



      // Do any additional setup after loading the view.

    


extension ViewControllerResultados: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        print()
        return data?.response.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection row: Int) -> Int {
        return data?.response.count ?? 0
    }
    
    

    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableResultados.dequeueReusableCell(withIdentifier: "item", for: indexPath) as! TableViewCellResultados
        
        //'partidos' tiene una lista de: [equipo1, equipo2, resultado]
        
        
        
        let condition = (fecha(String(data?.response[indexPath.row-1].league.round ?? "Apertura - 1")) != fecha(String(data?.response[indexPath.row].league.round ?? "Apertura - 1")))
        repeat {
            
            // statements to be executed
            if condition {
                // do something
                break // exit loop
            }
        } while condition == false
        else {
            lista_partidos.append(matches.init(fecha:fecha(String(data?.response[indexPath.row-1].league.round ?? "Apertura - 1")), partidos:dict_partidos))
        
            counter = 0
            dict_partidos = [Any]()
        }
        
        
        if (indexPath.row > 0 && index.row < 22){
            if (fecha(String(data?.response[indexPath.row-1].league.round ?? "Apertura - 1")) != fecha(String(data?.response[indexPath.row].league.round ?? "Apertura - 1"))){
                lista_partidos.append(matches.init(fecha:fecha(String(data?.response[indexPath.row-1].league.round ?? "Apertura - 1")), partidos:dict_partidos))
                
            
                counter = 0
                dict_partidos = [Any]()
            }
        }
        else{
            
        }
        
        dict_partidos.append([
            "equipo_1" : letras(String(data?.response[indexPath.row].teams.home.name ?? "000")),
            "equipo_2" : letras(String(data?.response[indexPath.row].teams.away.name ?? "000")),
            "resultado": String(data?.response[indexPath.row].goals.home ?? 0) + " - " + String(data?.response[indexPath.row].goals.away ?? 0)
        ])
        
        enum IndexOutOfRangeError: Error {
            case indexOutOfRange
        }

        func getElement(at index: Int, from array: [matches?]) throws ->matches? {
            if index < array.count && index >= 0 {
                return array[index]
            } else {
                throw IndexOutOfRangeError.indexOutOfRange
            }
        }
        

        do {
            fechaDict_real = try getElement(at: indexPath.row-(6*lista_partidos.count), from: lista_partidos)
            
            // This will cause an index out of range error
        } catch IndexOutOfRangeError.indexOutOfRange {
            fechaDict_real = nil
        } catch let error {
            print("Unknown error caught: \(error)")
        }
        
        //lista_partidos[indexPath.row-(6*lista_partidos.count)]
        
        if let fechaDict = fechaDict_real {
            let partidosArray = fechaDict.partidos as? [[String: Any]] ?? []
            let equipo1 = partidosArray[counter]["equipo_1"] as? String ?? ""
            cell.equipo1.text = equipo1
            
            
            let equipo2 = partidosArray[counter]["equipo_2"] as? String ?? ""
            cell.equipo2.text = equipo2
            
            //cell.equipo2.text = letras(String(data?.response[indexPath.row].teams.away.name ?? "000"))
            
            
            let resultado = partidosArray[counter]["resultado"] as? String ?? ""
            cell.resultado.text = resultado
            
            
            /*cell.fecha.text = fecha(String(data?.response[indexPath.row].league.round ?? "Apertura - 1"))
             
             
             cell.dia.text = dia(String(data?.response[indexPath.row].fixture.date ?? "2023-01-28T21:00:00+00:00"))*/
            
        }
        
        
        
        
        counter+=1
        return cell
    }
    
        
        func letras(_ data: String) -> String{
            var list = [Character]()
            var club = false
            var index = 0
            
            if data.contains("Club") || data.contains("Sportivo"){
                index = data.distance(from: data.startIndex, to: data.firstIndex(where: { $0.isWhitespace })!)+1
                club = true
            }
            
                
            data.forEach{ char in
                list.append(char)
            }
            
            
            var nueva = ""
            
            for i in 0...2{
                if club{
                    nueva+=String(list[i+index])
                }
                else{
                    nueva+=String(list[i])
                }
            }
            return nueva
        }
        
        func replace(_ myString: String, _ index: Int, _ newCharac: Character) -> String {
            var modifiedString = myString
            let startIndex = modifiedString.index(modifiedString.startIndex, offsetBy: index)
            let endIndex = modifiedString.index(startIndex, offsetBy: 1)
            modifiedString.replaceSubrange(startIndex..<endIndex, with: String(newCharac))
            return modifiedString
        }

        
        
        
        
        func dia(_ data: String) -> String{
            var counter = 0
            var nueva = ""
            data.forEach{ char in
                if counter < 10 && counter > 5{
                    nueva += String(char)
                }
                counter+=1
            }
            nueva.replace("-", with: "/")
            nueva = String(nueva.reversed())
            let nueva2 = nueva
            
            nueva = replace(nueva, 1,
                            nueva[nueva.index(nueva.startIndex, offsetBy: 0)])
            
            nueva = replace(nueva, 0,
            nueva2[nueva2.index(nueva2.startIndex, offsetBy: 1)])
            
            return nueva
            
        }
        
        func fecha(_ data: String) -> String {
            var nueva = ""
            if data.count == 12{
                //var index = data.index(data.startIndex, offsetBy: 11)
                //nueva = String(data[index])
                nueva = String(data[data.index(data.startIndex, offsetBy: 11)])
            }
            else{
                nueva = String(data[data.index(data.startIndex, offsetBy: 11)]) + String(data[data.index(data.startIndex, offsetBy: 12)])
            }
            nueva = "Fecha " + nueva
            return nueva
        }
    
    
}
extension ViewControllerResultados: UITableViewDelegate {
    func tableView(_ tableView: UITableView, viewForHeaderInSection row: Int) -> UIView? {
            let view = UIView(frame: CGRect(x: 0, y: 0, width: tableView.frame.width, height: 40))
            view.backgroundColor = #colorLiteral(red: 1, green: 0.3653766513, blue: 0.1507387459, alpha: 1)
            
            let lbl = UILabel(frame: CGRect(x: 15, y: 0, width: view.frame.width - 15, height: 40))
            lbl.font = UIFont.systemFont(ofSize: 20)
        
            lbl.text = fecha(String(data?.response[row].league.round ?? "Apertura - 1"))
            
        
        
        
        enum IndexOutOfRangeError: Error {
            case indexOutOfRange
        }

        func getElement(at index: Int, from array: [matches?]) throws ->matches? {
            if index < array.count && index >= 0 {
                return array[index]
            } else {
                throw IndexOutOfRangeError.indexOutOfRange
            }
        }
        

        do {
            fechaDict_real = try getElement(at: row, from: lista_partidos)
            
            // This will cause an index out of range error
        } catch IndexOutOfRangeError.indexOutOfRange {
            fechaDict_real = nil
        } catch let error {
            print("Unknown error caught: \(error)")
        }
        
        //lista_partidos[indexPath.row-(6*lista_partidos.count)]
        
        if let fechaDict = fechaDict_real {
            let fechas = fechaDict.fecha
            lbl.text = fechas
            
            view.addSubview(lbl)
        }
            return view
        }
        
        func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
            return 40
        }
        
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 40
        }
    
}
