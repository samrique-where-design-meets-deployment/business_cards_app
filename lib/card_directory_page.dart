part of 'cardfolio_app.dart';

class CardDirectoryPage extends StatefulWidget {
  const CardDirectoryPage({super.key});

  @override
  State<CardDirectoryPage> createState() => _CardDirectoryPageState();
}

class _CardDirectoryPageState extends State<CardDirectoryPage> {
  final Set<String> _savedIds = {'maya'};
  String _query = '';
  String _category = 'All';
  int _selectedTab = 0;
  String _selectedDesignId = 'minimal';

  List<Contact> get _visibleContacts {
    return _contacts.where((contact) {
      final matchesTab = _selectedTab != 2 || _savedIds.contains(contact.id);
      final matchesCategory =
          _category == 'All' || contact.category == _category;
      final searchText = '${contact.name} ${contact.role} ${contact.company}'
          .toLowerCase();
      return matchesTab &&
          matchesCategory &&
          searchText.contains(_query.trim().toLowerCase());
    }).toList();
  }

  void _toggleSaved(Contact contact) {
    setState(() {
      if (!_savedIds.add(contact.id)) {
        _savedIds.remove(contact.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: switch (_selectedTab) {
          0 => _buildDesignGallery(),
          3 => _buildProfile(),
          _ => _buildDirectory(),
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) {
          setState(() {
            _selectedTab = index;
            if (index == 0 || index == 3) {
              _category = 'All';
              _query = '';
            }
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE8EFEA),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.palette_outlined),
            selectedIcon: Icon(Icons.palette_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Cards',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildDirectory() {
    final isSavedTab = _selectedTab == 2;
    final contacts = _visibleContacts;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
          child: _BrandHeader(
            onProfileTap: () => setState(() => _selectedTab = 3),
          ),
        ),
        Expanded(
          child: CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(22, 30, 22, 22),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Text(
                      isSavedTab
                          ? 'YOUR SHORTLIST'
                          : 'YOUR PEOPLE, IN ONE PLACE',
                      style: const TextStyle(
                        color: _green,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      isSavedTab
                          ? 'Worth\nremembering.'
                          : 'Good people\nknow good people.',
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 34,
                        height: 1.05,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -1.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      isSavedTab
                          ? '${_savedIds.length} cards you’ve kept close.'
                          : 'A little black book that fits in your pocket.',
                      style: const TextStyle(
                        color: _muted,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 23),
                    _SearchField(
                      onChanged: (value) => setState(() => _query = value),
                    ),
                    const SizedBox(height: 20),
                    if (!isSavedTab) _buildCategoryFilters(),
                    if (!isSavedTab) const SizedBox(height: 18),
                    Row(
                      children: [
                        Text(
                          isSavedTab ? 'SAVED CARDS' : 'RECENTLY ADDED',
                          style: const TextStyle(
                            color: _ink,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.25,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${contacts.length.toString().padLeft(2, '0')} CARDS',
                          style: const TextStyle(
                            color: _muted,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ]),
                ),
              ),
              if (contacts.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _EmptyState(
                    isSavedTab: isSavedTab,
                    hasQuery: _query.isNotEmpty || _category != 'All',
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
                  sliver: SliverList.separated(
                    itemCount: contacts.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final contact = contacts[index];
                      return _ContactTile(
                        contact: contact,
                        isSaved: _savedIds.contains(contact.id),
                        onSave: () => _toggleSaved(contact),
                        onTap: () => _showContact(contact),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryFilters() {
    const categories = ['All', 'Design', 'Tech', 'Strategy'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final category in categories) ...[
            if (category != categories.first) const SizedBox(width: 8),
            ChoiceChip(
              label: Text(category),
              selected: _category == category,
              showCheckmark: false,
              onSelected: (_) => setState(() => _category = category),
              labelStyle: TextStyle(
                color: _category == category ? Colors.white : _ink,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              backgroundColor: Colors.white,
              selectedColor: _green,
              side: BorderSide(
                color: _category == category ? _green : const Color(0xFFE7EAE5),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProfile() {
    final selectedDesign = _cardDesigns.firstWhere(
      (design) => design.id == _selectedDesignId,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _BrandHeader(),
          const SizedBox(height: 38),
          const Text(
            'YOUR CARD',
            style: TextStyle(
              color: _green,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Make a good\nfirst impression.',
            style: TextStyle(
              color: _ink,
              fontSize: 34,
              height: 1.05,
              fontWeight: FontWeight.w700,
              letterSpacing: -1.2,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            key: Key('profile-card-design-${selectedDesign.id}'),
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(19),
              border: Border.all(color: const Color(0xFFE7EAE5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _BusinessCardFace(
                  design: selectedDesign,
                  onTap: () => setState(() => _selectedTab = 0),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(6, 12, 6, 4),
                  child: Text(
                    'Current design: ${selectedDesign.name}',
                    style: const TextStyle(
                      color: _green,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          _ProfileStat(
            icon: Icons.style_outlined,
            label: 'Cards in your directory',
            value: '${_contacts.length}',
          ),
          const Divider(height: 24, color: Color(0xFFE5E8E2)),
          _ProfileStat(
            icon: Icons.bookmark_border_rounded,
            label: 'Saved for later',
            value: '${_savedIds.length}',
          ),
          const SizedBox(height: 28),
          const Text(
            'Your details are a sample card for this demo.',
            style: TextStyle(color: _muted, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildDesignGallery() {
    final selectedDesign = _cardDesigns.firstWhere(
      (design) => design.id == _selectedDesignId,
    );

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(22, 16, 22, 0),
          child: _BrandHeader(),
        ),
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(22, 30, 22, 24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const Text(
                      'MAKE IT YOURS',
                      style: TextStyle(
                        color: _green,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Choose your\ncard design.',
                      style: TextStyle(
                        color: _ink,
                        fontSize: 34,
                        height: 1.05,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -1.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Pick a style to use on your personal business card.',
                      style: TextStyle(
                        color: _muted,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 23),
                    Row(
                      children: [
                        const Text(
                          'DESIGN COLLECTION',
                          style: TextStyle(
                            color: _ink,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.25,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${_cardDesigns.length.toString().padLeft(2, '0')} DESIGNS',
                          style: const TextStyle(
                            color: _muted,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                  ]),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 25),
                sliver: SliverList.separated(
                  itemCount: _cardDesigns.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final design = _cardDesigns[index];
                    return _CardDesignOption(
                      key: Key('design-${design.id}'),
                      design: design,
                      selected: design.id == _selectedDesignId,
                      onSelected: () =>
                          setState(() => _selectedDesignId = design.id),
                    );
                  },
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
                  child: Text(
                    'Current style: ${selectedDesign.name}',
                    key: const Key('selected-design-label'),
                    style: const TextStyle(
                      color: _muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showContact(Contact contact) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _InitialsAvatar(contact: contact, size: 58),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          contact.name,
                          style: const TextStyle(
                            color: _ink,
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${contact.role} · ${contact.company}',
                          style: const TextStyle(color: _muted, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _DetailLine(icon: Icons.email_outlined, text: contact.email),
              const SizedBox(height: 15),
              _DetailLine(icon: Icons.call_outlined, text: contact.phone),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _toggleSaved(contact);
                  },
                  icon: Icon(
                    _savedIds.contains(contact.id)
                        ? Icons.bookmark_remove_outlined
                        : Icons.bookmark_add_outlined,
                  ),
                  label: Text(
                    _savedIds.contains(contact.id)
                        ? 'Remove from saved'
                        : 'Save this card',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: _green,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
