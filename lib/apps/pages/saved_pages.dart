import 'package:flutterdemo/apps/models/places_models.dart';
import 'package:flutterdemo/apps/pages/detail_pages.dart';
import 'package:flutterdemo/apps/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class SavedPages extends StatelessWidget {
  const SavedPages({
    super.key,
    required this.savedPlaces,
    required this.onToggleSaved,
  });

  final List<PlacesModels> savedPlaces;
  final ValueChanged<PlacesModels> onToggleSaved;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tersimpan',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Destinasi pilihanmu untuk dikunjungi nanti.',
                    style: TextStyle(color: kGrey),
                  ),
                ],
              ),
            ),
          ),
          if (savedPlaces.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.favorite_border_rounded,
                          size: 64, color: kGrey),
                      const SizedBox(height: 16),
                      const Text(
                        'Belum ada destinasi tersimpan',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tekan ikon hati pada destinasi yang kamu suka.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: kGrey),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final place = savedPlaces[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(10),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            place.images,
                            width: 76,
                            height: 76,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              width: 76,
                              height: 76,
                              color: kGrey,
                              child: const Icon(Icons.image_not_supported),
                            ),
                          ),
                        ),
                        title: Text(
                          place.name,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Row(
                            children: [
                              Icon(Icons.location_on_outlined,
                                  size: 16, color: kGrey),
                              const SizedBox(width: 3),
                              Expanded(child: Text(place.location)),
                            ],
                          ),
                        ),
                        trailing: IconButton(
                          tooltip: 'Hapus dari tersimpan',
                          onPressed: () => onToggleSaved(place),
                          icon: const Icon(Icons.favorite_rounded,
                              color: Colors.red),
                        ),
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
                      ),
                    );
                  },
                  childCount: savedPlaces.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
