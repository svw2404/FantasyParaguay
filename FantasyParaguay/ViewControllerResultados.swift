//
//  ViewControllerResultados.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-03-30.
//

import UIKit
import Alamofire
class ViewControllerResultados: UIViewController {

    var data: ToDo? = nil
    @IBOutlet weak var tableResultados: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableResultados.dataSource = self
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
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data?.response.count ?? 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableResultados.dequeueReusableCell(withIdentifier: "item", for: indexPath) as! TableViewCellResultados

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
        cell.equipos.text = letras(String(data?.response[indexPath.row].teams.home.name ?? "000")) + " vs " + letras(String(data?.response[indexPath.row].teams.away.name ?? "000"))
        
    
        cell.resultado.text = String(data?.response[indexPath.row].goals.home ?? 0) + " - " + String(data?.response[indexPath.row].goals.away ?? 0)
        
        return cell
    }
}
