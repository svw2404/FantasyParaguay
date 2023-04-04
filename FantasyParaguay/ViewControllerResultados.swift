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
        let header = [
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
    
    
func fetchingApiData(URL url:String, headers: [String: String], completion: @escaping (ToDo) -> Void) {
    let url = URL(string: url)
    var request = URLRequest(url: url!)
    headers.forEach { (key, value) in
        request.setValue(value, forHTTPHeaderField: key)
    }
    let session = URLSession.shared
    let dataTask = session.dataTask(with: request) { data, response, error in
        if let data = data, error == nil {
            do {
                let parsingData = try JSONDecoder().decode(ToDo.self, from: data)
                completion(parsingData)
            } catch {
                print("Parsing error: \(error)")
            }
        } else {
            print("Error fetching data: \(error?.localizedDescription ?? "unknown error")")
        }
    }
    dataTask.resume()
}


      // Do any additional setup after loading the view.

    


extension ViewControllerResultados: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data?.response.count ?? 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        print("ADENTROO DE TABLE VIEWWWWWWW WERFWERFSERFGWSVWER")
        let cell = tableResultados.dequeueReusableCell(withIdentifier: "item", for: indexPath) as! TableViewCellResultados

        func letras(_ data: String) -> String{
                    var list = [Character]()
                    data.forEach{ char in
                        list.append(char)
                    
                    }
                    var nueva = ""
                    
                    for i in 0...2{
                        nueva+=String(list[i])
                    }

                    return nueva
                }
        cell.equipos.text = letras(String(data?.response[indexPath.row].teams.home.name ?? "0")) + " vs " + letras(String(data?.response[indexPath.row].teams.away.name ?? "0"))
        
    
        cell.resultado.text = String(data?.response[indexPath.row].goals.home ?? 0) + " - " + String(data?.response[indexPath.row].goals.away ?? 0)
        
        return cell
    }
}
