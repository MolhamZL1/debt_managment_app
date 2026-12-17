import 'package:flutter/material.dart';

/// Pinned sliver tab bar wrapper with a subtle divider above the tabs.
class ClientSliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  ClientSliverTabBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          Divider(
            color:
                Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade800
                    : Colors.grey.shade300,
          ),
          _tabBar,
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(ClientSliverTabBarDelegate oldDelegate) => false;
}
