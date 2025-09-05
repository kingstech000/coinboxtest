import 'package:coinboxtest/constants/constants.dart';
import 'package:coinboxtest/core/utils/text.dart';
import 'package:coinboxtest/model/currency_model.dart';
import 'package:coinboxtest/model/currency_list.dart';
import 'package:flutter/material.dart';

class CurrencyBottomSheet extends StatefulWidget {
  const CurrencyBottomSheet({
    super.key,
    required this.isFromCurrency,
    required this.currentFromCurrency,
    required this.currentToCurrency,
    required this.onCurrencySelected,
  });

  final bool isFromCurrency;
  final Currency currentFromCurrency;
  final Currency currentToCurrency;
  final Function(Currency) onCurrencySelected;

  @override
  State<CurrencyBottomSheet> createState() => _CurrencyBottomSheetState();
}

class _CurrencyBottomSheetState extends State<CurrencyBottomSheet> {
  List<Currency> _filteredCurrencies = [];
  final TextEditingController _searchController = TextEditingController();

  final currencies = CurrencyList.currencies;

  @override
  void initState() {
    super.initState();
    _filteredCurrencies = List.from(currencies);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterCurrencies(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredCurrencies = List.from(CurrencyList.currencies);
      } else {
        _filteredCurrencies =
            currencies.where((currency) {
              return currency.code.toLowerCase().contains(
                    query.toLowerCase(),
                  ) ||
                  currency.name.toLowerCase().contains(query.toLowerCase()) ||
                  currency.country.toLowerCase().contains(query.toLowerCase());
            }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              _buildBottomSheetHeader(),
              _buildSearchBar(),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: _filteredCurrencies.length,
                  itemBuilder: (context, index) {
                    final currency = _filteredCurrencies[index];
                    final isSelected =
                        widget.isFromCurrency
                            ? currency.code == widget.currentFromCurrency.code
                            : currency.code == widget.currentToCurrency.code;

                    return _buildCurrencyListItem(currency, isSelected);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomSheetHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          AppText.body(
            'Select Currency',
            fontWeight: FontWeight.bold,
            color: textGrey,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _filterCurrencies,
        decoration: const InputDecoration(
          hintText: 'Search currencies...',
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildCurrencyListItem(Currency currency, bool isSelected) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(
        color:
            isSelected
                ? const Color(0xFF2E3A59).withOpacity(0.1)
                : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 20,
          backgroundColor: Colors.transparent,
          child: Text(currency.flag, style: const TextStyle(fontSize: 24)),
        ),
        title: AppText.body(
          '${currency.code} - ${currency.name}',

          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          color: isSelected ? const Color(0xFF2E3A59) : Colors.black87,
        ),
        subtitle: AppText.body(
          currency.country,
          color: Colors.grey[600],
          fontSize: 13,
        ),
        trailing:
            isSelected
                ? const Icon(Icons.check, color: Color(0xFF2E3A59))
                : null,
        onTap: () {
          widget.onCurrencySelected(currency);
          Navigator.pop(context);
        },
      ),
    );
  }
}
