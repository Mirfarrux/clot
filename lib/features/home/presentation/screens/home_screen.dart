import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:clot/features/home/domain/entities/product.dart';
import 'package:clot/features/home/presentation/bloc/home_bloc.dart';
import 'package:clot/features/home/presentation/bloc/home_event.dart';
import 'package:clot/features/home/presentation/bloc/home_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _bannerIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(LoadHomeData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "ShopVerse ✨",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 25.sp,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3E1B92), Color(0xFFB67DE8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state.loading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            if (state.error != null) {
              return Center(
                child: Text(state.error!, style: const TextStyle(color: Colors.white)),
              );
            }

            return RefreshIndicator(
              color: Colors.white,
              backgroundColor: Colors.deepPurple,
              onRefresh: () async {
                context.read<HomeBloc>().add(LoadHomeData());
              },
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(child: SizedBox(height: 100.h)),
                  SliverToBoxAdapter(child: _buildBannerSection()),
                  SliverToBoxAdapter(child: SizedBox(height: 30.h)),
                  SliverToBoxAdapter(child: _buildSectionHeader("💠 Categories")),
                  SliverToBoxAdapter(child: SizedBox(height: 8.h)),
                  SliverToBoxAdapter(child: _buildCategoryList(state)),
                  SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                  SliverToBoxAdapter(child: _buildSectionHeader("🔥 Trending Now")),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final product = state.products[index];
                          return GestureDetector(
                            onTap: () => context.push('/detail', extra: product),
                            child: _buildProductCard(product)
                                .animate(delay: Duration(milliseconds: 50 * index))
                                .fadeIn(duration: 400.ms)
                                .moveY(begin: 20, end: 0),
                          );
                        },
                        childCount: state.products.length,
                      ),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 14,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.74,
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 40)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ---------------------- Banner ----------------------
  Widget _buildBannerSection() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection("banners").snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox(
            height: 180,
            child: Center(child: CircularProgressIndicator(color: Colors.white)),
          );
        }

        final banners = snapshot.data!.docs;
        if (banners.isEmpty) {
          return const SizedBox(
            height: 180,
            child: Center(child: Text("No banners", style: TextStyle(color: Colors.white))),
          );
        }

        return Column(
          children: [
            CarouselSlider.builder(
              itemCount: banners.length,
              itemBuilder: (context, index, _) {
                final data = banners[index].data() as Map<String, dynamic>;
                return AnimatedScale(
                  duration: const Duration(milliseconds: 600),
                  scale: _bannerIndex == index ? 1.0 : 0.9,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: CachedNetworkImage(
                      imageUrl: data["imageUrl"] ?? "",
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                );
              },
              options: CarouselOptions(
                height: 210,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.88,
                onPageChanged: (index, reason) {
                  setState(() => _bannerIndex = index);
                },
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                banners.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _bannerIndex == index ? 14 : 8,
                  height: _bannerIndex == index ? 14 : 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _bannerIndex == index ? Colors.white : Colors.white30,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ---------------------- Category ----------------------
  Widget _buildCategoryList(HomeState state) {
    if (state.categories.isEmpty) {
      return const SizedBox(
        height: 100,
        child: Center(child: Text("No categories", style: TextStyle(color: Colors.white))),
      );
    }

    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: state.categories.length,
        itemBuilder: (context, index) {
          final cat = state.categories[index];
          return GestureDetector(
            onTap: () => context.push('/category', extra: cat),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        colors: [Colors.white70, Colors.white54],
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(imageUrl: cat.imageUrl, fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    cat.name,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 400.ms).moveX(begin: 40, end: 0);
        },
      ),
    );
  }

  // ---------------------- Product Card ----------------------
  Widget _buildProductCard(Product data) {
    final imageUrl = data.imageUrls.isNotEmpty
        ? data.imageUrls.first
        : 'https://via.placeholder.com/150';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [Colors.white.withOpacity(0.95), Colors.white.withOpacity(0.85)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: data.id,
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              height: 150,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: const Color(0xFF3E1B92),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      "\$${data.finalPrice}",
                      style: const TextStyle(
                        color: Color(0xFF6A0DAD),
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 5),
                    if (data.finalPrice < data.price)
                      Text(
                        "\$${data.price}",
                        style: const TextStyle(
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 19.sp,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}
