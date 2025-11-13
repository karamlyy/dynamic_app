import 'package:flutter/material.dart';

/// Renders arbitrary JSON-like data structures (Map/List/primitives) into widgets.
class DynamicJsonView extends StatelessWidget {
  const DynamicJsonView({
    super.key,
    required this.data,
  });

  final dynamic data;

  @override
  Widget build(BuildContext context) {
    return _buildNode(context, data, isRoot: true);
  }

  Widget _buildNode(BuildContext context, dynamic value, {bool isRoot = false}) {
    if (value == null) {
      return const _PrimitiveText('null', style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey));
    }
    if (value is bool) {
      return _PrimitiveChip(label: value.toString(), color: Colors.blueGrey.shade50, textColor: Colors.blueGrey.shade700);
    }
    if (value is num) {
      return _PrimitiveChip(label: value.toString(), color: Colors.indigo.shade50, textColor: Colors.indigo.shade700);
    }
    if (value is String) {
      final String trimmed = value.trim();
      final bool isImageUrl = _looksLikeImageUrl(trimmed);
      if (_looksLikeUrl(trimmed) && !isImageUrl) {
        return _UrlTile(url: trimmed);
      }
      if (isImageUrl) {
        return _ImageUrlTile(url: trimmed);
      }
      return _PrimitiveText(trimmed);
    }
    if (value is List) {
      return _buildList(context, value);
    }
    if (value is Map) {
      return _buildMap(context, value.cast<dynamic, dynamic>(), isRoot: isRoot);
    }
    return _PrimitiveText(value.toString());
  }

  Widget _buildMap(BuildContext context, Map<dynamic, dynamic> map, {required bool isRoot}) {
    final List<MapEntry<String, dynamic>> entries = map.entries
        .map((e) => MapEntry<String, dynamic>(e.key.toString(), e.value))
        .toList()
      ..sort((a, b) => a.key.toLowerCase().compareTo(b.key.toLowerCase()));

    final Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: entries.map((entry) {
        final String key = entry.key;
        final dynamic value = entry.value;
        final bool isPrimitive = value == null || value is num || value is bool || value is String;
        if (isPrimitive) {
          return _KeyValueRow(label: key, valueWidget: _buildNode(context, value));
        }
        // Nested object/list → ExpansionTile
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: Theme(
            // Make expansion tile less dense
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 12),
              childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              title: Text(key, style: const TextStyle(fontWeight: FontWeight.w600)),
              children: <Widget>[_buildNode(context, value)],
            ),
          ),
        );
      }).toList(),
    );

    if (isRoot) {
      return Padding(
        padding: const EdgeInsets.all(12),
        child: content,
      );
    }
    return content;
  }

  Widget _buildList(BuildContext context, List<dynamic> list) {
    if (list.isEmpty) {
      return const _PrimitiveText('[]', style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey));
    }

    // If list is primitive values, render as Wrap of chips.
    final bool primitivesOnly = list.every((e) => e == null || e is num || e is bool || e is String);
    if (primitivesOnly) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: list.map((e) => _buildNode(context, e)).toList(),
      );
    }

    // Otherwise render items stacked as cards.
    return Column(
      children: List<Widget>.generate(list.length, (int index) {
        final dynamic value = list[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  '#${index + 1}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                _buildNode(context, value),
              ],
            ),
          ),
        );
      }),
    );
  }

  static bool _looksLikeUrl(String s) {
    return s.startsWith('http://') || s.startsWith('https://');
  }

  static bool _looksLikeImageUrl(String s) {
    final String lower = s.toLowerCase();
    return _looksLikeUrl(lower) &&
        (lower.endsWith('.png') || lower.endsWith('.jpg') || lower.endsWith('.jpeg') || lower.endsWith('.gif') || lower.endsWith('.webp') || lower.contains('/w') && lower.endsWith('.png'));
  }
}

/// Renders responses that follow an envelope shape with keys:
/// type, title, status, messages, data
class DynamicResponseRenderer extends StatelessWidget {
  const DynamicResponseRenderer({
    super.key,
    required this.response,
  });

  final dynamic response;

  @override
  Widget build(BuildContext context) {
    if (response is Map) {
      final Map<dynamic, dynamic> map = (response as Map).cast<dynamic, dynamic>();
      final bool looksLikeEnvelope = map.containsKey('status') &&
          map.containsKey('title') &&
          map.containsKey('type') &&
          map.containsKey('data') &&
          map.containsKey('messages');

      if (looksLikeEnvelope) {
        final dynamic status = map['status'];
        final String title = map['title']?.toString() ?? '';
        final String type = map['type']?.toString() ?? '';
        final List<dynamic> messages = (map['messages'] is List) ? (map['messages'] as List) : const <dynamic>[];
        final dynamic data = map['data'];
        final Color statusColor = _statusColor(context, status);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: statusColor.withOpacity(0.15),
                    child: Text(
                      (status ?? '').toString(),
                      style: TextStyle(fontWeight: FontWeight.bold, color: statusColor),
                    ),
                  ),
                  title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(type),
                ),
              ),
              if (messages.isNotEmpty) ...<Widget>[
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Text('Messages', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        ...messages.map((m) => Text('• ${m.toString()}')),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: DynamicJsonView(data: data),
                ),
              ),
            ],
          ),
        );
      }
    }
    // Fallback to generic rendering
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: DynamicJsonView(data: response),
        ),
      ),
    );
  }

  static Color _statusColor(BuildContext context, dynamic status) {
    if (status is num) {
      final int s = status.toInt();
      if (s >= 200 && s < 300) return Colors.green;
      if (s >= 300 && s < 400) return Colors.blueGrey;
      if (s >= 400 && s < 500) return Colors.orange;
      if (s >= 500) return Colors.red;
    }
    return Theme.of(context).colorScheme.primary;
  }
}

class _KeyValueRow extends StatelessWidget {
  const _KeyValueRow({required this.label, required this.valueWidget});

  final String label;
  final Widget valueWidget;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: valueWidget),
        ],
      ),
    );
  }
}

class _PrimitiveChip extends StatelessWidget {
  const _PrimitiveChip({required this.label, required this.color, required this.textColor});

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: textColor.withOpacity(0.25)),
      ),
      child: Text(label, style: TextStyle(color: textColor)),
    );
  }
}

class _PrimitiveText extends StatelessWidget {
  const _PrimitiveText(this.text, {this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      text,
      style: style,
    );
  }
}

class _UrlTile extends StatelessWidget {
  const _UrlTile({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Icon(Icons.link, size: 18, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 6),
        Expanded(child: SelectableText(url)),
      ],
    );
  }
}

class _ImageUrlTile extends StatelessWidget {
  const _ImageUrlTile({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.network(url, fit: BoxFit.cover, errorBuilder: (context, _, __) {
            return Container(
              color: Colors.grey.shade200,
              alignment: Alignment.center,
              child: const Text('Image failed to load'),
            );
          }),
          const SizedBox(height: 4),
          Text(url, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}


