//
//  ContentView.swift
//  anatomytrainer3d
//
//  Created by Eric M. Baumel on 4/25/26.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct ContentView: View {
    @State private var selectedAnatomicalPart: AnatomicalPart?
    @State private var currentLesson: AnatomyLesson = .directionalTerminology
    @State private var modelRotation: Rotation3D = .identity
    @State private var showMaterialControls = false
    @State private var modelOpacity: Float = 1.0
    @State private var lauraEntity: Entity?
    
    var body: some View {
        HStack(spacing: 40) {
            // Left panel - Lesson information and controls
            VStack(alignment: .leading, spacing: 20) {
                Text("Anatomy Lesson 1")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text(currentLesson.title)
                    .font(.title2)
                    .foregroundStyle(.secondary)
                
                Divider()
                
                if let selectedPart = selectedAnatomicalPart {
                    // Show selected part information
                    AnatomicalInfoView(part: selectedPart)
                } else {
                    // Show lesson overview
                    LessonOverviewView(lesson: currentLesson)
                }
                
                Spacer()
                
                // Material controls toggle
                Button(action: { showMaterialControls.toggle() }) {
                    Label("Material Settings", systemImage: showMaterialControls ? "paintbrush.fill" : "paintbrush")
                }
                .buttonStyle(.bordered)
                
                if showMaterialControls {
                    MaterialAdjustmentView(entity: $lauraEntity)
                        .transition(.opacity.combined(with: .scale))
                }
                
                Divider()
                
                // Reset button
                Button(action: resetView) {
                    Label("Reset View", systemImage: "arrow.counterclockwise")
                }
                .buttonStyle(.bordered)
            }
            .frame(width: 350)
            .padding()
            .glassBackgroundEffect()
            
            // Center - Interactive 3D model
            ZStack {
                RealityView { content in
                    // Create a placeholder anatomical model until real model is added
                    let rootEntity = Entity()
                    
                    // Try to load the Laura anatomy model
                    if let scene = try? await Entity.loadAnatomyScene() {
                        // Check if we have a Laura model in the scene
                        if let laura = scene.findEntity(named: "Laura_01.usdc") {
                            lauraEntity = laura
                            laura.components.set(InputTargetComponent())
                            laura.components.set(CollisionComponent(shapes: [.generateBox(size: [0.4, 1.8, 0.4])]))
                            rootEntity.addChild(laura)
                        } else {
                            // No Laura model found, create a placeholder
                            let placeholder = createPlaceholderModel()
                            lauraEntity = placeholder
                            rootEntity.addChild(placeholder)
                        }
                    } else {
                        // Scene loading failed, create a placeholder
                        let placeholder = createPlaceholderModel()
                        lauraEntity = placeholder
                        rootEntity.addChild(placeholder)
                    }
                    
                    content.add(rootEntity)
                } update: { content in
                    // Update rotation when needed
                    if let scene = content.entities.first {
                        scene.transform.rotation = simd_quatf(modelRotation)
                    }
                }
                .gesture(
                    RotateGesture3D()
                        .onChanged { value in
                            modelRotation = value.rotation
                        }
                )
                .gesture(
                    SpatialTapGesture()
                        .onEnded { value in
                            let location = SIMD3<Float>(
                                Float(value.location3D.x),
                                Float(value.location3D.y),
                                Float(value.location3D.z)
                            )
                            handleModelTap(at: location)
                        }
                )
                
                // Directional labels overlay
                DirectionalLabelsView()
            }
            .frame(width: 600, height: 600)
        }
        .padding(40)
    }
    
    private func handleModelTap(at location: SIMD3<Float>) {
        // Determine which anatomical part was tapped
        // This is a simplified example - you'll customize based on your model structure
        let parts = AnatomicalPart.directionalTerminologyParts
        
        // For demo purposes, cycle through parts on tap
        if let current = selectedAnatomicalPart,
           let index = parts.firstIndex(where: { $0.id == current.id }) {
            let nextIndex = (index + 1) % parts.count
            selectedAnatomicalPart = parts[nextIndex]
        } else {
            selectedAnatomicalPart = parts.first
        }
    }
    
    private func resetView() {
        selectedAnatomicalPart = nil
        modelRotation = .identity
    }
    
    private func applyOpacityChange() {
        lauraEntity?.adjustOpacity(modelOpacity)
    }
    
    private func createPlaceholderModel() -> Entity {
        // Create a simple humanoid placeholder using basic shapes
        let root = Entity()
        root.name = "PlaceholderLaura"
        
        // Head
        let head = ModelEntity(
            mesh: .generateSphere(radius: 0.1),
            materials: [SimpleMaterial(color: .systemPink, isMetallic: false)]
        )
        head.position = [0, 0.75, 0]
        
        // Torso
        let torso = ModelEntity(
            mesh: .generateBox(size: [0.3, 0.5, 0.2]),
            materials: [SimpleMaterial(color: .systemBlue, isMetallic: false)]
        )
        torso.position = [0, 0.35, 0]
        
        // Arms
        let leftArm = ModelEntity(
            mesh: .generateBox(size: [0.08, 0.4, 0.08]),
            materials: [SimpleMaterial(color: .systemGreen, isMetallic: false)]
        )
        leftArm.position = [-0.22, 0.35, 0]
        
        let rightArm = ModelEntity(
            mesh: .generateBox(size: [0.08, 0.4, 0.08]),
            materials: [SimpleMaterial(color: .systemGreen, isMetallic: false)]
        )
        rightArm.position = [0.22, 0.35, 0]
        
        // Legs
        let leftLeg = ModelEntity(
            mesh: .generateBox(size: [0.1, 0.5, 0.1]),
            materials: [SimpleMaterial(color: .systemYellow, isMetallic: false)]
        )
        leftLeg.position = [-0.08, -0.15, 0]
        
        let rightLeg = ModelEntity(
            mesh: .generateBox(size: [0.1, 0.5, 0.1]),
            materials: [SimpleMaterial(color: .systemYellow, isMetallic: false)]
        )
        rightLeg.position = [0.08, -0.15, 0]
        
        // Add all parts to root
        root.addChild(head)
        root.addChild(torso)
        root.addChild(leftArm)
        root.addChild(rightArm)
        root.addChild(leftLeg)
        root.addChild(rightLeg)
        
        // Add input and collision components
        root.components.set(InputTargetComponent())
        root.components.set(CollisionComponent(shapes: [.generateBox(size: [0.4, 1.8, 0.4])]))
        
        return root
    }
}

// MARK: - Anatomical Info View
struct AnatomicalInfoView: View {
    let part: AnatomicalPart
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(part.name)
                .font(.title2)
                .fontWeight(.semibold)
            
            Text(part.definition)
                .font(.body)
            
            if !part.examples.isEmpty {
                Divider()
                
                Text("Examples:")
                    .font(.headline)
                    .padding(.top, 8)
                
                ForEach(part.examples, id: \.self) { example in
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: "arrow.right.circle.fill")
                            .foregroundStyle(.blue)
                        Text(example)
                            .font(.subheadline)
                    }
                }
            }
            
            if let opposite = part.oppositeTerm {
                Divider()
                
                HStack {
                    Text("Opposite:")
                        .font(.headline)
                    Text(opposite)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .transition(.opacity.combined(with: .scale))
        .animation(.easeInOut, value: part.id)
    }
}

// MARK: - Lesson Overview View
struct LessonOverviewView: View {
    let lesson: AnatomyLesson
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Overview")
                .font(.headline)
            
            Text(lesson.description)
                .font(.body)
            
            Divider()
            
            Text("Tap on the model to explore anatomical terms")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.top, 8)
            
            Text("Rotate the model using the gesture")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Directional Labels View
struct DirectionalLabelsView: View {
    var body: some View {
        ZStack {
            // Anterior
            VStack {
                Spacer()
                Text("Anterior (Front)")
                    .font(.caption)
                    .fontWeight(.medium)
                    .padding(8)
                    .background(.ultraThinMaterial, in: Capsule())
                Spacer()
            }
            
            // Superior/Inferior labels on sides
            HStack {
                Spacer()
                
                VStack {
                    Text("Superior (Top)")
                        .font(.caption)
                        .fontWeight(.medium)
                        .padding(8)
                        .background(.ultraThinMaterial, in: Capsule())
                    
                    Spacer()
                    
                    Text("Inferior (Bottom)")
                        .font(.caption)
                        .fontWeight(.medium)
                        .padding(8)
                        .background(.ultraThinMaterial, in: Capsule())
                }
                
                Spacer()
            }
        }
        .padding()
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
}
