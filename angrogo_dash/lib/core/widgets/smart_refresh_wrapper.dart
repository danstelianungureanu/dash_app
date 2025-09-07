import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:angrogo_dash/core/controllers/smart_refresh_controller.dart';
import 'package:angrogo_dash/core/theme/app_pallete.dart';

class SmartRefreshWrapper extends StatefulWidget {
  final Widget child;
  final VoidCallback? onRefresh;
  final VoidCallback? onLoadMore;
  final bool enablePullDown;
  final bool enablePullUp;
  final String? refreshIndicatorText;
  final String? loadingText;
  final String? noDataText;
  final bool showLastRefreshTime;
  final bool showRefreshCount;
  final bool showLoadMore;

  const SmartRefreshWrapper({
    super.key,
    required this.child,
    this.onRefresh,
    this.onLoadMore,
    this.enablePullDown = true,
    this.enablePullUp = false,
    this.refreshIndicatorText,
    this.loadingText,
    this.noDataText,
    this.showLastRefreshTime = true,
    this.showRefreshCount = true,
    this.showLoadMore = false,
  });

  @override
  State<SmartRefreshWrapper> createState() => _SmartRefreshWrapperState();
}

class _SmartRefreshWrapperState extends State<SmartRefreshWrapper> {
  late SmartRefreshController _refreshController;
  late RefreshController _pullToRefreshController;

  @override
  void initState() {
    super.initState();
    // Creează un controller nou pentru fiecare instanță
    _refreshController = Get.put(
      SmartRefreshController(),
      tag: UniqueKey().toString(),
    );
    _pullToRefreshController = RefreshController();
  }

  @override
  void dispose() {
    _pullToRefreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: _pullToRefreshController,
      enablePullDown: widget.enablePullDown,
      enablePullUp: widget.enablePullUp && widget.showLoadMore,
      header: widget.enablePullDown
          ? _buildCustomHeader(_refreshController)
          : null,
      footer: (widget.enablePullUp && widget.showLoadMore)
          ? _buildCustomFooter(_refreshController)
          : null,
      onRefresh: widget.onRefresh != null
          ? () async {
              widget.onRefresh!();
              _pullToRefreshController.refreshCompleted();
            }
          : null,
      onLoading: widget.onLoadMore != null
          ? () async {
              widget.onLoadMore!();
              _pullToRefreshController.loadComplete();
            }
          : null,
      child: widget.child,
    );
  }

  Widget _buildCustomHeader(SmartRefreshController controller) {
    return CustomHeader(
      builder: (context, refreshStatus) {
        String statusText = '';
        IconData statusIcon = Icons.refresh;
        Color statusColor = AppPallete.greyColor;

        switch (refreshStatus) {
          case RefreshStatus.idle:
            statusText =
                widget.refreshIndicatorText ?? 'Trage în jos pentru refresh';
            statusIcon = Icons.keyboard_arrow_down;
            statusColor = AppPallete.greyColor;
            break;
          case RefreshStatus.canRefresh:
            statusText = 'Eliberează pentru refresh';
            statusIcon = Icons.refresh;
            statusColor = AppPallete.infoColor;
            break;
          case RefreshStatus.canTwoLevel:
            statusText = 'Trage pentru nivel 2';
            statusIcon = Icons.keyboard_arrow_down;
            statusColor = AppPallete.infoColor;
            break;
          case RefreshStatus.twoLevelOpening:
            statusText = 'Se deschide nivelul 2';
            statusIcon = Icons.keyboard_arrow_down;
            statusColor = AppPallete.infoColor;
            break;
          case RefreshStatus.refreshing:
            statusText = widget.loadingText ?? 'Se actualizează...';
            statusIcon = Icons.refresh;
            statusColor = AppPallete.loadingColor;
            break;
          case RefreshStatus.completed:
            statusText = 'Actualizare completă';
            statusIcon = Icons.check_circle;
            statusColor = AppPallete.successColor;
            break;
          case RefreshStatus.failed:
            statusText = 'Eroare la actualizare';
            statusIcon = Icons.error;
            statusColor = AppPallete.errorColor;
            break;
          case null:
            statusText = 'Stare necunoscută';
            statusIcon = Icons.help;
            statusColor = AppPallete.greyColor;
            break;
          default:
            statusText = 'Stare necunoscută';
            statusIcon = Icons.help;
            statusColor = AppPallete.greyColor;
            break;
        }

        return Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedRotation(
                turns: refreshStatus == RefreshStatus.refreshing ? 1 : 0,
                duration: const Duration(seconds: 1),
                child: Icon(statusIcon, color: statusColor, size: 24),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (widget.showLastRefreshTime &&
                      refreshStatus == RefreshStatus.completed)
                    Text(
                      'Ultima actualizare: ${controller.formattedLastRefresh}',
                      style: const TextStyle(
                        color: AppPallete.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  if (widget.showRefreshCount &&
                      refreshStatus == RefreshStatus.completed)
                    Text(
                      'Refresh-uri: ${controller.refreshCount}',
                      style: const TextStyle(
                        color: AppPallete.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCustomFooter(SmartRefreshController controller) {
    return CustomFooter(
      builder: (context, loadStatus) {
        String statusText = '';
        IconData statusIcon = Icons.refresh;
        Color statusColor = AppPallete.greyColor;

        switch (loadStatus) {
          case LoadStatus.idle:
            statusText = 'Trage în sus pentru mai multe';
            statusIcon = Icons.keyboard_arrow_up;
            statusColor = AppPallete.greyColor;
            break;
          case LoadStatus.canLoading:
            statusText = 'Eliberează pentru mai multe';
            statusIcon = Icons.refresh;
            statusColor = AppPallete.infoColor;
            break;
          case LoadStatus.loading:
            statusText = 'Se încarcă...';
            statusIcon = Icons.refresh;
            statusColor = AppPallete.loadingColor;
            break;
          case LoadStatus.noMore:
            statusText = widget.noDataText ?? 'Nu mai sunt date';
            statusIcon = Icons.info;
            statusColor = AppPallete.warningColor;
            break;
          case LoadStatus.failed:
            statusText = 'Eroare la încărcare';
            statusIcon = Icons.error;
            statusColor = AppPallete.errorColor;
            break;
          case null:
            statusText = 'Stare necunoscută';
            statusIcon = Icons.help;
            statusColor = AppPallete.greyColor;
            break;
        }

        return Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedRotation(
                turns: loadStatus == LoadStatus.loading ? 1 : 0,
                duration: const Duration(seconds: 1),
                child: Icon(statusIcon, color: statusColor, size: 20),
              ),
              const SizedBox(width: 8),
              Text(
                statusText,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class RefreshIndicatorAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;
  final Widget? leading;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final bool? centerTitle;
  final double? titleSpacing;
  final double toolbarHeight;
  final ShapeBorder? shape;
  final Color? shadowColor;

  const RefreshIndicatorAppBar({
    super.key,
    required this.title,
    this.actions,
    this.automaticallyImplyLeading = true,
    this.leading,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 4.0,
    this.centerTitle,
    this.titleSpacing,
    this.toolbarHeight = kToolbarHeight,
    this.shape,
    this.shadowColor,
  });

  @override
  Widget build(BuildContext context) {
    // Verifică dacă SmartRefreshController există înainte de a-l folosi
    SmartRefreshController? refreshController;
    try {
      refreshController = Get.find<SmartRefreshController>();
    } catch (e) {
      // Dacă nu există, creează unul nou
      refreshController = Get.put(SmartRefreshController());
    }

    return AppBar(
      title: Text(title),
      actions: [
        ...?actions,
        // Badge pentru notificări
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {
                  // Aici poți adăuga logica pentru deschiderea notificărilor
                },
              ),
              // Badge cu numărul de notificări - doar dacă controller-ul există
              if (refreshController != null)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Obx(
                    () => Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: AppPallete.notificationColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '${(refreshController?.notificationCount ?? 0) + (refreshController?.messageCount ?? 0)}',
                        style: const TextStyle(
                          color: AppPallete.whiteColor,
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: leading,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: elevation,
      centerTitle: centerTitle,
      titleSpacing: titleSpacing,
      toolbarHeight: toolbarHeight,
      shape: shape,
      shadowColor: shadowColor,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight);
}
