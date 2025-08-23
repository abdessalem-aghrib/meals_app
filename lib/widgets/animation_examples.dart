import 'package:flutter/material.dart';

class AnimationExamplesScreen extends StatefulWidget {
  const AnimationExamplesScreen({super.key});

  @override
  State<AnimationExamplesScreen> createState() =>
      _AnimationExamplesScreenState();
}

class _AnimationExamplesScreenState extends State<AnimationExamplesScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _rotateController;
  late AnimationController _combinedController;

  bool _isExpanded = false;

  // Add these with your other state variables
  int _currentSwitcherIndex = 0;
  final List<Widget> _switcherWidgets = [
    Container(
      key: const ValueKey(1),
      width: 100,
      height: 100,
      color: Colors.blue,
      child: const Center(
        child: Text(
          'First',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
    ),
    Container(
      key: const ValueKey(2),
      width: 120,
      height: 80,
      color: Colors.green,
      child: const Center(
        child: Text(
          'Second',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
    ),
    Container(
      key: const ValueKey(3),
      width: 80,
      height: 120,
      color: Colors.orange,
      child: const Center(
        child: Text(
          'Third',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _combinedController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // Start some animations automatically
    _slideController.forward();
    _fadeController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    _scaleController.dispose();
    _rotateController.dispose();
    _combinedController.dispose();
    super.dispose();
  }

  void _resetAnimation(AnimationController controller) {
    controller.reset();
    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Animation Examples')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Example 1: SlideTransition (Original)
            _buildExampleCard(
              title: '1. Slide Transition',
              description: 'Slides up from bottom',
              controller: _slideController,
              child: AnimatedBuilder(
                animation: _slideController,
                builder: (context, child) => SlideTransition(
                  position:
                      Tween(
                        begin: const Offset(0, 0.5),
                        end: const Offset(0, 0),
                      ).animate(
                        CurvedAnimation(
                          parent: _slideController,
                          curve: Curves.easeInOut,
                        ),
                      ),
                  child: child,
                ),
                child: const FlutterLogo(size: 80),
              ),
            ),

            const SizedBox(height: 20),

            // Example 2: FadeTransition
            _buildExampleCard(
              title: '2. Fade Transition',
              description: 'Fades in smoothly',
              controller: _fadeController,
              child: AnimatedBuilder(
                animation: _fadeController,
                builder: (context, child) => FadeTransition(
                  opacity: Tween(begin: 0.0, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _fadeController,
                      curve: Curves.easeOut,
                    ),
                  ),
                  child: child,
                ),
                child: const FlutterLogo(size: 80),
              ),
            ),

            const SizedBox(height: 20),

            // Example 3: ScaleTransition
            _buildExampleCard(
              title: '3. Scale Transition',
              description: 'Pulse effect with bounce',
              controller: _scaleController,
              child: AnimatedBuilder(
                animation: _scaleController,
                builder: (context, child) => ScaleTransition(
                  scale: Tween(begin: 0.5, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _scaleController,
                      curve: Curves.elasticOut,
                    ),
                  ),
                  child: child,
                ),
                child: const Icon(Icons.notifications, size: 64),
              ),
            ),

            const SizedBox(height: 20),

            // Example 4: RotationTransition
            _buildExampleCard(
              title: '4. Rotation Transition',
              description: '360 degree spin',
              controller: _rotateController,
              child: AnimatedBuilder(
                animation: _rotateController,
                builder: (context, child) => RotationTransition(
                  turns: Tween(begin: 0.0, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _rotateController,
                      curve: Curves.linear,
                    ),
                  ),
                  child: child,
                ),
                child: const Icon(Icons.refresh, size: 64),
              ),
            ),

            const SizedBox(height: 20),

            // Example 5: Combined Animations
            _buildExampleCard(
              title: '5. Combined Slide + Fade',
              description: 'Slides up while fading in',
              controller: _combinedController,
              child: AnimatedBuilder(
                animation: _combinedController,
                builder: (context, child) {
                  final slideAnimation =
                      Tween(
                        begin: const Offset(0, 0.5),
                        end: const Offset(0, 0),
                      ).animate(
                        CurvedAnimation(
                          parent: _combinedController,
                          curve: Curves.easeOut,
                        ),
                      );

                  final fadeAnimation = Tween(begin: 0.0, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _combinedController,
                      curve: Curves.easeOut,
                    ),
                  );

                  return SlideTransition(
                    position: slideAnimation,
                    child: FadeTransition(opacity: fadeAnimation, child: child),
                  );
                },
                child: Text(
                  'Hello Flutter!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Example 6: AnimatedContainer
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '6. AnimatedContainer',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tap to expand/shrink - changes size and color automatically',
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isExpanded = !_isExpanded;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 1000),
                        curve: Curves.easeInOut,
                        width: _isExpanded ? 200 : 100,
                        height: _isExpanded ? 200 : 100,
                        decoration: BoxDecoration(
                          color: _isExpanded ? Colors.blue : Colors.red,
                          borderRadius: BorderRadius.circular(
                            _isExpanded ? 20 : 50,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            _isExpanded ? 'Big' : 'Small',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _isExpanded = !_isExpanded;
                        });
                      },
                      child: Text(_isExpanded ? 'Shrink' : 'Expand'),
                    ),
                  ],
                ),
              ),
            ),

            // Example 7: AnimatedSwitcher
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '7. AnimatedSwitcher',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tap to switch between widgets with cross-fade animation',
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _currentSwitcherIndex =
                              (_currentSwitcherIndex + 1) %
                              _switcherWidgets.length;
                        });
                      },
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        transitionBuilder:
                            (Widget child, Animation<double> animation) {
                              return RotationTransition(
                                turns: animation,
                                child: FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                              );
                            },
                        child: _switcherWidgets[_currentSwitcherIndex],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _currentSwitcherIndex =
                              (_currentSwitcherIndex + 1) %
                              _switcherWidgets.length;
                        });
                      },
                      child: const Text('Switch Widget'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleCard({
    required String title,
    required String description,
    required AnimationController controller,
    required Widget child,
  }) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(description, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            Center(child: child),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () => _resetAnimation(controller),
                  child: const Text('Restart'),
                ),
                ElevatedButton(
                  onPressed: () => controller.repeat(reverse: true),
                  child: const Text('Loop'),
                ),
                ElevatedButton(
                  onPressed: () => controller.stop(),
                  child: const Text('Stop'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
