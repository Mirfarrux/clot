import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/features/address/presentation/screens/map_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:clot/features/address/presentation/bloc/address_bloc.dart';
import 'package:clot/features/address/domain/entities/address_entity.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:uuid/uuid.dart';

class AddressScreen extends StatefulWidget {
  final bool selectMode;
  const AddressScreen({super.key, this.selectMode = false});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  double? selectedLat;
  double? selectedLng;

  @override
  void initState() {
    super.initState();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      context.read<AddressBloc>().add(LoadAddresses(uid));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "my_addresses".tr(),
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: BlocBuilder<AddressBloc, AddressState>(
        builder: (context, state) {
          if (state is AddressLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AddressLoaded) {
            if (state.addresses.isEmpty) {
              return Center(
                child: Text(
                  "no_addresses".tr(),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }
            return ListView.builder(
              padding: EdgeInsets.all(15.sp),
              itemCount: state.addresses.length,
              itemBuilder: (context, index) {
                final addr = state.addresses[index];
                return GestureDetector(
                  onTap: () {
                    if (widget.selectMode) {
                      // SelectMode bo'lsa, tanlangan addressni CheckoutScreenga qaytaramiz
                      context.pop(addr); // GoRouter bilan natijani qaytarish
                    } else {
                      _showAddressOptions(
                        context,
                        addr,
                      ); // edit / view / delete
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 15.h),
                    padding: EdgeInsets.all(15.sp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: AppColors.deepPurple,
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          addr.title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          addr.fullAddress,
                          style: TextStyle(color: AppColors.grey),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is AddressError) {
            return Center(child: Text("error".tr(args: [state.message])));
          }
          return SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        backgroundColor: AppColors.deepPurple,
        child: Icon(Icons.add, size: 30.sp),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final addrCtrl = TextEditingController();
    final uid = FirebaseAuth.instance.currentUser?.uid;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            "add_address".tr(),
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: InputDecoration(
                  hintText: "title".tr(),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              TextField(
                controller: addrCtrl,
                decoration: InputDecoration(
                  hintText: "full_address".tr(),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              ElevatedButton.icon(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MapScreen()),
                  );

                  if (result != null) {
                    addrCtrl.text = result['address'] ?? '';
                    setState(() {
                      selectedLat = result['latitude'];
                      selectedLng = result['longitude'];
                    });
                  }
                },
                icon: Icon(Icons.map),
                label: Text(
                  "select_from_map".tr(),
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("cancel".tr()),
            ),
            ElevatedButton(
              onPressed: () {
                if (uid != null) {
                  final newAddress = AddressEntity(
                    id: Uuid().v4(),
                    userId: uid,
                    title: titleCtrl.text,
                    fullAddress: addrCtrl.text,
                    lat: selectedLat,
                    lng: selectedLng,
                  );
                  context.read<AddressBloc>().add(CreateAddress(newAddress));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("address_added".tr()),
                      backgroundColor: AppColors.deepPurple,
                    ),
                  );
                }
                Navigator.pop(context);
              },
              child: Text("save".tr()),
            ),
          ],
        );
      },
    );
  }

  void _showAddressOptions(BuildContext context, AddressEntity address) {
    final titleCtrl = TextEditingController(text: address.title);
    final addrCtrl = TextEditingController(text: address.fullAddress);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(address.title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(address.fullAddress),
              SizedBox(height: 15.h),
              ElevatedButton.icon(
                icon: Icon(Icons.map),
                label: Text(
                  "view_on_map".tr(),
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  if (address.lat != null && address.lng != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MapScreen(
                          initialLatLng: LatLng(address.lat!, address.lng!),
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("address_not_found".tr())),
                    );
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("cancel".tr()),
            ),
            IconButton(
              icon: Icon(Icons.edit, color: AppColors.blue),
              onPressed: () {
                Navigator.pop(context);
                _showEditDialog(context, address, titleCtrl, addrCtrl);
              },
            ),
            IconButton(
              icon: Icon(Icons.delete, color: AppColors.red),
              onPressed: () {
                context.read<AddressBloc>().add(
                  DeleteAddress(address.id, address.userId),
                );
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  void _showEditDialog(
    BuildContext context,
    AddressEntity address,
    TextEditingController titleCtrl,
    TextEditingController addrCtrl,
  ) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("edit_address".tr()),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: InputDecoration(labelText: "title".tr()),
              ),
              TextField(
                controller: addrCtrl,
                decoration: InputDecoration(labelText: "full_address".tr()),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("cancel".tr()),
            ),
            ElevatedButton(
              onPressed: () {
                if (uid != null) {
                  final updatedAddress = AddressEntity(
                    id: address.id,
                    userId: uid,
                    title: titleCtrl.text,
                    fullAddress: addrCtrl.text,
                    lat: address.lat,
                    lng: address.lng,
                  );
                  context.read<AddressBloc>().add(
                    UpdateAddress(updatedAddress),
                  );
                }
                Navigator.pop(context);
              },
              child: Text("save".tr()),
            ),
          ],
        );
      },
    );
  }
}
