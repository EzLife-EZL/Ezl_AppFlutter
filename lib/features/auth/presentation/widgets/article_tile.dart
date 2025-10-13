import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../services/entities/article.dart';

class ArticleWidget extends StatelessWidget {
  final ArticleEntity? article;

  const ArticleWidget({
    Key? key,
    this.article,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      height: 110,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildImage(context),        
            const SizedBox(width: 10),
            _buildTitleAndDescription(), 
          ],
        ),
      ),
    );
  }

  // image
  Widget _buildImage(BuildContext context) {
    const double imageSize = 86;

    return CachedNetworkImage(
      imageUrl: article?.urlToImage ?? '',
      imageBuilder: (context, imageProvider) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: imageSize,
          height: imageSize,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.05),
            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
          ),
        ),
      ),
      progressIndicatorBuilder: (context, url, progress) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: imageSize,
          height: imageSize,
          color: Colors.black.withOpacity(0.05),
          alignment: Alignment.center,
          child: const CupertinoActivityIndicator(),
        ),
      ),
      errorWidget: (context, url, error) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: imageSize,
          height: imageSize,
          color: Colors.black.withOpacity(0.05),
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image, color: Colors.grey),
        ),
      ),
    );
  }
  // ===== TITLE & DESCRIPTION & DATETIME =====
  Widget _buildTitleAndDescription() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            article?.title ?? 'No title available',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 13,
              fontWeight: FontWeight.w700,
              height: 1.2,
              color: Colors.black87,
            ),
          ),

          // Description
          Text(
            article?.description ?? 'No description available',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 11,
              color: Colors.black54,
              height: 1.25,
            ),
          ),

          // Datetime
          Row(
            children: [
              const Icon(Icons.trending_up, size: 16, color: Colors.black45),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  article?.publishedAt ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 6,
                    color: Colors.black45,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
