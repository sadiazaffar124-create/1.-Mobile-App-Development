
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OverlaysDemoScreen extends StatefulWidget {
  const OverlaysDemoScreen({super.key});

  @override
  State<OverlaysDemoScreen> createState() =>
      _OverlaysDemoScreenState();
}

class _OverlaysDemoScreenState extends State<OverlaysDemoScreen> {
  OverlayEntry? _overlayEntry;

  _showOverlay() {
    _overlayEntry = null;

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: 80,
          left: 20,
          child: Material(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                children: [
                  const Text(
                    'This is an overlay',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'This overlay is displayed above the existing screen.',
                    style: TextStyle(fontSize: 16),
                  ),
                  ElevatedButton(
                    child: const Text('Close Overlay'),
                    onPressed: () {
                      _overlayEntry?.remove();
                      _overlayEntry = null;
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Overlays Demo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                var response = await showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (context) {
                    return CupertinoAlertDialog(
                      title: const Text("Delete Item"),
                      content: const Text(
                        "Are you sure, you want to delete this item?",
                      ),
                      actions: [
                        TextButton(
                          child: const Text("Cancel"),
                          onPressed: () {
                            Navigator.of(context).pop(false);
                          },
                        ),
                        TextButton(
                          child: const Text("Delete"),
                          onPressed: () {
                            Navigator.of(context).pop(true);
                          },
                        ),
                      ],
                    );
                  },
                );

                if (!mounted) return;

                if (response == true) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Item deleted"),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Item not deleted"),
                    ),
                  );
                }
              },
              child: const Text('Show Overlay Dialog'),
            ),

            ElevatedButton(
              child: const Text('Show Custom Dialog'),
              onPressed: () {
                Platform.isIOS
                    ? showCupertinoDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      child: SizedBox(
                        height: 300,
                        child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.info,
                              size: 50,
                              color: Colors.blue,
                            ),
                            const Text(
                              'This is a custom dialog',
                              style: TextStyle(fontSize: 18),
                            ),
                            const Text(
                              'You can put any content here, including images, text, and buttons.',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('Close'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('Perform Action'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
                    : showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      child: SizedBox(
                        height: 300,
                        child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.info,
                              size: 50,
                              color: Colors.blue,
                            ),
                            const Text(
                              'This is a custom dialog',
                              style: TextStyle(fontSize: 18),
                            ),
                            const Text(
                              'You can put any content here, including images, text, and buttons.',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('Close'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                // Perform some action
                                Navigator.of(context).pop();
                              },
                              child: const Text('Perform Action'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return SizedBox(
                      height: 300,
                      child: Column(
                        children: [
                          const ListTile(
                            title: Text("Edit"),
                            trailing: Icon(Icons.edit),
                          ),
                          const ListTile(
                            title: Text("Delete"),
                            trailing: Icon(Icons.delete),
                          ),
                          const ListTile(
                            title: Text("Favorite"),
                            trailing: Icon(Icons.favorite),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: const Text("Show BottomSheet"),
            ),

            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  enableDrag: true,
                  showDragHandle: true,
                  isScrollControlled: true,
                  isDismissible: true,
                  context: context,
                  builder: (context) {
                    return DraggableScrollableSheet(
                      initialChildSize: 0.5,
                      minChildSize: 0.3,
                      maxChildSize: 0.8,
                      expand: false,
                      snap: true,
                      snapSizes: const [0.3, 0.5, 0.8],
                      builder: (context, scrollController) {
                        return Container(
                          color: Colors.amber,
                          child: ListView.builder(
                            controller: scrollController,
                            padding: EdgeInsets.zero,
                            itemCount: 30,
                            itemBuilder: (context, index) {
                              return ListTile(
                                visualDensity:
                                const VisualDensity(vertical: -2),
                                title: Text("Item $index"),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                );
              },
              child: const Text("Show Draggable BottomSheet"),
            ),

            ElevatedButton(
              onPressed: () {
                _showOverlay();
              },
              child: const Text('Show Overlay'),
            ),
          ],
        ),
      ),
    );
  }
}

class OverlayDemo extends StatefulWidget {
  const OverlayDemo({super.key});

  @override
  State<OverlayDemo> createState() => _OverlayDemoState();
}

class _OverlayDemoState extends State<OverlayDemo> {
  OverlayEntry? _overlayEntry;

  void _showOverlay() {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: 150,
          left: 30,
          right: 30,
          child: Material(
            elevation: 10,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Overlay Example',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'This widget is displayed above '
                        'the existing screen.',
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _removeOverlay,
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Overlay Demo'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: _showOverlay,
          child: const Text('Show Overlay'),
        ),
      ),
    );
  }
}
