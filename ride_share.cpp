#include <iostream>
#include <vector>
#include <string>
using namespace std;

// Base Ride class
class Ride {
protected:
    string rideID;
    string pickupLocation;
    string dropoffLocation;
    double distance;
    double fareAmount;

public:
    Ride(string id, string pickup, string dropoff, double dist)
        : rideID(id), pickupLocation(pickup), dropoffLocation(dropoff), distance(dist), fareAmount(0.0) {}

    virtual double fare() { // polymorphic method
        fareAmount = distance * 1.0; // base rate $1 per mile
        return fareAmount;
    }

    virtual void rideDetails() {
        cout << "Ride ID: " << rideID << ", Pickup: " << pickupLocation
             << ", Dropoff: " << dropoffLocation << ", Distance: " << distance
             << ", Fare: $" << fareAmount << endl;
    }

    virtual ~Ride() {}
};

// Derived classes
class StandardRide : public Ride {
public:
    StandardRide(string id, string pickup, string dropoff, double dist)
        : Ride(id, pickup, dropoff, dist) {}

    double fare() override {
        fareAmount = distance * 1.0; // standard rate $1 per mile
        return fareAmount;
    }
};

class PremiumRide : public Ride {
public:
    PremiumRide(string id, string pickup, string dropoff, double dist)
        : Ride(id, pickup, dropoff, dist) {}

    double fare() override {
        fareAmount = distance * 2.0; // premium rate $2 per mile
        return fareAmount;
    }
};

// Driver class with encapsulation
class Driver {
private:
    vector<Ride*> assignedRides; // private, only accessed via methods

public:
    string driverID;
    string name;
    double rating;

    Driver(string id, string n, double r) : driverID(id), name(n), rating(r) {}

    void addRide(Ride* ride) {
        assignedRides.push_back(ride);
    }

    void getDriverInfo() {
        cout << "Driver ID: " << driverID << ", Name: " << name << ", Rating: " << rating << endl;
        cout << "Rides Assigned: " << assignedRides.size() << endl;
        for (auto r : assignedRides) {
            r->rideDetails();
        }
    }
};

// Rider class
class Rider {
private:
    vector<Ride*> requestedRides;

public:
    string riderID;
    string name;

    Rider(string id, string n) : riderID(id), name(n) {}

    void requestRide(Ride* ride) {
        requestedRides.push_back(ride);
    }

    void viewRides() {
        cout << "Rider: " << name << "'s Rides:" << endl;
        for (auto r : requestedRides) {
            r->rideDetails();
        }
    }
};

// Main function to demonstrate polymorphism
int main() {
    vector<Ride*> rides;

    StandardRide r1("R001", "A", "B", 10);
    PremiumRide r2("R002", "C", "D", 15);

    rides.push_back(&r1);
    rides.push_back(&r2);

    for (auto ride : rides) {
        ride->fare();       // polymorphic call
        ride->rideDetails(); // polymorphic call
    }

    Driver d1("D001", "Alice", 4.8);
    d1.addRide(&r1);
    d1.addRide(&r2);
    d1.getDriverInfo();

    Rider rider1("Rider001", "Bob");
    rider1.requestRide(&r1);
    rider1.requestRide(&r2);
    rider1.viewRides();

    return 0;
}
