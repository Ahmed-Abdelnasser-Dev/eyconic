import 'package:eyconic/features/ai/widgets/chat_bubble/chat_bubble_model.dart';
import 'package:eyconic/features/ai/widgets/media_pool/mediapool_view.dart';
import 'package:flutter/material.dart';
import 'package:eyconic/shared/widgets/circle_icon_button/circle_icon_button.dart';
import 'package:provider/provider.dart';
import 'bottom_send_bar_viewmodel.dart';

class BottomSendBar extends StatefulWidget {
  final void Function(ChatBubbleModel?)? onSend;
  const BottomSendBar({super.key, this.onSend});

  @override
  State<BottomSendBar> createState() => _BottomSendBarState();
}

class _BottomSendBarState extends State<BottomSendBar> {
  late BottomSendBarViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = BottomSendBarViewModel();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<BottomSendBarViewModel>.value(
      value: _viewModel,
      child: Consumer<BottomSendBarViewModel>(
        builder: (context, viewModel, _) {
          const iconColor = Color(0xFF346778);
          const circleColor = Color(0x10346778);
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Show media pool above the input row
              if (viewModel.isRecording ||
                  viewModel.selectedImage != null ||
                  viewModel.hasRecording)
                MediaPoolView(
                  isRecording: viewModel.isRecording,
                  selectedImage: viewModel.selectedImage,
                  isAudioConfirmed: viewModel.hasRecording,
                  onClearImage: viewModel.removeImage,
                  onStartRecording: viewModel.startRecording,
                  onCancelRecording: viewModel.cancelRecording,
                  onConfirmRecording: viewModel.confirmRecording,
                  // Add this for removing audio
                  onRemoveAudio: viewModel.removeAudio,
                ),
              Container(
                color: Color.fromARGB(255, 99, 174, 199).withOpacity(0.1),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: CircleIconButton(
                        asset: 'assets/icons/add image.svg',
                        onTap:
                            viewModel.selectedImage == null &&
                                    viewModel.isRecording == false
                                ? viewModel.attachImage
                                : () {
                                  if (viewModel.selectedImage != null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Please remove the selected image first.',
                                        ),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                },
                        iconColor: iconColor,
                        circleColor: circleColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: CircleIconButton(
                        asset: 'assets/icons/addvoice.svg',
                        onTap:
                            viewModel.isRecording == false &&
                                    viewModel.selectedImage == null
                                ? viewModel.startRecording
                                : viewModel.cancelRecording,
                        iconColor: iconColor,
                        circleColor: circleColor,
                      ),
                    ),

                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        height: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFF346778).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: TextField(
                          controller: viewModel.controller,
                          style: const TextStyle(fontSize: 12),
                          decoration: const InputDecoration(
                            hintText: 'Leave Your Message Here',
                            hintStyle: TextStyle(
                              color: Color(0xFF346778),
                              fontSize: 12,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 0,
                            ),
                            isDense: true,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: CircleIconButton(
                        asset: 'assets/icons/send.svg',
                        onTap: () {
                          final message = viewModel.send();
                          if (message != null && widget.onSend != null) {
                            widget.onSend!(message);
                          }
                        },
                        iconColor: iconColor,
                        circleColor: circleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
