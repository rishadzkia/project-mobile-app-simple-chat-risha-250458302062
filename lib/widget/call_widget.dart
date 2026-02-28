import 'package:flutter/material.dart';
import 'package:get_x_firebase/models/telp.dart';
import 'package:google_fonts/google_fonts.dart';

class TelpWidget extends StatelessWidget {
  const TelpWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: callList.length,
      separatorBuilder: (context, index) =>
          const Divider(indent: 80, height: 1),
      itemBuilder: (context, index) {
        final call = callList[index];

        return InkWell(
          onTap: () {},
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),

            leading: Stack(
              children: [
                const Icon(
                  Icons.account_circle_rounded,
                  size: 50,
                  color: Colors.grey,
                ),

                /// indikator online kecil
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),

            title: Text(
              call.name,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            /// SUBTITLE DIBUAT LEBIH HIDUP
            subtitle: Row(
              children: [
                Icon(Icons.call_received, size: 16, color: Colors.green),
                const SizedBox(width: 5),
                Text(
                  call.name, // nanti bisa diganti tanggal
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),

            trailing: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.call, color: Colors.green),
            ),
          ),
        );
      },
    );
  }
}
