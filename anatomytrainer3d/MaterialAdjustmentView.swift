//
//  MaterialAdjustmentView.swift
//  anatomytrainer3d
//
//  Created by Eric M. Baumel on 4/25/26.
//

import SwiftUI
import RealityKit
import RealityKitContent

/// A view for adjusting material properties of 3D models
struct MaterialAdjustmentView: View {
    @Binding var entity: Entity?
    
    @State private var opacity: Float = 1.0
    @State private var metallic: Float = 0.0
    @State private var roughness: Float = 0.5
    @State private var selectedMaterialIndex = 0
    @State private var materials: [RealityKit.Material] = []
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Material Properties")
                .font(.headline)
            
            if !materials.isEmpty {
                // Material selector
                if materials.count > 1 {
                    Picker("Material", selection: $selectedMaterialIndex) {
                        ForEach(0..<materials.count, id: \.self) { index in
                            Text("Material \(index + 1)")
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        // Opacity control
                        materialSlider(
                            label: "Opacity",
                            value: $opacity,
                            range: 0.1...1.0,
                            formatString: "%.0f%%",
                            multiplier: 100
                        )
                        
                        // Metallic control
                        materialSlider(
                            label: "Metallic",
                            value: $metallic,
                            range: 0.0...1.0,
                            formatString: "%.2f",
                            multiplier: 1
                        )
                        
                        // Roughness control
                        materialSlider(
                            label: "Roughness",
                            value: $roughness,
                            range: 0.0...1.0,
                            formatString: "%.2f",
                            multiplier: 1
                        )
                    }
                }
                
                Divider()
                
                // Material presets
                VStack(alignment: .leading, spacing: 8) {
                    Text("Presets")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    HStack(spacing: 8) {
                        presetButton("Skin", metallic: 0.0, roughness: 0.6)
                        presetButton("Bone", metallic: 0.1, roughness: 0.4)
                        presetButton("Muscle", metallic: 0.0, roughness: 0.7)
                    }
                    
                    HStack(spacing: 8) {
                        presetButton("Organ", metallic: 0.05, roughness: 0.5)
                        presetButton("X-Ray", metallic: 0.0, roughness: 0.2, opacity: 0.3)
                    }
                }
                
                Divider()
                
                // Action buttons
                HStack {
                    Button("Reset") {
                        resetToDefaults()
                    }
                    .buttonStyle(.bordered)
                    
                    Spacer()
                    
                    Button("Inspect Materials") {
                        inspectMaterials()
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.small)
                }
            } else {
                ContentUnavailableView(
                    "No Materials Found",
                    systemImage: "paintbrush.pointed",
                    description: Text("Load a model to adjust its materials")
                )
            }
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
        .onChange(of: entity) { _, newEntity in
            loadMaterials(from: newEntity)
        }
        .onChange(of: opacity) { _, _ in applyChanges() }
        .onChange(of: metallic) { _, _ in applyChanges() }
        .onChange(of: roughness) { _, _ in applyChanges() }
        .onAppear {
            loadMaterials(from: entity)
        }
    }
    
    // MARK: - Helper Views
    
    @ViewBuilder
    private func materialSlider(
        label: String,
        value: Binding<Float>,
        range: ClosedRange<Float>,
        formatString: String,
        multiplier: Float
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(label)
                    .font(.subheadline)
                Spacer()
                Text(String(format: formatString, value.wrappedValue * multiplier))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
            
            Slider(value: value, in: range)
                .tint(.blue)
        }
        .padding(.vertical, 4)
    }
    
    @ViewBuilder
    private func presetButton(_ name: String, metallic: Float, roughness: Float, opacity: Float = 1.0) -> some View {
        Button(name) {
            applyPreset(metallic: metallic, roughness: roughness, opacity: opacity)
        }
        .buttonStyle(.bordered)
        .controlSize(.small)
    }
    
    // MARK: - Material Operations
    
    private func loadMaterials(from entity: Entity?) {
        guard let entity = entity else {
            materials = []
            return
        }
        
        materials = entity.getAllMaterials()
        
        // Load current values from first material if available
        if let firstMaterial = materials.first as? PhysicallyBasedMaterial {
            metallic = firstMaterial.metallic.scale
            roughness = firstMaterial.roughness.scale
        }
    }
    
    private func applyChanges() {
        guard let entity = entity else { return }
        
        entity.adjustOpacity(opacity)
        applyPBRProperties(to: entity)
    }
    
    private func applyPBRProperties(to entity: Entity) {
        if var modelComponent = entity.components[ModelComponent.self] {
            modelComponent.materials = modelComponent.materials.map { material in
                if var pbr = material as? PhysicallyBasedMaterial {
                    pbr.metallic = .init(floatLiteral: metallic)
                    pbr.roughness = .init(floatLiteral: roughness)
                    return pbr
                }
                return material
            }
            entity.components[ModelComponent.self] = modelComponent
        }
        
        // Apply to children recursively
        for child in entity.children {
            applyPBRProperties(to: child)
        }
    }
    
    private func applyPreset(metallic: Float, roughness: Float, opacity: Float) {
        self.metallic = metallic
        self.roughness = roughness
        self.opacity = opacity
        applyChanges()
    }
    
    private func resetToDefaults() {
        opacity = 1.0
        metallic = 0.0
        roughness = 0.5
        applyChanges()
    }
    
    private func inspectMaterials() {
        guard let entity = entity else { return }
        let allMaterials = entity.getAllMaterials()
        
        print("🎨 Material Inspection:")
        print("Total materials found: \(allMaterials.count)")
        
        for (index, material) in allMaterials.enumerated() {
            print("\n--- Material \(index + 1) ---")
            print("Type: \(type(of: material))")
            
            if let pbr = material as? PhysicallyBasedMaterial {
                print("Metallic: \(pbr.metallic.scale)")
                print("Roughness: \(pbr.roughness.scale)")
                print("Base color tint: \(pbr.baseColor.tint)")
                print("Has texture: \(pbr.baseColor.texture != nil)")
            }
        }
    }
}

#Preview {
    MaterialAdjustmentView(entity: .constant(nil))
        .frame(width: 350)
}
