import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final String photoPath = 'assets/images/fotoprofile.png';
  final String name = 'Ahmad Saiful';
  final String nim = '2024102004';
  final String fakultas = 'Fakultas Ilmu Komputer';
  final String prodi = 'Teknik Informatika';
  final String angkatan = '2024';
  final String alamat = 'Desa Sidomukti Kec. Margoyoso, Kab. Pati';

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;
    final maxWidth = isWeb ? 600.0 : screenWidth;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              constraints: BoxConstraints(maxWidth: maxWidth),
              padding: EdgeInsets.symmetric(
                horizontal: isWeb ? 40 : 20,
                vertical: isWeb ? 60 : 40,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Header
                  Text(
                    'Profil Mahasiswa',
                    style: TextStyle(
                      fontSize: isWeb ? 32 : 24,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1A1A1A),
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: isWeb ? 48 : 32),

                  // Profile Card
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    padding: EdgeInsets.all(isWeb ? 48 : 32),
                    child: Column(
                      children: [
                        // Foto Profil
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFE8ECF0),
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: isWeb ? 70 : 60,
                            backgroundColor: Colors.white,
                            child: ClipOval(
                              child: Image.asset(
                                photoPath,
                                width: (isWeb ? 67 : 57) * 2,
                                height: (isWeb ? 67 : 57) * 2,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: (isWeb ? 67 : 57) * 2,
                                    height: (isWeb ? 67 : 57) * 2,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFF4A90E2),
                                          Color(0xFF357ABD),
                                        ],
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.person_rounded,
                                      size: isWeb ? 60 : 50,
                                      color: Colors.white,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: isWeb ? 28 : 24),

                        // Nama
                        Text(
                          name,
                          style: TextStyle(
                            fontSize: isWeb ? 28 : 24,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1A1A1A),
                            letterSpacing: -0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),

                        // Divider
                        Container(
                          margin: EdgeInsets.symmetric(
                            vertical: isWeb ? 32 : 24,
                          ),
                          height: 1,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                const Color(0xFFE8ECF0),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),

                        // Info Rows
                        _buildInfoRow(
                          label: 'NIM',
                          value: nim,
                          icon: Icons.badge_outlined,
                          isWeb: isWeb,
                        ),
                        SizedBox(height: isWeb ? 20 : 16),
                        _buildInfoRow(
                          label: 'Fakultas',
                          value: fakultas,
                          icon: Icons.school_outlined,
                          isWeb: isWeb,
                        ),
                        SizedBox(height: isWeb ? 20 : 16),
                        _buildInfoRow(
                          label: 'Prodi',
                          value: prodi,
                          icon: Icons.book_outlined,
                          isWeb: isWeb,
                        ),
                        SizedBox(height: isWeb ? 20 : 16),
                        _buildInfoRow(
                          label: 'Angkatan',
                          value: angkatan,
                          icon: Icons.calendar_today_outlined,
                          isWeb: isWeb,
                        ),
                        SizedBox(height: isWeb ? 20 : 16),
                        _buildInfoRow(
                          label: 'Alamat',
                          value: alamat,
                          icon: Icons.location_on_outlined,
                          isWeb: isWeb,
                          isMultiLine: true,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: isWeb ? 32 : 24),

                  // Action Buttons (Optional)
                  if (isWeb)
                    Row(
                      children: [
                        Expanded(
                          child: _buildButton(
                            label: 'Kirim Pesan',
                            icon: Icons.mail_outline,
                            isPrimary: true,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildButton(
                            label: 'Bagikan Profil',
                            icon: Icons.share_outlined,
                            isPrimary: false,
                            onTap: () {},
                          ),
                        ),
                      ],
                    )
                  else
                    _buildButton(
                      label: 'Bagikan Profil',
                      icon: Icons.share_outlined,
                      isPrimary: true,
                      onTap: () {},
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required String label,
    required String value,
    required IconData icon,
    required bool isWeb,
    bool isMultiLine = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 20 : 16,
        vertical: isWeb ? 18 : 14,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8ECF0), width: 1),
      ),
      child: Row(
        crossAxisAlignment: isMultiLine
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: isWeb ? 20 : 18,
              color: const Color(0xFF4A90E2),
            ),
          ),
          SizedBox(width: isWeb ? 16 : 12),

          // Label
          Expanded(
            flex: isWeb ? 2 : 3,
            child: Text(
              label,
              style: TextStyle(
                fontSize: isWeb ? 15 : 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6B7280),
              ),
            ),
          ),

          // Value
          Expanded(
            flex: isWeb ? 3 : 4,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: isWeb ? 15 : 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1A1A1A),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required IconData icon,
    required bool isPrimary,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isPrimary ? const Color(0xFF4A90E2) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isPrimary
                ? const Color(0xFF4A90E2)
                : const Color(0xFFE8ECF0),
            width: 1.5,
          ),
          boxShadow: isPrimary
              ? [
                  BoxShadow(
                    color: const Color(0xFF4A90E2).withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isPrimary ? Colors.white : const Color(0xFF4A90E2),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isPrimary ? Colors.white : const Color(0xFF4A90E2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
