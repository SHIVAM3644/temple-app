import 'package:temple_app/Models/PlaceModel.dart';

class AppAssets {
  static String product1 = 'https://image.kkday.com/v2/image/get/w_960%2Cc_fit%2Cq_55%2Ct_webp/s1.kkday.com/product_147336/20230908031131_Jo6iV/jpg';
  static String product2 = 'https://www.holidaymonk.com/wp-content/uploads/2022/04/Gateway-Of-India-MUMBAI.jpg';
  static String product3 = 'https://cdn.britannica.com/69/146869-050-676DD6B7/Aga-Khan-Palace-Pune-India.jpg';
  static String product4 = 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/East_facade_Hawa_Mahal_Jaipur_from_ground_level_%28July_2022%29_-_img_01.jpg/1200px-East_facade_Hawa_Mahal_Jaipur_from_ground_level_%28July_2022%29_-_img_01.jpg';
  static String product5 = 'https://media.tacdn.com/media/attractions-splice-spp-674x446/0a/0d/6b/5a.jpg';
  static String product6 = 'https://imgcld.yatra.com/ytimages/image/upload/t_yt_blog_c_fill_q_auto:good_f_auto_w_800_h_500/v1464939697/Surat_Overview.jpg';
  static String product7 = 'https://focusnews.co.in/wp-content/uploads/2025/02/Lord-Shiva.jpg';
  static String product8 = 'https://www.tallengestore.com/cdn/shop/products/1015_55f9441565c24_0_1442399253_6f5fa890-b8b6-4af1-8d80-9caf83271240.jpg?v=1568961419';
  static String product9 = 'https://www.stephen-knapp.com/images/996StandingVisnu.jpg';
  static String product10 = 'https://m.media-amazon.com/images/I/81LYRQ2hOtL.jpg';
  static String product11 = 'https://www.devpoojan.in/cdn/shop/articles/HD-Lord-Ram-Pictures.jpg?v=1679112776&width=540';
  static String product12 = 'https://rukminim2.flixcart.com/image/850/1000/j0vb3bk0/poster/f/w/k/small-gpb423-lord-shiva-shivji-hindu-god-poster-with-glitter-original-imaesgccbvgc2hgz.jpeg?q=20&crop=false';
  static String product13 = 'https://i.pinimg.com/564x/ce/fd/6a/cefd6a89dbd58e0340e985e2ec6efaf8.jpg';
  static String product14 = 'https://tadharrma.com/wp-content/uploads/2024/04/shankar-ji.jpg';
  static String product15 = 'https://cms.brightsun.co.uk/uploads/09-03-2021-08-22Shiva-Temples-in-India-Best-Travel-Agency-Brightsun-India.jpg';
  static String product16 = 'https://www.tourmyindia.com/blog//wp-content/uploads/2021/03/Shiva-Temples-in-India.jpg';
  static String product17 = 'https://religionworld.s3.ap-south-1.amazonaws.com/uploads/2018/02/headline.jpeg';
  static String product18 = 'https://i.pinimg.com/videos/thumbnails/originals/2c/8d/81/2c8d81973b46bc6ace73bd42a6e3b238.0000000.jpg';
  static String product19 = 'https://i.pinimg.com/736x/0b/be/71/0bbe719d4570a176f1e85c8ec07d3209.jpg';
  static String product20 = 'https://i.pinimg.com/736x/10/64/80/106480f2c499a084999ed918fc487999.jpg';

}
class DummyDataList{
  static List<PlaceModel> explore = <PlaceModel>[
    PlaceModel(title: "Delhi", image: AppAssets.product1),
    PlaceModel(title: "Mumbai", image: AppAssets.product2),
    PlaceModel(title: "Pune", image: AppAssets.product3),
    PlaceModel(title: "Jaipur", image: AppAssets.product4),
    PlaceModel(title: "Indore", image: AppAssets.product5),
    PlaceModel(title: "Surat", image: AppAssets.product6),
  ];
}
class DummyData{
  static List<MusicModel> music = <MusicModel>[
    MusicModel(image: AppAssets.product7, title: "Shiva"),
    MusicModel(image: AppAssets.product8, title: "Krishna"),
    MusicModel(image: AppAssets.product9, title: "Vishnu"),
    MusicModel(image: AppAssets.product10, title: "Hanuman"),
    MusicModel(image: AppAssets.product11, title: "Ram"),
    MusicModel(image: AppAssets.product12, title: "Shiva")
  ];
}
class Data{
  static List<ListModel> list = <ListModel>[
    ListModel(image: AppAssets.product13),
    ListModel(image: AppAssets.product14),
    ListModel(image: AppAssets.product15),
    ListModel(image:AppAssets.product16),
    ListModel(image: AppAssets.product17),
    ListModel(image: AppAssets.product18),
    ListModel(image: AppAssets.product19),
    ListModel(image: AppAssets.product20),

  ];
}