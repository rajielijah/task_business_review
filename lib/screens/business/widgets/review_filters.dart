import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../providers/review_provider.dart';

class ReviewFilters extends StatefulWidget {
  const ReviewFilters({super.key});

  @override
  State<ReviewFilters> createState() => _ReviewFiltersState();
}

class _ReviewFiltersState extends State<ReviewFilters> {
  String? _selectedSortBy;
  double? _minRating;
  double? _maxRating;

  @override
  void initState() {
    super.initState();
    _selectedSortBy = 'newest';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ReviewProvider>(
      builder: (context, reviewProvider, child) {
        return Column(
          children: [
            Row(
              children: [
                const Text('Sort by:'),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedSortBy,
                  onChanged: (value) {
                    setState(() {
                      _selectedSortBy = value;
                    });
                    reviewProvider.setSortBy(value);
                  },
                  items: const [
                    DropdownMenuItem(
                      value: 'newest',
                      child: Text('Newest'),
                    ),
                    DropdownMenuItem(
                      value: 'oldest',
                      child: Text('Oldest'),
                    ),
                    DropdownMenuItem(
                      value: 'highest_rating',
                      child: Text('Highest Rating'),
                    ),
                    DropdownMenuItem(
                      value: 'lowest_rating',
                      child: Text('Lowest Rating'),
                    ),
                  ],
                ),
                const Spacer(),
                
                OutlinedButton.icon(
                  onPressed: () => _showRatingFilterDialog(),
                  icon: const Icon(Icons.filter_list),
                  label: const Text('Filter'),
                ),
                const SizedBox(width: 8),
                
                if (reviewProvider.minRatingFilter != null ||
                    reviewProvider.maxRatingFilter != null)
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _minRating = null;
                        _maxRating = null;
                      });
                      reviewProvider.clearFilters();
                    },
                    icon: const Icon(Icons.clear),
                    tooltip: 'Clear filters',
                  ),
              ],
            ),

            
            if (reviewProvider.minRatingFilter != null ||
                reviewProvider.maxRatingFilter != null) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  if (reviewProvider.minRatingFilter != null)
                    Chip(
                      label: Text(
                          'Min ${reviewProvider.minRatingFilter!.toStringAsFixed(1)}★'),
                      onDeleted: () {
                        setState(() {
                          _minRating = null;
                        });
                        reviewProvider.setRatingFilter(
                            null, reviewProvider.maxRatingFilter);
                      },
                    ),
                  if (reviewProvider.maxRatingFilter != null)
                    Chip(
                      label: Text(
                          'Max ${reviewProvider.maxRatingFilter!.toStringAsFixed(1)}★'),
                      onDeleted: () {
                        setState(() {
                          _maxRating = null;
                        });
                        reviewProvider.setRatingFilter(
                            reviewProvider.minRatingFilter, null);
                      },
                    ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }

  void _showRatingFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => _RatingFilterDialog(
        minRating: _minRating,
        maxRating: _maxRating,
        onApply: (minRating, maxRating) {
          setState(() {
            _minRating = minRating;
            _maxRating = maxRating;
          });
          final reviewProvider =
              Provider.of<ReviewProvider>(context, listen: false);
          reviewProvider.setRatingFilter(minRating, maxRating);
        },
      ),
    );
  }
}

class _RatingFilterDialog extends StatefulWidget {
  final double? minRating;
  final double? maxRating;
  final Function(double?, double?) onApply;

  const _RatingFilterDialog({
    required this.minRating,
    required this.maxRating,
    required this.onApply,
  });

  @override
  State<_RatingFilterDialog> createState() => _RatingFilterDialogState();
}

class _RatingFilterDialogState extends State<_RatingFilterDialog> {
  double? _minRating;
  double? _maxRating;

  @override
  void initState() {
    super.initState();
    _minRating = widget.minRating;
    _maxRating = widget.maxRating;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Filter by Rating'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          
          Text('Minimum Rating: ${_minRating?.toStringAsFixed(1) ?? 'Any'}'),
          Slider(
            value: _minRating ?? 1.0,
            min: 1.0,
            max: 5.0,
            divisions: 40,
            onChanged: (value) {
              setState(() {
                _minRating = value;
                if (_maxRating != null && value > _maxRating!) {
                  _maxRating = value;
                }
              });
            },
          ),

          
          Text('Maximum Rating: ${_maxRating?.toStringAsFixed(1) ?? 'Any'}'),
          Slider(
            value: _maxRating ?? 5.0,
            min: 1.0,
            max: 5.0,
            divisions: 40,
            onChanged: (value) {
              setState(() {
                _maxRating = value;
                if (_minRating != null && value < _minRating!) {
                  _minRating = value;
                }
              });
            },
          ),

              
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              _QuickFilterButton(
                label: 'All',
                onPressed: () {
                  setState(() {
                    _minRating = null;
                    _maxRating = null;
                  });
                },
                isSelected: _minRating == null && _maxRating == null,
              ),
              _QuickFilterButton(
                label: '4+ Stars',
                onPressed: () {
                  setState(() {
                    _minRating = 4.0;
                    _maxRating = null;
                  });
                },
                isSelected: _minRating == 4.0 && _maxRating == null,
              ),
              _QuickFilterButton(
                label: '5 Stars',
                onPressed: () {
                  setState(() {
                    _minRating = 5.0;
                    _maxRating = 5.0;
                  });
                },
                isSelected: _minRating == 5.0 && _maxRating == 5.0,
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            widget.onApply(_minRating, _maxRating);
            Navigator.pop(context);
          },
          child: const Text('Apply'),
        ),
      ],
    );
  }
}

class _QuickFilterButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isSelected;

  const _QuickFilterButton({
    required this.label,
    required this.onPressed,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: isSelected ? Theme.of(context).primaryColor : null,
        foregroundColor: isSelected ? Colors.white : null,
      ),
      child: Text(label),
    );
  }
}
