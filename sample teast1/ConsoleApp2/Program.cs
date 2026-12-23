using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ConsoleApp2
{

    abstract class A
    {
       public abstract void bonus();
    }
    class Emp
    {
        public int Emp_id;
        public String Emp_name;
        public double Emp_salary;
        public void details(int emp_id, String emp_name, double emp_salary)
        {
            Emp_id = emp_id;
            Emp_name = emp_name;
            Emp_salary = emp_salary;
            Console.WriteLine("" + emp_id);
            Console.WriteLine(" "+emp_salary);
            Console.WriteLine(" "+Emp_salary);
        }
       
    }
    class PerEmp : Emp
    {
        public override void bonus(int bonus)
        {

        }
    }
    class Contract_emp : Emp
    {
        public override void bonus(int bonus)
        {
           
        }

    }

    internal class Program
    {
        static void Main(string[] args)
        {
            PerEmp emp = new PerEmp();
            Contract_emp contract_Emp = new Contract_emp();
            emp.details(102, "raj", 3000);
             contract_Emp.details(103, "ram", 3000);
            emp.bonus(5);
            contract_Emp.bonus(6);

        }
    }
}
