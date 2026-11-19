//
//  PromotionalAdShareBuilder.swift
//  Administrador Inmuebles
//
//  Created by Cesar on 18/11/26.
//

import Foundation

/// Builds the items shared through `ActivityView` for a promotional ad: the text first,
/// then the original photo files and the original video file.
enum PromotionalAdShareBuilder {
    static func items(for habitationalUnit: HabitationalUnit,
                      documentsURL: URL = FileManager.default.urls(for: .documentDirectory,
                                                                   in: .userDomainMask)[0],
                      fileManager: FileManager = .default) -> [Any] {
        guard habitationalUnit.hasPromotionalAd,
              let text = habitationalUnit.adText else { return [] }
        
        let fileNames = (habitationalUnit.adPhotoFileNames ?? [])
            + (habitationalUnit.adVideoFileName.map { [$0] } ?? [])
        
        let files = fileNames
            .map { documentsURL.appendingPathComponent($0) }
            .filter { fileManager.fileExists(atPath: $0.path) }
        
        return [text] + files
    }
}
