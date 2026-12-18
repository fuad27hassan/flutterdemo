import 'package:material_ui/material_ui.dart';
import 'package:flutterdemo/apps/models/places_models.dart';
import 'package:flutterdemo/apps/pages/detail_pages.dart';
import 'package:flutterdemo/apps/themes/colors.dart';

class HomePages extends StatelessWidget {
  const HomePages({
    super.key,
    required this.savedPlaceIds,
    required this.onToggleSaved,
  });

  final Set<int> savedPlaceIds;
  final ValueChanged<PlacesModels> onToggleSaved;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.explore_rounded, size: 26, color: kPrimary),
                      const SizedBox(width: 8),
                      Text(
                        'Travia',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: kPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Jelajah Keindahan\nIndonesia',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Temukan keindahan untuk cerita berikutnya',
                    style: TextStyle(fontSize: 14, color: kGrey),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Cari destinasi',
                      prefixIcon: const Icon(Icons.search_rounded),
                      filled: true,
                      fillColor: kWhite,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Destinasi Populer',
                    style: TextStyle(
                      fontSize: 18,
                      color: kBlack54,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final place = places[index];
                  final isSaved = savedPlaceIds.contains(place.id);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Material(
                      color: kWhite,
                      borderRadius: BorderRadius.circular(20),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => DetailPages(
                              id: place.id,
                              name: place.name,
                              location: place.location,
                              rating: place.rating,
                              images: place.images,
                              deskripsi: place.description,
                            ),
                          ),
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: 210,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                place.images,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(color: kGrey),
                              ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.65),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 16,
                                right: 60,
                                bottom: 14,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      place.name,
                                      style: TextStyle(
                                        color: kWhite,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(place.location,
                                        style: TextStyle(color: kWhite)),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 10,
                                right: 10,
                                child: IconButton.filledTonal(
                                  tooltip: isSaved
                                      ? 'Hapus dari tersimpan'
                                      : 'Simpan destinasi',
                                  onPressed: () => onToggleSaved(place),
                                  icon: Icon(
                                    isSaved
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    color: isSaved ? Colors.red : kPrimary,
                                  ),
                                  style: IconButton.styleFrom(
                                    backgroundColor: kWhite,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 16,
                                left: 16,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 6,
                                    horizontal: 9,
                                  ),
                                  decoration: BoxDecoration(
                                    color: kWhite,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.star_rounded,
                                          color: Colors.amber),
                                      const SizedBox(width: 4),
                                      Text(place.rating),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
                childCount: places.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
