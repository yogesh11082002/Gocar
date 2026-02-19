import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gocar_customer/features/vehicle/presentation/pages/car_qr_code_page.dart';

class AddVehiclePage extends StatefulWidget {
  const AddVehiclePage({super.key});

  @override
  State<AddVehiclePage> createState() => _AddVehiclePageState();
}

class _AddVehiclePageState extends State<AddVehiclePage> {
  String? _selectedBrand;
  String? _selectedColor = 'white';
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _plateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF1F2937), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Add New Vehicle',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF111827),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Save',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF4F46E5),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFF3F4F6), height: 1),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                children: [
                  // Photo Upload
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      border: Border(bottom: BorderSide(color: Color(0xFFF3F4F6))),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF2FF),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF4F46E5),
                              width: 2,
                              style: BorderStyle.solid, // Dashed not natively supported easily without custom painter, using solid for now or custom package
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.add_a_photo, color: Color(0xFF4F46E5), size: 40),
                              const SizedBox(height: 8),
                              Text(
                                'Upload Photo',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF4F46E5),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Supported formats: JPG, PNG',
                          style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF9CA3AF)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Form
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'VEHICLE DETAILS',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF6B7280),
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Brand
                              _buildDropdownField(
                                label: 'Car Brand',
                                icon: Icons.directions_car,
                                value: _selectedBrand,
                                items: ['Toyota', 'Honda', 'BMW', 'Mercedes-Benz', 'Audi', 'Ford', 'Hyundai'],
                                onChanged: (val) => setState(() => _selectedBrand = val),
                              ),
                              const SizedBox(height: 20),
                              
                              // Model
                              _buildTextField(
                                label: 'Model',
                                icon: Icons.drive_eta,
                                controller: _modelController,
                                hint: 'e.g. Camry, Civic, X5',
                              ),
                              const SizedBox(height: 20),

                              // Plate
                              _buildTextField(
                                label: 'Number Plate',
                                icon: Icons.pin_drop,
                                controller: _plateController,
                                hint: 'e.g. MH 02 AB 1234',
                                isUpperCase: true,
                              ),
                              const SizedBox(height: 24),

                              // Color
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Color',
                                    style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF6B7280)),
                                  ),
                                  const SizedBox(height: 12),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        _buildColorOption('white', Colors.white, 'White', isSelected: _selectedColor == 'white'),
                                        const SizedBox(width: 12),
                                        _buildColorOption('black', Colors.black, 'Black', isSelected: _selectedColor == 'black'),
                                        const SizedBox(width: 12),
                                        _buildColorOption('silver', Colors.grey.shade400, 'Silver', isSelected: _selectedColor == 'silver'),
                                        const SizedBox(width: 12),
                                        _buildColorOption('red', Colors.red, 'Red', isSelected: _selectedColor == 'red'),
                                        const SizedBox(width: 12),
                                        _buildColorOption('blue', Colors.blue, 'Blue', isSelected: _selectedColor == 'blue'),
                                        const SizedBox(width: 12),
                                        _buildColorOption('other', Colors.transparent, 'Other', isSelected: _selectedColor == 'other', isCustom: true),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 24),

                        // QR Info
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF2FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.qr_code_scanner, color: Color(0xFF4F46E5), size: 24),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'QR Code Generation',
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF4F46E5),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'A unique QR code will be generated for this vehicle automatically after you save. This is required for service tracking.',
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        color: const Color(0xFF4B5563),
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFF3F4F6))),
            ),
            child: ElevatedButton(
              onPressed: () {
                 Navigator.push(context, MaterialPageRoute(builder: (_) => const CarQrCodePage()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
                shadowColor: const Color(0xFF4F46E5).withOpacity(0.4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add_circle_outline, size: 24),
                  const SizedBox(width: 8),
                  Text(
                    'Add Vehicle',
                    style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required String hint,
    bool isUpperCase = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF6B7280)),
        ),
        const SizedBox(height: 8),
          TextField(
            controller: controller,
            textCapitalization: isUpperCase ? TextCapitalization.characters : TextCapitalization.sentences,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF111827),
              fontWeight: isUpperCase ? FontWeight.w600 : FontWeight.normal,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: hint,
              hintStyle: GoogleFonts.inter(color: const Color(0xFF9CA3AF)),
              prefixIcon: Icon(icon, color: const Color(0xFF9CA3AF), size: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required IconData icon,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF6B7280)),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              dropdownColor: const Color(0xFF1F2937),
              hint: Row(
                children: [
                  Icon(icon, color: const Color(0xFF9CA3AF), size: 20),
                  const SizedBox(width: 12),
                  Text(
                    'Select Brand',
                    style: GoogleFonts.inter(color: const Color(0xFF9CA3AF), fontSize: 14),
                  ),
                ],
              ),
              isExpanded: true,
              icon: const Icon(Icons.expand_more, color: Color(0xFF9CA3AF)),
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item.toLowerCase(),
                  child: Row(
                    children: [
                      Icon(icon, color: const Color(0xFF9CA3AF), size: 20),
                      const SizedBox(width: 12),
                      Text(item, style: GoogleFonts.inter(color: Colors.white, fontSize: 14)),
                    ],
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColorOption(String id, Color color, String label, {required bool isSelected, bool isCustom = false}) {
    return GestureDetector(
      onTap: () => setState(() => _selectedColor = id),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isCustom ? Colors.white : color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? const Color(0xFF4F46E5) : const Color(0xFFE5E7EB),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: isCustom
                ? Icon(Icons.palette_outlined, color: Colors.grey.shade400, size: 20)
                : (isSelected
                    ? Icon(Icons.check, color: color == Colors.white ? Colors.black : Colors.white, size: 20)
                    : null),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 10,
              color: const Color(0xFF6B7280),
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
