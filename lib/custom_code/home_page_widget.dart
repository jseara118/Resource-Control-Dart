import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'home_page_model.dart';
export 'home_page_model.dart';

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  static String routeName = 'HomePage';
  static String routePath = '/homePage';

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget>
    with SingleTickerProviderStateMixin {
  late HomePageModel _model;
  late TabController _tabController;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  // State variables
  String currentFilter = 'Active';
  String currentProjectFilter = 'Active';
  String searchQuery = '';
  String projectSearchQuery = '';

  // Mock data - replace with API calls
  List<Map<String, dynamic>> employees = [];
  List<Map<String, dynamic>> projects = [];

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());
    _tabController = TabController(length: 4, vsync: this);

    // TODO: Load data from API
    _loadEmployees();
    _loadProjects();
  }

  @override
  void dispose() {
    _model.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _loadEmployees() {
    // TODO: Replace with actual API call to /api/employees
    setState(() {
      employees = [
        {
          'id': 1,
          'associate_id': 'EMP001',
          'resource_name': 'John Doe',
          'role': 'Developer',
          'team': 'Engineering',
          'country': 'USA',
          'status': 'Active',
          'total_capacity': 80.0,
          'available_capacity': 20.0,
          'projects': [
            {'project_name': 'Project Alpha', 'capacity': 50.0},
            {'project_name': 'Project Beta', 'capacity': 30.0},
          ],
        },
      ];
    });
  }

  void _loadProjects() {
    // TODO: Replace with actual API call to /api/projects
    setState(() {
      projects = [
        {
          'id': 1,
          'project_id': 'PROJ001',
          'project_name': 'Project Alpha',
          'project_description': 'Important project description',
          'project_owner': 'Jane Smith',
          'client_contact': 'client@email.com',
          'work_area': 'Development',
          'project_status': 'Active',
          'assigned_resources': [
            {'resource_name': 'John Doe', 'capacity': 50.0},
          ],
        },
      ];
    });
  }

  List<Map<String, dynamic>> get filteredEmployees {
    return employees.where((emp) {
      bool statusMatch =
          currentFilter == 'All' || emp['status'] == currentFilter;
      bool searchMatch = searchQuery.isEmpty ||
          emp['resource_name'].toString().toLowerCase().contains(
                searchQuery.toLowerCase(),
              ) ||
          emp['associate_id'].toString().toLowerCase().contains(
                searchQuery.toLowerCase(),
              );
      return statusMatch && searchMatch;
    }).toList();
  }

  List<Map<String, dynamic>> get filteredProjects {
    return projects.where((proj) {
      bool statusMatch = currentProjectFilter == 'All' ||
          proj['project_status'] == currentProjectFilter;
      bool searchMatch = projectSearchQuery.isEmpty ||
          proj['project_name'].toString().toLowerCase().contains(
                projectSearchQuery.toLowerCase(),
              );
      return statusMatch && searchMatch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: _buildAppBar(),
        body: SafeArea(
          top: true,
          child: Column(
            children: [
              _buildTabBar(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildResourcesTab(),
                    _buildProjectsTab(),
                    _buildSprintsTab(),
                    _buildReportsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.assignment, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          const Text(
            'Resource Control',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Center(
            child: Text(
              'Welcome, User',
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
      elevation: 2,
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFDEE2E6), width: 2)),
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: const Color(0xFF667EEA),
        unselectedLabelColor: const Color(0xFF6C757D),
        labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        indicatorColor: const Color(0xFF667EEA),
        indicatorWeight: 3,
        tabs: const [
          Tab(text: 'Resources'),
          Tab(text: 'Projects'),
          Tab(text: 'Sprints'),
          Tab(text: 'Reports'),
        ],
      ),
    );
  }

  // ==================== RESOURCES TAB ====================
  Widget _buildResourcesTab() {
    return Column(
      children: [
        _buildResourcesControls(),
        Expanded(child: _buildResourcesList()),
      ],
    );
  }

  Widget _buildResourcesControls() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        children: [
          // Search bar
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search resources...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: const BorderSide(color: Color(0xFFCED4DA)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: const BorderSide(color: Color(0xFFCED4DA)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: const BorderSide(color: Color(0xFF667EEA)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _buildGradientButton(
                text: '➕ Add Resource',
                onPressed: () => _showAddResourceModal(),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Filter buttons
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('All'),
                const SizedBox(width: 8),
                _buildFilterChip('Active'),
                const SizedBox(width: 8),
                _buildFilterChip('Inactive'),
                const SizedBox(width: 8),
                _buildFilterChip('Deleted'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isActive = currentFilter == label;
    return GestureDetector(
      onTap: () => setState(() => currentFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          gradient: isActive
              ? const LinearGradient(
                  colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                )
              : null,
          color: isActive ? null : Colors.white,
          border: Border.all(
            color: isActive ? Colors.transparent : const Color(0xFFDEE2E6),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(6),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: const Color(0xFF667EEA).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFF6C757D),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildResourcesList() {
    final filtered = filteredEmployees;

    if (filtered.isEmpty) {
      return _buildEmptyState('No resources found');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        return _buildEmployeeCard(filtered[index]);
      },
    );
  }

  Widget _buildEmployeeCard(Map<String, dynamic> employee) {
    final totalCapacity = (employee['total_capacity'] ?? 0.0).toDouble();
    final projects = employee['projects'] as List? ?? [];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      employee['resource_name'] ?? '',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      employee['associate_id'] ?? '',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6C757D),
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusBadge(employee['status'] ?? 'Unknown'),
            ],
          ),
          const SizedBox(height: 12),

          // Info chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildInfoChip(Icons.work, employee['role'] ?? ''),
              _buildInfoChip(Icons.group, employee['team'] ?? ''),
              _buildInfoChip(Icons.location_on, employee['country'] ?? ''),
            ],
          ),
          const SizedBox(height: 12),

          // Capacity bar
          _buildCapacityBar(totalCapacity),
          const SizedBox(height: 12),

          // Projects
          if (projects.isNotEmpty) ...[
            const Text(
              'Assigned Projects',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF6C757D),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: projects
                  .map(
                    (p) => _buildProjectChip(
                      p['project_name'] ?? '',
                      (p['capacity'] ?? 0.0).toDouble(),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
          ],

          // Action buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.edit, size: 20),
                color: const Color(0xFF667EEA),
                onPressed: () => _showEditResourceModal(employee),
                tooltip: 'Edit',
              ),
              IconButton(
                icon: const Icon(Icons.delete, size: 20),
                color: const Color(0xFFDC3545),
                onPressed: () => _deleteEmployee(employee['id']),
                tooltip: 'Delete',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color backgroundColor;
    Color textColor = Colors.white;

    switch (status.toLowerCase()) {
      case 'active':
        backgroundColor = const Color(0xFF28A745);
        break;
      case 'inactive':
      case 'deleted':
        backgroundColor = const Color(0xFF6C757D);
        break;
      case 'on hold':
        backgroundColor = const Color(0xFFFFC107);
        textColor = const Color(0xFF212529);
        break;
      default:
        backgroundColor = const Color(0xFF6C757D);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFF6C757D)),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(fontSize: 11, color: Color(0xFF6C757D)),
          ),
        ],
      ),
    );
  }

  Widget _buildCapacityBar(double capacity) {
    Color barColor;
    Color backgroundColor;

    if (capacity < 50) {
      barColor = const Color(0xFF28A745);
      backgroundColor = const Color(0xFFE8F5E9);
    } else if (capacity <= 80) {
      barColor = const Color(0xFFFFC107);
      backgroundColor = const Color(0xFFFFF8E1);
    } else {
      barColor = const Color(0xFFDC3545);
      backgroundColor = const Color(0xFFFFEBEE);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Capacity Used',
              style: TextStyle(fontSize: 12, color: Color(0xFF6C757D)),
            ),
            Text(
              '${capacity.toStringAsFixed(0)}%',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: barColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(4),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: capacity / 100,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
              minHeight: 8,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProjectChip(String projectName, double capacity) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F2FD),
        border: Border.all(color: const Color(0xFF90CAF9)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        '$projectName (${capacity.toStringAsFixed(0)}%)',
        style: const TextStyle(
          color: Color(0xFF1976D2),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // ==================== PROJECTS TAB ====================
  Widget _buildProjectsTab() {
    return Column(
      children: [
        _buildProjectsControls(),
        Expanded(child: _buildProjectsList()),
      ],
    );
  }

  Widget _buildProjectsControls() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (value) =>
                      setState(() => projectSearchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search projects...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: const BorderSide(color: Color(0xFFCED4DA)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: const BorderSide(color: Color(0xFFCED4DA)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: const BorderSide(color: Color(0xFF667EEA)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _buildGradientButton(
                text: '➕ Add Project',
                onPressed: () => _showAddProjectModal(),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildProjectFilterChip('All'),
                const SizedBox(width: 8),
                _buildProjectFilterChip('Active'),
                const SizedBox(width: 8),
                _buildProjectFilterChip('On Hold'),
                const SizedBox(width: 8),
                _buildProjectFilterChip('Completed'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectFilterChip(String label) {
    final isActive = currentProjectFilter == label;
    return GestureDetector(
      onTap: () => setState(() => currentProjectFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          gradient: isActive
              ? const LinearGradient(
                  colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                )
              : null,
          color: isActive ? null : Colors.white,
          border: Border.all(
            color: isActive ? Colors.transparent : const Color(0xFFDEE2E6),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(6),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: const Color(0xFF667EEA).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFF6C757D),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildProjectsList() {
    final filtered = filteredProjects;

    if (filtered.isEmpty) {
      return _buildEmptyState('No projects found');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        return _buildProjectCard(filtered[index]);
      },
    );
  }

  Widget _buildProjectCard(Map<String, dynamic> project) {
    final resources = project['assigned_resources'] as List? ?? [];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                project['project_id'] ?? '',
                style: const TextStyle(fontSize: 12, color: Color(0xFF6C757D)),
              ),
              _buildStatusBadge(project['project_status'] ?? 'Unknown'),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            project['project_name'] ?? '',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          if (project['project_description'] != null &&
              project['project_description'].toString().isNotEmpty)
            Text(
              project['project_description'],
              style: const TextStyle(fontSize: 13, color: Color(0xFF6C757D)),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          _buildDetailRow(
            Icons.person,
            'Owner',
            project['project_owner'] ?? 'N/A',
          ),
          const SizedBox(height: 4),
          _buildDetailRow(
            Icons.business,
            'Client',
            project['client_contact'] ?? 'N/A',
          ),
          const SizedBox(height: 4),
          _buildDetailRow(
            Icons.work,
            'Work Area',
            project['work_area'] ?? 'N/A',
          ),
          const SizedBox(height: 12),
          if (resources.isNotEmpty) ...[
            const Text(
              'Assigned Resources',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF6C757D),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: -8,
              children: resources
                  .take(5)
                  .map((r) => _buildAvatar(r['resource_name'] ?? 'U'))
                  .toList(),
            ),
            if (resources.length > 5)
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 4),
                child: Text(
                  '+${resources.length - 5} more',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6C757D),
                  ),
                ),
              ),
          ],
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                icon: const Icon(Icons.people, size: 18),
                label: const Text('Manage'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF667EEA),
                ),
                onPressed: () => _manageProjectResources(project),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                icon: const Icon(Icons.edit, size: 18),
                label: const Text('Edit'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF667EEA),
                ),
                onPressed: () => _showEditProjectModal(project),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF6C757D)),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF6C757D),
            fontWeight: FontWeight.w600,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 12, color: Color(0xFF212529)),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildAvatar(String name) {
    final initials =
        name.split(' ').map((n) => n.isNotEmpty ? n[0] : '').take(2).join();
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: const Color(0xFF667EEA),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Center(
        child: Text(
          initials,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // ==================== SPRINTS TAB ====================
  Widget _buildSprintsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCurrentSprintCard(),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildGradientButton(
                  text: 'Start New Sprint',
                  onPressed: () => _startNewSprint(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSecondaryButton(
                  text: 'End Current Sprint',
                  onPressed: () => _endCurrentSprint(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Resources in Current Sprint',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          _buildSprintResourcesList(),
        ],
      ),
    );
  }

  Widget _buildCurrentSprintCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF667EEA).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Current Sprint',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Sprint 5',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Jan 01, 2024 - Jan 14, 2024',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.6,
              backgroundColor: Colors.white.withOpacity(0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '15 Resources Assigned',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildSprintResourcesList() {
    // TODO: Filter employees by is_in_current_sprint
    return _buildEmptyState('No resources in current sprint');
  }

  // ==================== REPORTS TAB ====================
  Widget _buildReportsTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
        children: [
          _buildExportCard(
            icon: Icons.people,
            title: 'Export Employees',
            description: 'Export employee data to CSV',
            onTap: () => _exportEmployees(),
          ),
          _buildExportCard(
            icon: Icons.assignment,
            title: 'Export Projects',
            description: 'Export project data to CSV',
            onTap: () => _exportProjects(),
          ),
          _buildExportCard(
            icon: Icons.settings,
            title: 'Configure Export',
            description: 'Set export destination',
            onTap: () => _configureExport(),
          ),
        ],
      ),
    );
  }

  Widget _buildExportCard({
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFDEE2E6), width: 2),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: const Color(0xFF667EEA)),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: const TextStyle(fontSize: 12, color: Color(0xFF6C757D)),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ==================== UTILITY WIDGETS ====================
  Widget _buildGradientButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(6),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF6C757D),
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(6),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox, size: 64, color: const Color(0xFFCED4DA)),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(fontSize: 16, color: Color(0xFF6C757D)),
          ),
        ],
      ),
    );
  }

  // ==================== MODAL METHODS ====================
  void _showAddResourceModal() {
    // TODO: Implement add resource modal
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add Resource Modal - To be implemented')),
    );
  }

  void _showEditResourceModal(Map<String, dynamic> employee) {
    // TODO: Implement edit resource modal
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit ${employee['resource_name']}')),
    );
  }

  void _showAddProjectModal() {
    // TODO: Implement add project modal
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add Project Modal - To be implemented')),
    );
  }

  void _showEditProjectModal(Map<String, dynamic> project) {
    // TODO: Implement edit project modal
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Edit ${project['project_name']}')));
  }

  void _manageProjectResources(Map<String, dynamic> project) {
    // TODO: Implement manage resources modal
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Manage Resources for ${project['project_name']}'),
      ),
    );
  }

  // ==================== ACTION METHODS ====================
  void _deleteEmployee(int id) {
    // TODO: Implement delete confirmation and API call
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: const Text('Are you sure you want to delete this employee?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: API call to delete employee
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Employee deleted')));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDC3545),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _startNewSprint() {
    // TODO: Implement start sprint functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Start New Sprint - To be implemented')),
    );
  }

  void _endCurrentSprint() {
    // TODO: Implement end sprint functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('End Current Sprint - To be implemented')),
    );
  }

  void _exportEmployees() {
    // TODO: Call export API
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Exporting employees...')));
  }

  void _exportProjects() {
    // TODO: Call export API
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Exporting projects...')));
  }

  void _configureExport() {
    // TODO: Show export configuration dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Configure Export - To be implemented')),
    );
  }
}
