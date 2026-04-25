# AnatomyTrainer3D — Claude CoWork

## What this is
visionOS app that teaches human anatomy through interactive 3D models on Apple Vision Pro. Initial lesson covers anatomical directional terminology (anterior/posterior, superior/inferior, etc.) with a 3D body model the user can rotate and tap to explore terms.

## Stack
- visionOS 26+ (Swift 6.2, SwiftUI + RealityKit)
- `RealityKitContent` package — Reality Composer Pro scenes live in `Packages/RealityKitContent/Sources/RealityKitContent/RealityKitContent.rkassets/`
- 3D assets: USDC/USDZ format (Laura_01.usdc is the base human model, at repo root alongside `textures/`)
- No backend, no Firebase, no authentication — local-only educational app

## Architecture
- `AnatomicalPart` — data model for a term (name, definition, examples, opposite term); static collections per lesson
- `AnatomyLesson` — groups parts with a lesson ID, title, and description; `allLessons` is the master list
- `ContentView` — two-panel layout: left info panel (350pt) + center RealityView (600×600); `selectedAnatomicalPart` drives the info panel
- `RealityKitContent.swift` — thin wrapper exposing `realityKitContentBundle`

## Key patterns
- New lessons: add a `static let` to `AnatomyLesson` and append to `allLessons`
- New anatomical parts: add to the relevant `static let` collection in `AnatomicalPart`
- 3D scene interaction: `InputTargetComponent` + `CollisionComponent` on scene root; tap handled in `handleModelTap(at:)`

## visionOS conventions
- Use `glassBackgroundEffect()` for floating panels
- `RotateGesture3D` and `SpatialTapGesture` for 3D interaction
- `RealityView` update closure syncs SwiftUI state → RealityKit transform

## Brand
Softcode Systems product. Tone for any user-facing copy: intelligent, precise, empathetic. Target audience: medical students, allied health learners, anatomy educators.

## Out of scope (do not add unless asked)
- Multiplayer or network features
- User accounts or progress sync
- In-app purchases
