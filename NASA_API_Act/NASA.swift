//
//  NASA.swift
//  NASA_API_Act
//
//  Created by Alumno on 20/08/25.
//

import Foundation

struct Photo : Identifiable, Codable, Hashable {
    var id = UUID()
    var title : String
    var explanation : String
    var url: String?
    
    enum CodingKeys : String, CodingKey {
        case title
        case explanation
        case url
    }
}
