//
//  AnatomyLesson.swift
//  anatomytrainer3d
//
//  Created by Eric M. Baumel on 4/25/26.
//

import Foundation

/// Represents a lesson in the anatomy tutorial
struct AnatomyLesson: Identifiable {
    let id: String
    let title: String
    let description: String
    let parts: [AnatomicalPart]
    
    /// The first lesson covering directional terminology
    static let directionalTerminology = AnatomyLesson(
        id: "lesson1_directional",
        title: "Directional Terminology",
        description: """
        Understanding anatomical directional terms is fundamental to studying human anatomy. \
        These terms provide a standardized way to describe the location of body structures \
        relative to one another. This lesson covers the basic directional terms used in \
        anatomical study, including anterior/posterior, superior/inferior, medial/lateral, \
        proximal/distal, and superficial/deep.
        """,
        parts: AnatomicalPart.directionalTerminologyParts
    )
    
    /// Future lessons can be added here
    static let allLessons: [AnatomyLesson] = [
        .directionalTerminology
    ]
}
