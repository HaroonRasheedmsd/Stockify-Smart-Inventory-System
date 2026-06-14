import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/customer.dart';

/// State management provider for handling Customer data.
///
/// This provider uses [ChangeNotifier] to alert listeners (UI components)
/// whenever the list of customers is updated or a loading state changes.
// making a class here
// this class manages customer data and tells the UI to refresh when customers are added or deleted
class CustomerProvider with ChangeNotifier {
  /// Internal list of all customers fetched from the database.
  // creating an empty list to store our data
List<Customer> _customers = [];
  
  /// Indicates if an asynchronous database operation is currently in progress.
  bool _isLoading = false;
  
  /// The current query string used to filter the customer list.
  String _searchQuery = '';

  /// Returns a filtered list of customers based on the [_searchQuery].
  ///
  /// If the query is empty, returns all customers.
  /// Otherwise, filters by checking if the customer's name or phone contains the query.
  List<Customer> get customers {
    if (_searchQuery.isEmpty) return _customers;
    return _customers.where((customer) {
      return customer.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          customer.phone.contains(_searchQuery);
    }).toList();
  }

  /// Exposes the loading state for UI components to show loading indicators.
  bool get isLoading => _isLoading;

  /// Fetches all customers from the SQLite database.
  ///
  /// Sets [_isLoading] to true during the fetch and notifies listeners.
  /// It catches any exceptions to prevent app crashes and prints them to debug console.
  // this function loads all customers from the database into our list
  Future<void> fetchCustomers() async {
    _isLoading = true;
    notifyListeners();
    try {
      _customers = await DatabaseHelper.instance.queryAllCustomers();
    } catch (e) {
      debugPrint("Error fetching customers: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Updates the search query and notifies listeners to trigger UI rebuilds with filtered results.
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Adds a new [customer] to the database and refreshes the local list.
  ///
  /// Returns `true` if successful, or `false` if an error occurs.
  Future<bool> addCustomer(Customer customer) async {
    try {
      await DatabaseHelper.instance.insertCustomer(customer);
      await fetchCustomers(); // Refresh the list from the database
      return true;
    } catch (e) {
      debugPrint("Error adding customer: $e");
      return false;
    }
  }

  /// Updates an existing [customer] in the database and refreshes the local list.
  ///
  /// Returns `true` if successful, or `false` if an error occurs.
  Future<bool> editCustomer(Customer customer) async {
    try {
      await DatabaseHelper.instance.updateCustomer(customer);
      await fetchCustomers(); // Refresh the list from the database
      return true;
    } catch (e) {
      debugPrint("Error editing customer: $e");
      return false;
    }
  }

  /// Deletes a customer by their [id] from the database and refreshes the local list.
  ///
  /// Returns `true` if successful, or `false` if an error occurs.
  Future<bool> removeCustomer(int id) async {
    try {
      await DatabaseHelper.instance.deleteCustomer(id);
      await fetchCustomers(); // Refresh the list from the database
      return true;
    } catch (e) {
      debugPrint("Error deleting customer: $e");
      return false;
    }
  }
}
