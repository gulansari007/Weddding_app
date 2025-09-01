import 'package:get/get.dart';
import 'package:wedding_app/modals/venue_modal.dart';

class VenueController extends GetxController {
  // -------filters--------
  var budgetFilter = 300000.obs;
  var capacityFilter = 100.obs;

  // ------venues---------
  var venues = <Venue>[
    Venue(
      name: "Royal Palace",
      location: "Mumbai",
      priceRange: "₹1,00,000 - ₹2,00,000",
      minPrice: 100000,
      capacity: 500,
    ),
    Venue(
      name: "Grand Orchid",
      location: "Delhi",
      priceRange: "₹50,000 - ₹1,50,000",
      minPrice: 50000,
      capacity: 300,
    ),
    Venue(
      name: "Golden Hall",
      location: "Jaipur",
      priceRange: "₹80,000 - ₹1,20,000",
      minPrice: 80000,
      capacity: 400,
    ),
    Venue(
      name: "Emerald Banquet",
      location: "Bangalore",
      priceRange: "₹2,00,000 - ₹3,00,000",
      minPrice: 200000,
      capacity: 700,
    ),
    Venue(
      name: "Pearl Garden",
      location: "Goa",
      priceRange: "₹60,000 - ₹90,000",
      minPrice: 60000,
      capacity: 250,
    ),
    Venue(
      name: "Silver Crown",
      location: "Hyderabad",
      priceRange: "₹1,50,000 - ₹2,50,000",
      minPrice: 150000,
      capacity: 600,
    ),
    Venue(
      name: "Diamond Retreat",
      location: "Chennai",
      priceRange: "₹70,000 - ₹1,40,000",
      minPrice: 70000,
      capacity: 350,
    ),
    Venue(
      name: "Lotus Convention Center",
      location: "Pune",
      priceRange: "₹90,000 - ₹1,80,000",
      minPrice: 90000,
      capacity: 450,
    ),
    Venue(
      name: "Sunset Pavilion",
      location: "Udaipur",
      priceRange: "₹1,20,000 - ₹2,20,000",
      minPrice: 120000,
      capacity: 550,
    ),
    Venue(
      name: "Coral Residency",
      location: "Kolkata",
      priceRange: "₹50,000 - ₹1,00,000",
      minPrice: 50000,
      capacity: 280,
    ),
  ].obs;

  //-------filter---------
  List<Venue> get filteredVenues {
    return venues.where((venue) {
      return venue.minPrice <= budgetFilter.value &&
          venue.capacity >= capacityFilter.value;
    }).toList();
  }

  void setBudget(int value) {
    budgetFilter.value = value;
  }

  void setCapacity(int value) {
    capacityFilter.value = value;
  }
}
