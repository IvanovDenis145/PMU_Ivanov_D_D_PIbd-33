part of 'home_page.dart';

class _Card extends StatefulWidget {
  final String title;
  final String description;
  final String imageUrl;
  final IconData icon;
  final void Function(String title, bool isLiked)? onLike;
  final VoidCallback? onTap;

  const _Card(
      this.title,
      this.description,
      this.imageUrl,
      {this.icon = Icons.ac_unit_outlined,
        this.onLike,
        this.onTap}
      );

  factory _Card.fromData(CardData data, {
    void Function(String title, bool isLiked)? onLike, VoidCallback? onTap
  }) => _Card(
    data.title, data.description, data.imageUrl, icon: data.icon, onLike: onLike, onTap: onTap,
  );

  @override
  State<_Card> createState() => _CardState();
}

class _CardState extends State<_Card> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: SizedBox(
          height: 120, // Фиксированная высота
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Картинка
              Container(
                width: 100,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                  image: DecorationImage(
                    image: NetworkImage(widget.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Текстовая информация
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Заголовок
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      // Описание
                      Expanded(
                        child: Text(
                          widget.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      // Кнопка лайка
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              isLiked = !isLiked;
                            });
                            widget.onLike?.call(widget.title, isLiked);
                          },
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: isLiked
                                ? const Icon(
                              Icons.favorite,
                              color: Colors.redAccent,
                              key: ValueKey<int>(0),
                            ) : const Icon(
                              Icons.favorite_border,
                              key: ValueKey<int>(1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}