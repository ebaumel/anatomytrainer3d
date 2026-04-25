import Foundation
import RealityKit

/// Bundle for the RealityKitContent project
public let realityKitContentBundle = Bundle.module
/// Helper extension for loading RealityKit content
public extension Entity {
    /// Load the Laura anatomy model from the RealityKit assets
    /// - Returns: An entity containing the Laura 3D model
    /// - Throws: An error if the model cannot be loaded
    static func loadLaura() async throws -> Entity {
        return try await Entity(named: "Laura_01", in: realityKitContentBundle)
    }
    
    /// Load the complete Scene with Laura
    /// - Returns: An entity containing the full scene
    /// - Throws: An error if the scene cannot be loaded
    static func loadAnatomyScene() async throws -> Entity {
        return try await Entity(named: "Scene", in: realityKitContentBundle)
    }
    
    /// Apply a custom material to all mesh resources in the entity and its children
    /// - Parameter material: The material to apply
    func applyMaterial(_ material: Material) {
        if var modelComponent = components[ModelComponent.self] {
            modelComponent.materials = [material]
            components[ModelComponent.self] = modelComponent
        }
        
        // Recursively apply to children
        for child in children {
            child.applyMaterial(material)
        }
    }
    
    /// Get all materials currently applied to this entity and its children
    /// - Returns: An array of all materials found
    func getAllMaterials() -> [Material] {
        var materials: [Material] = []
        
        if let modelComponent = components[ModelComponent.self] {
            materials.append(contentsOf: modelComponent.materials)
        }
        
        for child in children {
            materials.append(contentsOf: child.getAllMaterials())
        }
        
        return materials
    }
    
    /// Adjust the opacity of all materials in the entity
    /// - Parameter opacity: Opacity value from 0.0 (transparent) to 1.0 (opaque)
    func adjustOpacity(_ opacity: Float) {
        if var modelComponent = components[ModelComponent.self] {
            modelComponent.materials = modelComponent.materials.map { material in
                var modifiedMaterial = material
                if var pbr = material as? PhysicallyBasedMaterial {
                    pbr.baseColor = .init(tint: pbr.baseColor.tint, texture: pbr.baseColor.texture)
                    pbr.opacityThreshold = 1.0 - opacity
                    modifiedMaterial = pbr
                }
                return modifiedMaterial
            }
            components[ModelComponent.self] = modelComponent
        }
        
        for child in children {
            child.adjustOpacity(opacity)
        }
    }
}

