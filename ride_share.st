#!/usr/bin/env gst

"RideSharingSystemTerminal.st"

"================ Ride Base Class ================"
Object subclass: Ride [
    | rideID pickupLocation dropoffLocation distance fareAmount |

    Ride class >> new: id pickup: p dropoff: d distance: dist [
        ^ self basicNew initialize: id pickup: p dropoff: d distance: dist
    ]

    initialize: id pickup: p dropoff: d distance: dist [
        rideID := id.
        pickupLocation := p.
        dropoffLocation := d.
        distance := dist.
        fareAmount := 0.
    ]

    fare [
        fareAmount := distance * 1.0. "base rate"
        ^ fareAmount
    ]

    rideDetails [
        FileStream stdout nextPutAll: 'Ride ', rideID, ' from ', pickupLocation, ' to ', dropoffLocation,
                               ' distance: ', distance printString, ' fare: $', fareAmount printString; nl.
    ]
]

"================ StandardRide Subclass ================"
Ride subclass: StandardRide [
    fare [
        fareAmount := distance * 1.0.
        ^ fareAmount
    ]
]

"================ PremiumRide Subclass ================"
Ride subclass: PremiumRide [
    fare [
        fareAmount := distance * 2.0.
        ^ fareAmount
    ]
]

"================ Driver Class ================"
Object subclass: Driver [
    | driverID name rating assignedRides |

    Driver class >> new: id name: n rating: r [
        ^ self basicNew initialize: id name: n rating: r
    ]

    initialize: id name: n rating: r [
        driverID := id.
        name := n.
        rating := r.
        assignedRides := Array new.
    ]

    addRide: ride [
        assignedRides := assignedRides copyWith: ride.
    ]

    getDriverInfo [
        FileStream stdout nextPutAll: 'Driver: ', name, ' (ID: ', driverID, ') Rating: ', rating printString; nl.
        FileStream stdout nextPutAll: 'Assigned Rides:'; nl.
        assignedRides do: [:r | r rideDetails].
    ]
]

"================ Rider Class ================"
Object subclass: Rider [
    | riderID name requestedRides |

    Rider class >> new: id name: n [
        ^ self basicNew initialize: id name: n
    ]

    initialize: id name: n [
        riderID := id.
        name := n.
        requestedRides := Array new.
    ]

    requestRide: ride [
        requestedRides := requestedRides copyWith: ride.
    ]

    viewRides [
        FileStream stdout nextPutAll: 'Rider: ', name, ' (ID: ', riderID, ') Rides:'; nl.
        requestedRides do: [:r | r rideDetails].
    ]
]

"================ Demonstration ================="
| rides r1 r2 driver1 rider1 |

r1 := StandardRide new: 'R001' pickup: 'A' dropoff: 'B' distance: 10.
r2 := PremiumRide new: 'R002' pickup: 'C' dropoff: 'D' distance: 15.

rides := Array with: r1 with: r2.

"Polymorphic fare calculation and ride details"
rides do: [:ride | ride fare. ride rideDetails].

"Driver setup"
driver1 := Driver new: 'D001' name: 'Alice' rating: 4.8.
driver1 addRide: r1. driver1 addRide: r2. driver1 getDriverInfo.

"Rider setup"
rider1 := Rider new: 'Rider001' name: 'Bob'.
rider1 requestRide: r1. rider1 requestRide: r2. rider1 viewRides.
