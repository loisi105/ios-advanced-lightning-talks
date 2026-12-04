# Core Image

**Team** · Andy Aziri ([@Aziri-Dev](https://github.com/Aziri-Dev)), Ademola Bello ([@AdemolaBTheG](https://github.com/AdemolaBTheG)), and Abul Sayedi ([@AbulSDL](https://github.com/AbulSDL))

[Presentation slides (PDF)](slides.pdf)

## What is it?

Core Image is Apple’s framework for processing images. You can apply one or more filters to an image and render the result when you need the pixels.

## When would you use it?

- Preview a color adjustment while someone edits a photo.
- Apply an effect to each frame of a live camera feed.

## What the demo shows

FilterLab opens with a sunset landscape. Drag the intensity slider from 0% to 100% and watch the teal foreground turn brown. Drag it back to 0% to restore the original colors. Each slider update sets the intensity of `CIFilter.sepiaTone()`, then uses a shared `CIContext` to render the preview.

## How to run it

1. Open [FilterLab.xcodeproj](Demo/FilterLab.xcodeproj) in Xcode.
2. Select the **FilterLab** scheme and an iPhone simulator running iOS 17 or later.
3. Press **Run** (⌘R).

Tested with Xcode 27.2 on iPhone simulators running iOS 26.3 and 27.2. The simulator and the bundled image are all you need.

## What was hard?

Working out which image to feed back into the filter matters when you drag the slider backward. Using the last preview as the next input would apply sepia repeatedly. FilterLab keeps the original `CIImage` and renders from it at every intensity, so moving back to 0% restores the landscape.

## Learn more

- [Apple’s Core Image documentation](https://developer.apple.com/documentation/coreimage)
- [Optimize the Core Image pipeline for your video app (WWDC20)](https://developer.apple.com/videos/play/wwdc2020/10008/)
