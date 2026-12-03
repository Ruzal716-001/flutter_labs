import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/dishes_bloc.dart';
import '../bloc/dishes_event.dart';
import '../bloc/dishes_state.dart';
import '../l10n/app_localizations.dart';
import '../models/dish.dart';
import '../widgets/dish_card.dart';
import 'dish_detail_screen.dart';

class DishesScreen extends StatefulWidget {
  final Locale currentLocale;
  final VoidCallback onToggleLocale;

  const DishesScreen({
    super.key,
    required this.currentLocale,
    required this.onToggleLocale,
  });

  @override
  State<DishesScreen> createState() => _DishesScreenState();
}

class _DishesScreenState extends State<DishesScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() {
    final completer = Completer<void>();
    context.read<DishesBloc>().add(RefreshDishesEvent(completer: completer));
    return completer.future;
  }

  void _openDetails(Dish dish) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DishDetailScreen(dish: dish),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocListener<DishesBloc, DishesState>(
      listenWhen: (previous, current) =>
      current is DishesLoaded && current.lastLikedDishName != null,
      listener: (context, state) {
        if (state is DishesLoaded && state.lastLikedDishName != null) {
          final text = state.lastIsLiked == true
              ? l10n.likeAdded(state.lastLikedDishName!)
              : l10n.likeRemoved(state.lastLikedDishName!);

          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(text),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            l10n.appTitle,
            style: const TextStyle(fontSize: 17),
          ),
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
          actions: [
            // Кнопка быстрого переключения языка RU / EN
            TextButton(
              onPressed: widget.onToggleLocale,
              child: Text(
                widget.currentLocale.languageCode.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            IconButton(
              onPressed: () {
                context.read<DishesBloc>().add(LoadDishesEvent());
              },
              icon: const Icon(Icons.refresh),
              tooltip: l10n.refreshTooltip,
            ),
            BlocBuilder<DishesBloc, DishesState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Row(
                    children: [
                      const Icon(Icons.favorite, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        '${state.likedIds.length}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: _searchController,
                builder: (context, value, child) {
                  return TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: l10n.searchHint,
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: value.text.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          context
                              .read<DishesBloc>()
                              .add(SearchDishesEvent(''));
                        },
                      )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    onChanged: (text) {
                      context
                          .read<DishesBloc>()
                          .add(SearchDishesEvent(text));
                    },
                  );
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<DishesBloc, DishesState>(
                builder: (context, state) => _buildBody(context, state, l10n),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
      BuildContext context,
      DishesState state,
      AppLocalizations l10n,
      ) {
    if (state is DishesLoading || state is DishesInitial) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is DishesError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                l10n.loadError(state.errorDetails),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<DishesBloc>().add(LoadDishesEvent());
                },
                icon: const Icon(Icons.refresh),
                label: Text(l10n.retry),
              ),
            ],
          ),
        ),
      );
    }

    final loadedState = state as DishesLoaded;
    final dishes = loadedState.dishes;

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: dishes.isEmpty
          ? ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 180),
          Center(
            child: Text(
              l10n.nothingFound,
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ],
      )
          : ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: dishes.length,
        itemBuilder: (context, index) {
          final dish = dishes[index];
          return DishCard(
            dish: dish,
            isLiked: loadedState.likedIds.contains(dish.id),
            onLikeTap: () {
              context.read<DishesBloc>().add(ToggleLikeEvent(dish));
            },
            onTap: () => _openDetails(dish),
          );
        },
      ),
    );
  }
}