import 'package:flutter/material.dart';

class AdaptivePageView extends StatefulWidget {
  final List<Widget> pages;
  final ValueChanged<int>? onPageChanged;

  const AdaptivePageView({required this.pages, this.onPageChanged, super.key});

  @override
  State<AdaptivePageView> createState() => _AdaptivePageViewState();
}

class _AdaptivePageViewState extends State<AdaptivePageView> {
  final PageController _controller = PageController();
  final List<GlobalKey> _keys = [];
  int _currentPage = 0;
  double _height = 800;

  @override
  void initState() {
    super.initState();
    _keys.addAll(List.generate(widget.pages.length, (_) => GlobalKey()));
    //WidgetsBinding.instance.addPostFrameCallback((_) => _updateHeight());
  }

  void _updateHeight() {
    if (_keys[_currentPage].currentContext == null) return;
    final context = _keys[_currentPage].currentContext!;
    final box = context.findRenderObject() as RenderBox;
    setState(() {
      _height = box.size.height;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: _height,
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.pages.length,
        physics: const ClampingScrollPhysics(),
        onPageChanged: (index) {
          setState(() => _currentPage = index);
          //_updateHeight();
          widget.onPageChanged?.call(index);
        },
        itemBuilder:
            (context, index) =>
                KeyedSubtree(key: _keys[index], child: widget.pages[index]),
      ),
    );
  }
}
