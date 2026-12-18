class PlacesModels {
  final int id;
  final String name;
  final String location;
  final String rating;
  final String images;
  final String description;

  const PlacesModels({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.images,
    required this.description,
  });
}

const List<PlacesModels> places = [
  PlacesModels(
    id: 1,
    name: 'Pulau Komodo',
    location: 'Nusa Tenggara Timur',
    rating: '4.9',
    images:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRswT8Wkmlpzj5D17HFr-iqjidPgZ-3JQFu7ey-wAeKFw&s=10',
    description:
        'Pulau Komodo adalah pulau seluas sekitar 390 km² di Kecamatan Komodo, Kabupaten Manggarai Barat, ujung barat Nusa Tenggara Timur. Pulau ini dikenal sebagai habitat alami komodo (Varanus komodoensis) dan bagian dari Taman Nasional Komodo.',
  ),
  PlacesModels(
    id: 2,
    name: 'Raja Ampat',
    location: 'Papua Barat',
    rating: '5.0',
    images:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRFF8fuvpe6unKL7vvRXo5ouZ8mx0pISFEdT2mC6TqcA&s=10',
    description:
        'Kabupaten Raja Ampat adalah kabupaten kepulauan di Provinsi Papua Barat Daya, Indonesia, dengan ibu kota di Waisai. Empat pulau utamanya adalah Waigeo, Misool, Salawati, dan Batanta. Kawasan ini terkenal dengan keanekaragaman hayati lautnya.',
  ),
  PlacesModels(
    id: 3,
    name: 'Nusa Penida',
    location: 'Bali',
    rating: '4.9',
    images:
        'https://www.indonesia.travel/contentassets/38c9bdb4578e45f19026b07649ae7c27/nusa-penidaa.jpeg',
    description:
        'Nusa Penida adalah pulau di tenggara Bali yang masuk wilayah administrasi Kabupaten Klungkung dan dipisahkan oleh Selat Badung. Pulau ini dikenal dengan tebing kapur, pantai, spot selam dan snorkeling, serta pura bersejarah.',
  ),
];
