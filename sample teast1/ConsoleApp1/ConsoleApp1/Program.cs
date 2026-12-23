using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ConsoleApp1
{
    class Vehicle
    {
        int re_no;
        int service_charge;
        public void getdetails(int re_no, int service_charge)
        {
            this.re_no = re_no;
            this.service_charge = service_charge;
            Console.WriteLine("Registration number" + re_no);
            Console.WriteLine("Service charge :"+service_charge);
        }
      

    }
    class bike : Vehicle
    {
        public void cal(int num)
        {
           
            Console.WriteLine("Bike service Summary ");
            int charge = num/50;
            Console.WriteLine("Final charge is :"+(charge+num));
           
        }
        
    }
    class car:Vehicle
    {
        public void cal(int num)
        {
            Console.WriteLine("car service summary");
            int charge = num/50;
            Console.WriteLine("Final car charge is :" + (charge+num));
        }

    }
    internal class Program
    {
        static void Main(string[] args)
        {

            Console.WriteLine("ENter the bike Charge :");
            int num = int.Parse(Console.ReadLine());
            Console.WriteLine("ENter the car Charge :");
            int num2= int.Parse(Console.ReadLine());
            bike bike = new bike();
            bike.getdetails(1002,num);
            bike.cal(num);

            car car = new car();
            car.getdetails(1002,num2);
            car.cal(num2);
        }
    }
}
