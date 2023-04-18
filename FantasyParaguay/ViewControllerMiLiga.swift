//
//  ViewControllerMiLiga.swift
//  FantasyParaguay
//
//  Created by Carlos Rey on 2023-04-04.
//

import UIKit

class ViewControllerMiLiga: UIViewController {

    
    @IBOutlet weak var miligatableview: UITableView!
    let data2 = ["Oscar","Santi","Sebas","Alan","Carlos","Fede","Mauri"]
    let data3 = ["1000","950","742","584","400","403","200"]
    override func viewDidLoad() {
        super.viewDidLoad()
        miligatableview.register(UINib(nibName: "TableViewCellMiLiga", bundle: nil), forCellReuseIdentifier: "item4")
//        ferchingApiData(URL: "http://192.168.67.130:3000/matches") { Result in
//            self.data = Result
//            DispatchQueue.main.async {
//                self.miligatableview.reloadData()
        miligatableview.delegate = self
        miligatableview.dataSource = self
    }
//    func ferchingApiData(URL url:String, completion: @escaping ([ToDo2]) -> Void){
//            let url = URL(string: url)
//            let sesion = URLSession.shared
//            let dataTask = sesion.dataTask(with: url!) {data, response, error in
//                if data != nil  && error == nil {
//                    do {
//                        let parsingData = try JSONDecoder().decode([ToDo2].self, from: data!)
//                        completion(parsingData)
//                    }catch {
//                        print("Parsing error")
//                    }
//
//                }
//            }
//            dataTask.resume()
//    }
}


extension ViewControllerMiLiga: UITableViewDataSource, UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data2.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = miligatableview.dequeueReusableCell(withIdentifier: "item4", for: indexPath) as!
        TableViewCellMiLiga
        cell.nombreuser.text = data2[indexPath.row]
        cell.posicion.text = String(indexPath.row+1)
        cell.puntosuser.text = data3[indexPath.row]
        return cell
    }
}
