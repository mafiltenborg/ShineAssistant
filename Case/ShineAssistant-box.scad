/*=====================================================

 ShineAssistant case in two parts
 
 Fits snugly on a Growatt 1000s solar inverter
 
 Published under GPL v3 by Martin Filtenborg
 ====================================================*/
include <smooth_prim.scad>
$fn=50;

/*---------------- Information ------------------------
The Dsub-9 connector is a 'long version'. Eg
https://content.norcomp.net/rohspdfs/Connectors/18Y/183/183-yyy-113Ryy1.pdf
available at
https://www.digikey.dk/da/products/detail/norcomp-inc/183-009-113R541/1765961

You will also need 
* two M4 machine screws + washers and (bolt-on)
* two tiny self-tapping screws 1.7*5mm (assemble)

Print both parts; housing and cover for a complete design
-----------------------------------------------------*/

// User-settings
housing = 1;      // 0: Cover. 1: Housing
wemos_socket = 1; // 0: Flush. 1: Socket

// Internal settings
h = 27; // 22 will fit the connector inside cavity. 27 creates symmetry.
d = 49; // 51 total length will make the bare housing fit.

//--------------- Modules ------------------
module indicatorholes() {
  cylinder(h=10,r=1.5);
  translate([5.5,0,0]) cylinder(h=10,r=1.5);
  translate([11,0,0])  cylinder(h=10,r=1.5);
}

module mountingholes() {
  cylinder(h=10,r=2.1);
  translate([5,0,0])  cylinder(h=6,d=1.7);
  if(housing == 0) {
    translate([5,0,2])  cylinder(h=3,d=4);
    translate([5,0,0])  cylinder(h=6,d=2);
    translate([50,0,0]) cylinder(h=6,d=2);
    translate([50,0,2]) cylinder(h=3,d=4);
  }
  translate([50,0,0]) cylinder(h=6,d=1.7);
  translate([55,0,0]) cylinder(h=10,r=2.1);
}
// To be
module mass() {
  SmoothCube([41,d,h],2);
  translate([-14,0,0]) SmoothCube([69,6,h],0.3);
}

// Not to be
module miss() {
  translate([2,-5,8]) SmoothCube([37,d+3,h-10],1); // The volume above PCB
  //translate([3,-5,6]) cube([35,d+3,3]);
  translate([1.7,-4.8,5.3]) cube([37.6,d+3,2]); // PCB
  translate([3,-5,2]) SmoothCube([35,d+3,8],1); // Bottom
  translate([20.5,d-18.5,-1]) rotate([0,0,90]) indicatorholes();
  if(wemos_socket ==1)// Reset-hole (z=8.5 for flush-mounted Wemos) 
      translate([6,45,17]) rotate([0,-90,-90]) cylinder(h=10,r=1);
  else
    translate([6,45,8.5]) rotate([0,-90,-90]) cylinder(h=10,r=1);   
  translate([-7,-1,13.5]) rotate([-90,0,0]) mountingholes();
  //translate([-5,-5,9]) cube([50,60,20]);  // For cutting off the top - DEBUG
}

//--------------- The main code ------------
if(housing==1) {
  difference() {
    union() {
      difference() { // (To be) - (Not to be)
        mass();
        miss();
      }
      translate([5,d-5,5.3/2]) cube([6,6,5.3], center=true); // Lock body. Same height as PCB underside
    }
    translate([5,d-5,-0.01]) {
      cylinder(d=3,h=5.4); // Lock hole. Same height as PCB underside
      translate([0,0,1]) cylinder(d1=6,d2=3,h=1.5); // screwhead taper
      cylinder(d=6,h=1.01);
    }
  }
}
else {
  difference() {
    union(){
      translate([-14,0,0]) SmoothCube([69,2.5,h],0.3);
      translate([3.5,0,(h-14)/2-1]) SmoothCube([34,9,16],0.3);
    }
    translate([4.5,0,(h-14)/2+0.5]) cube([32,10,13]);
    translate([-7,-1,13.5]) rotate([-90,0,0]) mountingholes();
  }
}