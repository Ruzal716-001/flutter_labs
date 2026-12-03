import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/dishes_bloc.dart';
import '../bloc/dishes_event.dart';
import '../bloc/dishes_state.dart';
import '../models/dish.dart';
import '../widgets/dish_card.dart';
import 'dish_detail_screen.dart';

class DishesScreen extends StatefulWidget {
  const DishesScreen({super.key});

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
    return BlocListener<DishesBloc, DishesState>(
      listenWhen: (previous, current) =>
      current is DishesLoaded && current.likeMessage != null,
      listener: (context, state) {
        if (state is DishesLoaded && state.likeMessage != null) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.likeMessage!),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Быстрая Ложка | ПИ-32',
            style: TextStyle(fontSize: 17),
          ),
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
          actions: [
            IconButton(
              onPressed: () {
                context.read<DishesBloc>().add(LoadDishesEvent());
              },
              icon: const Icon(Icons.refresh),
              tooltip: 'Обновить',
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
            // Строка живого поиска с Debounce (кнопка "Найти" больше не нужна!)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: _searchController,
                builder: (context, value, child) {
                  return TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Поиск блюда или категории...',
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
                builder: (context, state) => _buildBody(context, state),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, DishesState state) {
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
                state.message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<DishesBloc>().add(LoadDishesEvent());
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Повторить'),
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
        children: const [
          SizedBox(height: 180),
          Center(
            child: Text(
              'Блюда не найдены 🍽️',
              style: TextStyle(fontSize: 18),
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