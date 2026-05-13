# Image Optimizer - Bash

Small Bash script that optimizes images for the web by resizing, compressing, stripping metadata, and converting them to a chosen output format using ImageMagick.

## Requirements

- Bash
- [ImageMagick](https://imagemagick.org/) 7 or later

The script uses the `magick` command, so ImageMagick must be installed and available in your terminal.

## What It Does

The script was mainly intended for web projects, especially for converting `jpg` or `png` images into `webp` to reduce file size and improve performance.

When you run the script, it:

- Lists the images detected in the current directory
- Lets you choose a maximum output size
- Lets you choose an output quality level
- Lets you choose an output format such as `webp`, `jpg`, or `png`
- Lets you limit processing to specific source file extensions
- Creates optimized copies with metadata stripped

Default values:

- Size: `1600x1600`
- Quality: `80`
- Output format: `webp`

## Usage

You can use the script in two ways:

### 1. Simple Usage

Place `img-opt.sh` in the same directory as the images you want to optimize, open a terminal in that directory, and run:

```bash
bash img-opt.sh
```

### 2. Keep the Script Anywhere and Add It to Your PATH

You can also keep `img-opt.sh` wherever you want and add its location to your `PATH`. Then open a terminal in the directory that contains the images and run:

```bash
img-opt.sh
```

## How It Works

The script will prompt you for:

1. Output size in pixels (`width x height`)
2. Quality percentage
3. Output extension
4. Source file format(s) to process, or Enter to apply to all

If you press Enter at the first three prompts, the default values are used.

Example:

```text
1) SIZE: Default is 1600x1600px (WxH).
2) QUALITY: Default is 80%.
3) FORMAT: Default is .webp
4) APPLY TO: jpg
```

This would process only `.jpg` files and save optimized output as `.webp`.

The input image type can be any format supported by ImageMagick.

## Demo

![Image optimizer demo](img-opt-demo.gif)

## Output

Each processed image is saved with the same base name and the selected output extension, for example `photo.jpg` -> `photo.webp`.

## Important Notes

- Run the script from the directory that contains the images you want to optimize.
- Any input format supported by ImageMagick can be used.
- It is mainly intended for web workflows such as converting `jpg` or `png` to `webp`.
- If the chosen output extension matches the original file extension, the script currently fails because it tries to write a file with the same name as the source image.

## Future Improvements

- Check whether `ImageMagick 7+` is installed before running the script.
- Automatically rename outputs when the target extension matches the original, for example by appending `_optimized`, `_copy`, or a timestamp.
