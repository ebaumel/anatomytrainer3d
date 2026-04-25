//
//  AnatomicalPart.swift
//  anatomytrainer3d
//
//  Created by Eric M. Baumel on 4/25/26.
//

import Foundation

/// Represents an anatomical part or directional term in the lesson
struct AnatomicalPart: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let definition: String
    let examples: [String]
    let oppositeTerm: String?
    
    /// Collection of directional terminology parts for Lesson 1
    static let directionalTerminologyParts: [AnatomicalPart] = [
        AnatomicalPart(
            name: "Anterior (Ventral)",
            definition: "Refers to the front of the body or a structure. In humans, anterior means toward the front surface of the body.",
            examples: [
                "The sternum (breastbone) is anterior to the heart",
                "The nose is anterior to the ears",
                "The kneecap (patella) is on the anterior side of the leg"
            ],
            oppositeTerm: "Posterior (Dorsal)"
        ),
        
        AnatomicalPart(
            name: "Posterior (Dorsal)",
            definition: "Refers to the back of the body or a structure. In humans, posterior means toward the back surface of the body.",
            examples: [
                "The spine is posterior to the heart",
                "The shoulder blades (scapulae) are on the posterior side of the body",
                "The heel is posterior to the toes"
            ],
            oppositeTerm: "Anterior (Ventral)"
        ),
        
        AnatomicalPart(
            name: "Superior (Cranial)",
            definition: "Refers to a structure that is higher or above another structure. Superior means toward the head or upper part of the body.",
            examples: [
                "The head is superior to the neck",
                "The shoulders are superior to the hips",
                "The nose is superior to the mouth"
            ],
            oppositeTerm: "Inferior (Caudal)"
        ),
        
        AnatomicalPart(
            name: "Inferior (Caudal)",
            definition: "Refers to a structure that is lower or below another structure. Inferior means toward the feet or lower part of the body.",
            examples: [
                "The stomach is inferior to the lungs",
                "The knees are inferior to the hips",
                "The feet are inferior to the ankles"
            ],
            oppositeTerm: "Superior (Cranial)"
        ),
        
        AnatomicalPart(
            name: "Medial",
            definition: "Refers to a structure being closer to the midline of the body. The midline is an imaginary vertical line that divides the body into left and right halves.",
            examples: [
                "The nose is medial to the eyes",
                "The big toe is on the medial side of the foot",
                "The sternum is medial to the shoulders"
            ],
            oppositeTerm: "Lateral"
        ),
        
        AnatomicalPart(
            name: "Lateral",
            definition: "Refers to a structure being farther from the midline of the body. Lateral means toward the side of the body.",
            examples: [
                "The ears are lateral to the nose",
                "The little toe is on the lateral side of the foot",
                "The shoulders are lateral to the sternum"
            ],
            oppositeTerm: "Medial"
        ),
        
        AnatomicalPart(
            name: "Proximal",
            definition: "Refers to a structure being closer to the point of attachment to the trunk or closer to the origin of a structure. Used primarily for limbs.",
            examples: [
                "The shoulder is proximal to the elbow",
                "The thigh is proximal to the calf",
                "The wrist is proximal to the fingers"
            ],
            oppositeTerm: "Distal"
        ),
        
        AnatomicalPart(
            name: "Distal",
            definition: "Refers to a structure being farther from the point of attachment to the trunk or farther from the origin of a structure. Used primarily for limbs.",
            examples: [
                "The hand is distal to the elbow",
                "The foot is distal to the knee",
                "The fingers are distal to the wrist"
            ],
            oppositeTerm: "Proximal"
        ),
        
        AnatomicalPart(
            name: "Superficial",
            definition: "Refers to a structure being closer to the surface of the body. Superficial structures are near the skin.",
            examples: [
                "The skin is superficial to the muscles",
                "Superficial blood vessels can often be seen through the skin",
                "The ribs are superficial to the lungs"
            ],
            oppositeTerm: "Deep"
        ),
        
        AnatomicalPart(
            name: "Deep",
            definition: "Refers to a structure being farther from the surface of the body. Deep structures are internal and away from the skin.",
            examples: [
                "The bones are deep to the skin",
                "The heart is deep to the ribcage",
                "Deep muscles lie beneath superficial muscles"
            ],
            oppositeTerm: "Superficial"
        )
    ]
}
