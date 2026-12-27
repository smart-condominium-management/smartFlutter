import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_condo_mang/features/authentication/presentation/providers/auth_user_provider.dart';

import '../../../../core/network/socket_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/lost_found_repository.dart';
import '../../data/models/lost_found_item.dart';
import '../providers/lost_found_provider.dart';

class LostFoundChatPage extends ConsumerStatefulWidget {
  const LostFoundChatPage({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<LostFoundChatPage> createState() => _LostFoundChatPageState();
}

class _LostFoundChatPageState extends ConsumerState<LostFoundChatPage> {
  final TextEditingController _messageController = TextEditingController();

  bool _sending = false;
  ChatMessage? _replyingTo;

  late final VoidCallback _removeSocketListener;

  @override
  void initState() {
    super.initState();

    _removeSocketListener = ref.read(socketServiceProvider).onEvent(
      SocketEvents.chatMessage,
      (_) {
        if (mounted) {
          ref.invalidate(condoChatMessagesProvider);
        }
      },
    );
  }

  @override
  void dispose() {
    _removeSocketListener();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final l10n = AppLocalizations.of(context);
    final content = _messageController.text.trim();

    if (content.isEmpty || _sending) return;

    setState(() => _sending = true);

    try {
      await ref
          .read(lostFoundRepositoryProvider)
          .sendChatMessage(
            content: content,
            replyToId: _replyingTo?.id,
            lostFoundId: widget.itemId,
          );

      if (!mounted) return;

      _messageController.clear();

      setState(() {
        _replyingTo = null;
      });

      ref.invalidate(condoChatMessagesProvider);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.lostFoundChatSendError)),
      );
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final messagesAsync = ref.watch(condoChatMessagesProvider);
    final itemsAsync = ref.watch(lostFoundListProvider);
    final currentUser = ref.watch(authUserProvider);

    final itemsById = itemsAsync.maybeWhen(
      data: (items) => {for (final item in items) item.id: item},
      orElse: () => <String, LostFoundItem>{},
    );

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.lostFoundChatTitle),
            Text(
              l10n.lostFoundChatSubtitle,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: messagesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l10n.lostFoundChatLoadError),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        ref.invalidate(condoChatMessagesProvider);
                      },
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
              data: (messages) {
                if (messages.isEmpty) {
                  return Center(
                    child: Text(
                      l10n.lostFoundChatEmpty,
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                final orderedMessages = [...messages];

                orderedMessages.sort((a, b) {
                  if (a.createdAt == null || b.createdAt == null) {
                    return 0;
                  }
                  return a.createdAt!.compareTo(b.createdAt!);
                });

                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                  itemCount: orderedMessages.length,
                  itemBuilder: (context, index) {
                    final message =
                        orderedMessages[orderedMessages.length - 1 - index];

                    final relatedItem = message.lostFoundId == null
                        ? null
                        : itemsById[message.lostFoundId];

                    final originalMessage = message.replyToId == null
                        ? null
                        : _findMessage(orderedMessages, message.replyToId!);

                    final isMine =
                        currentUser != null &&
                        message.senderId == currentUser.id;

                    return _MessageBubble(
                      message: message,
                      relatedItem: relatedItem,
                      originalMessage: originalMessage,
                      isMine: isMine,
                      onReply: () {
                        setState(() {
                          _replyingTo = message;
                        });
                      },
                    );
                  },
                );
              },
            ),
          ),

          const Divider(height: 1),

          if (_replyingTo != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: Row(
                children: [
                  const Icon(Icons.reply, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.lostFoundChatReplyingTo(
                            _replyingTo!.senderName ??
                                l10n.lostFoundChatUnknownResident,
                          ),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          _replyingTo!.content,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() => _replyingTo = null);
                    },
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      minLines: 1,
                      maxLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: l10n.lostFoundChatWriteMessage,
                        filled: true,
                        fillColor: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _sending ? null : _sendMessage,
                    icon: _sending
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  ChatMessage? _findMessage(List<ChatMessage> messages, String id) {
    for (final message in messages) {
      if (message.id == id) return message;
    }
    return null;
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.relatedItem,
    required this.originalMessage,
    required this.isMine,
    required this.onReply,
  });

  final ChatMessage message;
  final LostFoundItem? relatedItem;
  final ChatMessage? originalMessage;
  final bool isMine;
  final VoidCallback onReply;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final bubbleColor = isMine
        ? colors.primaryContainer
        : colors.surfaceContainerHighest;

    final textColor = isMine ? colors.onPrimaryContainer : colors.onSurface;

    final time = message.createdAt == null
        ? ''
        : TimeOfDay.fromDateTime(message.createdAt!.toLocal()).format(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Align(
        alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.82,
          ),
          child: Column(
            crossAxisAlignment: isMine
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  isMine
                      ? l10n.lostFoundChatYou
                      : message.senderName ??
                          l10n.lostFoundChatUnknownResident,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: bubbleColor,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(16),
                    topRight: const Radius.circular(16),
                    bottomLeft: Radius.circular(isMine ? 16 : 4),
                    bottomRight: Radius.circular(isMine ? 4 : 16),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (message.lostFoundId == null)
                      Text(
                        l10n.lostFoundChatGeneral,
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      )
                    else if (relatedItem != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(9),
                        margin: const EdgeInsets.only(bottom: 9),
                        decoration: BoxDecoration(
                          color: colors.surface.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              relatedItem!.type.toUpperCase() == 'FOUND'
                                  ? l10n.lostFoundChatFoundItem
                                  : l10n.lostFoundChatLostItem,
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              relatedItem!.title,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      Text(
                        l10n.lostFoundChatRelatedUnavailable,
                        style: theme.textTheme.labelSmall,
                      ),

                    if (originalMessage != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(9),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: colors.surface.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(7),
                          border: Border(
                            left: BorderSide(color: colors.primary, width: 3),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              originalMessage!.senderName ??
                                  l10n.lostFoundChatUnknownResident,
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colors.primary,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              originalMessage!.content,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                    Text(
                      message.content,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          time,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: textColor.withValues(alpha: 0.7),
                          ),
                        ),
                        const SizedBox(width: 5),
                        InkWell(
                          onTap: onReply,
                          child: Icon(
                            Icons.reply,
                            size: 17,
                            color: textColor.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}