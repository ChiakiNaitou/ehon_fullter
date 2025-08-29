import 'package:flutter/material.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/gestures.dart';
import 'package:ehon_app/drawing_painter.dart';

class DrawingPage extends StatefulWidget {
  final String backgroundImage;

  const DrawingPage({Key? key, required this.backgroundImage})
    : super(key: key);

  @override
  _DrawingPageState createState() => _DrawingPageState();
}

class _DrawingPageState extends State<DrawingPage>
    with TickerProviderStateMixin {
  List<Offset?> points = [];
  late String? selectedBackground;
  bool showActionButtons = false;
  bool showModifierButtons = false;
  String? selectedAction;
  String? selectedModifier;
  late AnimationController _controller;
  late Animation<double> _jumpAnimation;
  double offsetY = 0;
  double offsetX = 0;

  @override
  void initState() {
    super.initState();
    selectedBackground = widget.backgroundImage;

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _jumpAnimation =
        TweenSequence([
          TweenSequenceItem(tween: Tween(begin: 0.0, end: -200.0), weight: 0.5),
          TweenSequenceItem(tween: Tween(begin: -200.0, end: 0.0), weight: 4.0),
        ]).animate(_controller)..addListener(() {
          if (selectedAction == 'ジャンプ') {
            setState(() {
              offsetY = _jumpAnimation.value;
            });
          }
        });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    RenderBox? renderBox = context.findRenderObject() as RenderBox?;
    Offset? localPosition =
        renderBox?.globalToLocal(details.globalPosition) ?? Offset.zero;
    setState(() {
      points.add(localPosition);
    });
  }

  void _onPanEnd(DragEndDetails details) {
    setState(() {
      points.add(null);
    });
  }

  void _runAnimation(String action, [String? modifier]) {
    setState(() {
      selectedAction = action;
      showModifierButtons = true;
      selectedModifier = modifier;
    });

    // 修飾語で速度を調整
    int durationMs = 600;
    if (modifier == 'はやく') durationMs = 300;
    if (modifier == 'おそく') durationMs = 1000;
    if (modifier == 'たかく' && action == 'ジャンプ') durationMs = 800;

    _controller.duration = Duration(milliseconds: durationMs);

    if (action == 'ジャンプ') {
      _controller.forward(from: 0);
    } else if (action == '歩く') {
      // 左右に揺れる歩行アニメーション
      _controller.reset();
      _controller.addListener(() {
        setState(() {
          offsetX = 20 * (_controller.value * 2 - 1); // -20〜+20を繰り返す
        });
      });
      _controller.repeat(reverse: true);

      // 歩行アニメーションを自動停止（例：4回分）
      Future.delayed(Duration(milliseconds: durationMs * 2), () {
        _controller.stop();
        setState(() {
          offsetX = 0;
        });
      });
    } else if (action == '倒れる') {
      // 下に倒れる（Y軸に一度だけ）
      _controller.reset();
      _controller.addListener(() {
        setState(() {
          offsetY = _controller.value * 80; // 下に最大80動く
        });
      });
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('描画画面')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 500,
              child: Stack(
                children: [
                  if (selectedBackground != null)
                    Center(
                      child: SizedBox(
                        width: 600,
                        height: 600,
                        child: Image.asset(
                          'assets/images/${selectedBackground!}',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                  Positioned.fill(
                    child: GestureDetector(
                      onPanUpdate: _onPanUpdate,
                      onPanEnd: _onPanEnd,
                      child: CustomPaint(
                        painter: DrawingPainter(points, offsetY, offsetX),
                        size: Size.infinite,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16), // 描画とボタンの間の余白
            if (showActionButtons)
              Wrap(
                spacing: 16,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => _runAnimation('歩く'),
                    child: const Text('歩く'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(120, 60),
                      textStyle: TextStyle(fontSize: 20),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _runAnimation('ジャンプ'),
                    child: const Text('ジャンプ'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(120, 60),
                      textStyle: TextStyle(fontSize: 20),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _runAnimation('倒れる'),
                    child: const Text('倒れる'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(120, 60),
                      textStyle: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 12),
            if (showModifierButtons)
              Wrap(
                spacing: 16,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => _runAnimation(selectedAction!, 'はやく'),
                    child: const Text('はやく'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(120, 60),
                      textStyle: TextStyle(fontSize: 20),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _runAnimation(selectedAction!, 'おそく'),
                    child: const Text('おそく'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(120, 60),
                      textStyle: TextStyle(fontSize: 20),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _runAnimation(selectedAction!, 'たかく'),
                    child: const Text('たかく'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(120, 60),
                      textStyle: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (!showActionButtons) {
                  setState(() {
                    showActionButtons = true;
                    selectedBackground = null;
                  });
                } else {
                  setState(() {
                    selectedBackground = null; // 背景画像を非表示に
                  });

                  await Future.delayed(Duration(milliseconds: 300));

                  // 次の画面へ
                  if (mounted) {
                    Navigator.pushReplacementNamed(context, '/destination');
                  }
                }
              },
              child: Text(showActionButtons ? '完了して目的地選択へ' : '完了'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(240, 60),
                textStyle: TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
