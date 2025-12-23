// toko online

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../chart/cart_cubit.dart';
import '../chart/cart_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  List<Product> get products => const [
    Product(name: 'Kaos Polos', price: 75000),
    Product(name: 'Celana Jeans', price: 150000),
    Product(name: 'Topi Baseball', price: 50000),
    Product(name: 'Sepatu Sneakers', price: 250000),
    Product(name: 'Tas Punggung', price: 100000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Toko Online'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.pushNamed(context, '/about');
            },
          ),
          _buildCartIcon(context),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                width: 50, height: 50,
                color: Colors.grey[300],
                child: const Icon(Icons.image, color: Colors.grey),
              ),
              title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Rp ${p.price}'),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  context.read<CartCubit>().addToCart(p);

                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${p.name} ditambahkan'),
                      duration: const Duration(seconds: 1),
                      action: SnackBarAction(label: 'UNDO', onPressed: (){}),
                    ),
                  );
                },
                child: const Text('Beli'),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCartIcon(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        return Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: () => Navigator.pushNamed(context, '/cart'),
            ),
            if (state.totalItems > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    '${state.totalItems}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}




// kalkulator

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../bloc/calculator_cubit.dart';
// import '../bloc/calculator_state.dart';
// import 'history_page.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<CalculatorCubit, CalculatorState>(
//       listener: (context, state) {
//         if (state.error != null) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Terjadi kesalahan: ${state.error}")),
//           );
//         }
//       },
//       child: Scaffold(
//         backgroundColor: Colors.grey[100],
//         appBar: AppBar(
//           title: const Text(
//             "Kalkulator Flutter",
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
//           ),
//           backgroundColor: Colors.blue[600],
//           foregroundColor: Colors.white,
//           elevation: 0,
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.settings_outlined),
//               onPressed: () => showModalBottomSheet(
//                 context: context,
//                 shape: const RoundedRectangleBorder(
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//                 ),
//                 builder: (context) => _buildSettings(context),
//               ),
//             ),
//             IconButton(
//               icon: const Icon(Icons.history_outlined),
//               onPressed: () => Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const HistoryPage()),
//               ),
//             ),
//           ],
//         ),
//         body: Column(
//           children: [
//             _buildDisplay(),
//             Expanded(flex: 2, child: _buildButtons(context)),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDisplay() {
//     return Expanded(
//       child: BlocBuilder<CalculatorCubit, CalculatorState>(
//         builder: (context, state) {
//           return Container(
//             width: double.infinity,
//             margin: const EdgeInsets.all(16),
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withValues(alpha: 0.2),
//                   spreadRadius: 2,
//                   blurRadius: 10,
//                   offset: const Offset(0, 5),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Text(
//                   state.expression.isEmpty ? "0" : state.expression,
//                   style: TextStyle(
//                     fontSize: 24,
//                     color: Colors.grey[600],
//                     fontWeight: FontWeight.w400,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   state.result.isEmpty ? "0" : state.result,
//                   style: const TextStyle(
//                     fontSize: 48,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildButtons(BuildContext context) {
//     final cubit = context.read<CalculatorCubit>();
//     final List<String> buttons = [
//       "C",
//       "⌫",
//       "",
//       "÷",
//       "7",
//       "8",
//       "9",
//       "×",
//       "4",
//       "5",
//       "6",
//       "-",
//       "1",
//       "2",
//       "3",
//       "+",
//       "",
//       "0",
//       "",
//       "=",
//     ];
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: GridView.builder(
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 4,
//           crossAxisSpacing: 12,
//           mainAxisSpacing: 12,
//           childAspectRatio: 1.2,
//         ),
//         itemCount: buttons.length,
//         itemBuilder: (context, index) {
//           final button = buttons[index];
//           if (button.isEmpty) {
//             return const SizedBox();
//           }
//           return _buildButton(
//             button,
//             onTap: () => _handleButtonPress(button, cubit, context),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildButton(String text, {required VoidCallback onTap}) {
//     Color getButtonColor() {
//       if (text == "=") return Colors.blue[600]!;
//       if (["÷", "×", "-", "+"].contains(text)) return Colors.orange[400]!;
//       if (["C", "⌫"].contains(text)) return Colors.red[400]!;
//       return Colors.white;
//     }

//     Color getTextColor() {
//       if (text == "=" || ["÷", "×", "-", "+"].contains(text)) {
//         return Colors.white;
//       }
//       if (["C", "⌫"].contains(text)) return Colors.white;
//       return Colors.black87;
//     }

//     return Material(
//       color: getButtonColor(),
//       borderRadius: BorderRadius.circular(16),
//       elevation: 2,
//       shadowColor: Colors.grey.withValues(alpha: 0.3),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: onTap,
//         child: Container(
//           alignment: Alignment.center,
//           child: Text(
//             text,
//             style: TextStyle(
//               fontSize: text == "⌫" ? 20 : 24,
//               fontWeight: FontWeight.w600,
//               color: getTextColor(),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _handleButtonPress(
//     String button,
//     CalculatorCubit cubit,
//     BuildContext context,
//   ) {
//     HapticFeedback.lightImpact(); // Add haptic feedback
//     switch (button) {
//       case "=":
//         cubit.calculate();
//         break;
//       case "C":
//         _confirmClear(context);
//         break;
//       case "⌫":
//         cubit.backspace();
//         break;
//       default:
//         cubit.input(button);
//         break;
//     }
//   }

//   void _confirmClear(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Text(
//           "Konfirmasi Reset",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         content: const Text("Apakah Anda yakin ingin menghapus semua input?"),
//         actions: [
//           TextButton(
//             child: Text("BATAL", style: TextStyle(color: Colors.grey[600])),
//             onPressed: () => Navigator.pop(context),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.red[400],
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             child: const Text("YA"),
//             onPressed: () {
//               context.read<CalculatorCubit>().clear();
//               Navigator.pop(context);
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSettings(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 50,
//             height: 4,
//             decoration: BoxDecoration(
//               color: Colors.grey[300],
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           const SizedBox(height: 20),
//           const Text(
//             "Pengaturan",
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 20),
//           _buildSettingItem(
//             icon: Icons.info_outline,
//             title: "Tentang Aplikasi",
//             onTap: () {
//               Navigator.pop(context);
//               showDialog(
//                 context: context,
//                 builder: (_) => AlertDialog(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   title: const Text("Tentang Aplikasi"),
//                   content: const Text(
//                     "Kalkulator Flutter dengan BLoC\nVersi 1.0\nDibuat untuk pembelajaran Flutter",
//                   ),
//                   actions: [
//                     TextButton(
//                       onPressed: () => Navigator.pop(context),
//                       child: const Text("OK"),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//           _buildSettingItem(
//             icon: Icons.delete_outline,
//             title: "Hapus Riwayat",
//             onTap: () {
//               context.read<CalculatorCubit>().clearHistory();
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text("Riwayat berhasil dihapus"),
//                   duration: Duration(seconds: 2),
//                 ),
//               );
//             },
//           ),
//           const SizedBox(height: 20),
//         ],
//       ),
//     );
//   }

//   Widget _buildSettingItem({
//     required IconData icon,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.blue[600]),
//       title: Text(
//         title,
//         style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//       ),
//       onTap: onTap,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//     );
//   }
// }
