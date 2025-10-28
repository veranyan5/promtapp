typedef VoidCallback = void Function();

extension SingleTap on VoidCallback {
  static bool _isTapped = false;

  VoidCallback get singleTap {
    return () {
      if (_isTapped) return;
      _isTapped = true;

      this();

      Future.delayed(const Duration(milliseconds: 500), () {
        _isTapped = false;
      });
    };
  }
}

extension SingleTapWithArg<T> on void Function(T) {
  static bool _isTapped = false;

  VoidCallback singleTapWith(T arg) {
    return () {
      if (_isTapped) return;
      _isTapped = true;

      this(arg);

      Future.delayed(const Duration(milliseconds: 500), () {
        _isTapped = false;
      });
    };
  }

  VoidCallback singleTap(T arg) {
    return singleTapWith(arg);
  }
}
