class RectangleShape {
  double width = 0.0;
  double height = 0.0;

  RectangleShape(this.width, this.height) {
    if (width <= 0 || height <= 0) {
      throw ArgumentError('Width and height must > 0');
    }
  }

  double area() {
    return width * height;
  }
}

