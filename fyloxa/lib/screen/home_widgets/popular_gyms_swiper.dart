import 'package:flutter/material.dart';


class PopularGymsSwiper extends StatelessWidget {
  const PopularGymsSwiper({super.key});

  @override
  Widget build(BuildContext context) {
    final gyms = [
      {
        "name": "Power House Gym",
        "image":
            "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=1200&auto=format&fit=crop",
        "rating": "4.8",
        "distance": "1.2 km",
        "price": "₹499",
        "tag": "PRO",
      },
      {
        "name": "Iron Beast Fitness",
        "image":
            "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=1200&auto=format&fit=crop",
        "rating": "4.6",
        "distance": "2.1 km",
        "price": "₹699",
        "tag": "TRENDING",
      },
      {
        "name": "Titan Fitness Club",
        "image":
            "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1200&auto=format&fit=crop",
        "rating": "4.9",
        "distance": "900 m",
        "price": "₹999",
        "tag": "ELITE",
      },
      {
        "name": "Warrior Fitness",
        "image":
            "https://images.unsplash.com/photo-1599058917765-a780eda07a3e?q=80&w=1200&auto=format&fit=crop",
        "rating": "4.7",
        "distance": "3.0 km",
        "price": "₹799",
        "tag": "HOT",
      },
    ];

    return SizedBox(
      height: 345,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: gyms.length,

        itemBuilder: (context, index) {
          final gym = gyms[index];

          return Container(
            width: 270,
            margin: const EdgeInsets.only(right: 20),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(34),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.10),
                  blurRadius: 25,
                  offset: const Offset(0, 12),
                ),
              ],
            ),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(34),

              child: Stack(
                children: [

                  /// ================= IMAGE =================
                  Positioned.fill(
                    child: Image.network(
                      gym["image"]!,
                      fit: BoxFit.cover,
                    ),
                  ),

                  /// ================= OVERLAY =================
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(.10),
                            Colors.black.withOpacity(.92),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// ================= TOP TAG =================
                  Positioned(
                    top: 18,
                    left: 18,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.16),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(.18),
                        ),
                      ),

                      child: Text(
                        gym["tag"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 11,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),

                  /// ================= RATING =================
                  Positioned(
                    top: 18,
                    right: 18,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.16),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(.18),
                        ),
                      ),

                      child: Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 18,
                          ),

                          const SizedBox(width: 5),

                          Text(
                            gym["rating"]!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// ================= CONTENT =================
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 20,

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// GYM NAME
                        Text(
                          gym["name"]!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            height: 1.1,
                          ),
                        ),

                        const SizedBox(height: 14),

                        /// DISTANCE + PRICE
                        Row(
                          children: [

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(.12),
                                borderRadius: BorderRadius.circular(18),
                              ),

                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  ),

                                  const SizedBox(width: 5),

                                  Text(
                                    gym["distance"]!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 10),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xff22C55E),
                                borderRadius: BorderRadius.circular(18),
                              ),

                              child: Text(
                                "${gym["price"]!}/month",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// ================= BUTTONS =================
                        Row(
                          children: [

                            /// BOOK NOW
                            Expanded(
                              flex: 2,
                              child: GestureDetector(
                                onTap: () {
                                },

                                child: Container(
                                  height: 54,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xff3B82F6),
                                        Color(0xff1D4ED8),
                                      ],
                                    ),

                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(0xff3B82F6)
                                            .withOpacity(.45),
                                        blurRadius: 15,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),

                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Book Now",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),

                                      SizedBox(width: 8),

                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            /// FREE TRIAL
                            Expanded(
                              child: Container(
                                height: 54,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white.withOpacity(.14),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(.16),
                                  ),
                                ),

                                child: const Center(
                                  child: Text(
                                    "Trial",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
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
          );
        },
      ),
    );
  }
}